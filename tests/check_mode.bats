#!/usr/bin/env bats

# Tests for wlanstart.sh --check runtime state audit (issue #288)

SCRIPT="${BATS_TEST_DIRNAME}/../wlanstart.sh"

setup() {
    export INTERFACE="wlan0"
    export SUBNET="192.168.254.0"
    export AP_ADDR="192.168.254.1"
    export OUTGOINGS=""
    export IPV6="0"
}

# Source the module with stubbed system tools; $1 = path to a stub dir
# containing ip/iptables/ip6tables, plus a proc dir for sysctls.
load_check() {
    local stubdir="${BATS_TEST_TMPDIR}/stubs"
    local procdir="${BATS_TEST_TMPDIR}/proc"
    mkdir -p "${stubdir}" "${procdir}"
    printf '#!/bin/bash\ncase "$1 $2" in "link show") echo "3: ${INTERFACE}: <BROADCAST,MULTICAST,UP,LOWER_UP> state UP" ;; "addr show") echo "    inet ${AP_ADDR}/${DHCP_PREFIX:-24} scope global ${INTERFACE}" ;; esac\nexit 0\n' > "${stubdir}/ip"
    printf '#!/bin/bash\necho "[stub] iptables $*"\nexit 0\n' > "${stubdir}/iptables"
    printf '#!/bin/bash\necho "[stub] ip6tables $*"\nexit 0\n' > "${stubdir}/ip6tables"
    chmod +x "${stubdir}"/ip "${stubdir}"/iptables "${stubdir}"/ip6tables
    # shellcheck source=../lib/sys/nat.sh
    . "${BATS_TEST_DIRNAME}/../lib/sys/nat.sh"
    # shellcheck source=../../lib/sys/check.sh
    . "${BATS_TEST_DIRNAME}/../lib/sys/check.sh"
    CHECK_IP_BASE="${stubdir}/ip"
    IPTABLES_BASE="${stubdir}/iptables"
    IP6TABLES_BASE="${stubdir}/ip6tables"
    CHECK_SYSCTL_BASE="${procdir}"
}

@test "check_run_audit reports OK and exits 0 when all checks pass" {
    load_check
    echo 1 > "${CHECK_SYSCTL_BASE}/ip_forward"
    echo 1 > "${CHECK_SYSCTL_BASE}/ip_dynaddr"
    run check_run_audit
    [ "$status" -eq 0 ]
    [[ "$output" == *"[OK]   MASQUERADE rule for 192.168.254.0/24"* ]]
    [[ "$output" == *"[OK]   FORWARD rules for wlan0"* ]]
    [[ "$output" == *"[OK]   sysctls ip_forward/ip_dynaddr = 1"* ]]
    [[ "$output" != *"[FAIL]"* ]]
}

@test "check_run_audit lists every failure and exits non-zero" {
    load_check
    IPTABLES_BASE="${BATS_TEST_TMPDIR}/no-such-iptables"
    rm -f "${CHECK_SYSCTL_BASE}/ip_forward" "${CHECK_SYSCTL_BASE}/ip_dynaddr"
    run check_run_audit
    [ "$status" -eq 1 ]
    [[ "$output" == *"[FAIL] MASQUERADE rule for 192.168.254.0/24"* ]]
    [[ "$output" == *"[FAIL] FORWARD rules for wlan0"* ]]
    [[ "$output" == *"[FAIL] sysctls ip_forward/ip_dynaddr = 1"* ]]
    [[ "$output" == *"Check failed with 3 failure(s)."* ]]
}

@test "check skips ip6tables item when IPV6 not enabled" {
    load_check
    IPV6=0 run check_run_audit
    [ "$status" -eq 1 ] || true
    [[ "$output" != *"ip6tables FORWARD rules"* ]]
}

@test "check audits ip6tables item when IPV6=1" {
    load_check
    echo 1 > "${CHECK_SYSCTL_BASE}/ip_forward"
    echo 1 > "${CHECK_SYSCTL_BASE}/ip_dynaddr"
    IPV6=1 IP6TABLES_BASE="${BATS_TEST_TMPDIR}/no-such-ip6tables" run check_run_audit
    [ "$status" -eq 1 ]
    [[ "$output" == *"[FAIL] ip6tables FORWARD rules for wlan0"* ]]
}

@test "check uses DHCP_PREFIX in reported prefix" {
    load_check
    DHCP_PREFIX=28
    echo 1 > "${CHECK_SYSCTL_BASE}/ip_forward"
    echo 1 > "${CHECK_SYSCTL_BASE}/ip_dynaddr"
    run check_run_audit
    [ "$status" -eq 1 ]
    [[ "$output" == *"MASQUERADE rule for 192.168.254.0/28"* ]]
}

@test "--check derives /28 prefix from DHCP_RANGE for audit labels (#483)" {
    local stubdir="${BATS_TEST_TMPDIR}/check28-stubs"
    local procdir="${BATS_TEST_TMPDIR}/check28-proc"
    mkdir -p "${stubdir}" "${procdir}"
    echo 1 > "${procdir}/ip_forward"
    echo 1 > "${procdir}/ip_dynaddr"
    printf '#!/bin/bash\ncase "$1 $2" in "link show") echo "3: wlan0: <BROADCAST,MULTICAST,UP,LOWER_UP> state UP" ;; "addr show") echo "    inet 192.168.254.17/28 scope global wlan0" ;; esac\nexit 0\n' > "${stubdir}/ip"
    printf '#!/bin/bash\nexit 0\n' > "${stubdir}/iptables"
    cp "${stubdir}/iptables" "${stubdir}/ip6tables"
    chmod +x "${stubdir}"/ip "${stubdir}"/iptables "${stubdir}"/ip6tables

    run env -i PATH="${PATH}" HOME="${HOME}" \
        INTERFACE=wlan0 SSID=x WPA_PASSPHRASE=supersecret \
        SUBNET=192.168.254.16 AP_ADDR=192.168.254.17 \
        DHCP_RANGE=192.168.254.20,192.168.254.30,255.255.255.240,12h \
        CHECK_IP_BASE="${stubdir}/ip" \
        IPTABLES_BASE="${stubdir}/iptables" \
        IP6TABLES_BASE="${stubdir}/ip6tables" \
        SYSCTL_BASE="${procdir}" \
        CHECK_SYSCTL_BASE="${procdir}" \
        "${SCRIPT}" --check
    [ "$status" -eq 0 ]
    [[ "$output" == *"[OK]   MASQUERADE rule for 192.168.254.16/28"* ]]
    [[ "$output" == *"[OK]   192.168.254.17/28 assigned to wlan0, link UP"* ]]
    [[ "$output" != *"/24"* ]]
}

@test "--check never mutates state" {
    local stubdir="${BATS_TMPDIR}/check-mode-stubs"
    mkdir -p "${stubdir}"
    local tool
    for tool in hostapd dnsmasq multirun ; do
        printf '#!/bin/bash\necho "[Error] %s must not be called in check mode" >&2\nexit 99\n' "${tool}" > "${stubdir}/${tool}"
        chmod +x "${stubdir}/${tool}"
    done
    # Mutating iptables/ip verbs fail loudly; only read-only ones pass.
    printf '#!/bin/bash\ncase "$1" in -A|-D|-N|-I|add|del|flush|set) echo "[Error] mutation attempted" >&2; exit 99 ;; esac\nexit 1\n' > "${stubdir}/iptables"
    cp "${stubdir}/iptables" "${stubdir}/ip6tables"
    printf '#!/bin/bash\ncase "$1 $2" in "link set"|"addr add"|"addr del"|"addr flush") echo "[Error] mutation attempted" >&2; exit 99 ;; esac\nexit 1\n' > "${stubdir}/ip"
    chmod +x "${stubdir}"/iptables "${stubdir}"/ip6tables "${stubdir}"/ip

    run env -i PATH="${stubdir}:/usr/bin:/bin" HOME="${HOME}" \
        INTERFACE=wlan0 SSID=x WPA_PASSPHRASE=supersecret \
        "${SCRIPT}" --check
    [ "$status" -eq 1 ]
    [[ "$output" != *"mutation attempted"* ]]
    [[ "$output" != *"must not be called"* ]]
}

@test "--check exits non-zero listing failures against live-ish stubs" {
    run env -i PATH="${PATH}" HOME="${HOME}" \
        INTERFACE=wlan0 SSID=x WPA_PASSPHRASE=supersecret \
        "${SCRIPT}" --check
    [ "$status" -eq 1 ]
    [[ "$output" == *"[FAIL]"* ]]
    [[ "$output" == *"Check failed with"* ]]
}

@test "-c alias behaves like --check" {
    run env -i PATH="${PATH}" HOME="${HOME}" \
        INTERFACE=wlan0 SSID=x WPA_PASSPHRASE=supersecret "${SCRIPT}" -c
    [ "$status" -eq 1 ]
    [[ "$output" == *"[FAIL]"* ]]
}

create_cli_stubs() {
    STUBDIR="${BATS_TEST_TMPDIR}/cli-stubs"
    PROCDIR="${BATS_TEST_TMPDIR}/cli-proc"
    mkdir -p "${STUBDIR}" "${PROCDIR}"
    echo 1 > "${PROCDIR}/ip_forward"
    echo 1 > "${PROCDIR}/ip_dynaddr"
    cat > "${STUBDIR}/ip" <<'EOF'
#!/bin/bash
case "$1 $2" in
  "link show") echo "3: wlan0: <BROADCAST,MULTICAST,UP,LOWER_UP> state UP" ;;
  "addr show") echo "    inet 192.168.254.1/24 scope global wlan0" ;;
esac
exit 0
EOF
    printf '#!/bin/bash\nexit 0\n' > "${STUBDIR}/iptables"
    cp "${STUBDIR}/iptables" "${STUBDIR}/ip6tables"
    chmod +x "${STUBDIR}/ip" "${STUBDIR}/iptables" "${STUBDIR}/ip6tables"
}

check_cli() {
    env -i PATH="${PATH}" HOME="${HOME}" COUNTRY_CODE=EU \
        INTERFACE=wlan0 SSID=x WPA_PASSPHRASE=supersecret \
        SUBNET=192.168.254.0 AP_ADDR=192.168.254.1 \
        DHCP_RANGE=192.168.254.100,192.168.254.200,255.255.255.0,12h \
        IPV6="${IPV6:-0}" \
        CHECK_IP_BASE="${CLI_IP_BASE:-${STUBDIR}/ip}" \
        IPTABLES_BASE="${CLI_IPTABLES_BASE:-${STUBDIR}/iptables}" \
        IP6TABLES_BASE="${CLI_IP6TABLES_BASE:-${STUBDIR}/ip6tables}" \
        SYSCTL_BASE="${PROCDIR}" \
        CHECK_SYSCTL_BASE="${PROCDIR}" \
        "${SCRIPT}" "$@"
}

@test "--check --json emits valid all-pass JSON with schema and no text output (#488)" {
    create_cli_stubs
    run check_cli --check --json
    [ "$status" -eq 0 ]
    [[ "$output" != *"[OK]"* ]]
    [[ "$output" != *"[FAIL]"* ]]
    [[ "$output" != *$'\e'* ]]
    printf '%s' "$output" | python3 -c '
import json, sys
d = json.load(sys.stdin)
assert d["interface"] == "wlan0"
assert d["subnet"] == "192.168.254.0"
assert d["prefix"] == 24
assert d["ap_addr"] == "192.168.254.1"
assert d["ipv6"] is False
assert d["ok"] is True
assert d["failures"] == 0
assert [c["id"] for c in d["checks"]] == ["masquerade", "forward", "sysctls", "interface_addr"]
assert all(c["status"] == "ok" for c in d["checks"])
'
}

@test "--check --json reports failures with matching exit status and JSON-only output (#488)" {
    create_cli_stubs
    CLI_IPTABLES_BASE="${BATS_TEST_TMPDIR}/no-such-iptables" run check_cli --check --json
    [ "$status" -eq 1 ]
    [[ "$output" != *"[FAIL]"* ]]
    [[ "$output" != *"[Error]"* ]]
    printf '%s' "$output" | python3 -c '
import json, sys
d = json.load(sys.stdin)
assert d["ok"] is False
assert d["failures"] == 2
by_id = {c["id"]: c for c in d["checks"]}
assert by_id["masquerade"]["status"] == "fail"
assert by_id["forward"]["status"] == "fail"
assert by_id["sysctls"]["status"] == "ok"
assert by_id["interface_addr"]["status"] == "ok"
'
    CLI_IPTABLES_BASE="${BATS_TEST_TMPDIR}/no-such-iptables" run check_cli --check
    [ "$status" -eq 1 ]
    [[ "$output" == *"[FAIL]"* ]]
}

@test "--check --json includes ipv6_forward check when IPV6=1 (#488)" {
    create_cli_stubs
    IPV6=1 CLI_IP6TABLES_BASE="${BATS_TEST_TMPDIR}/no-such-ip6tables" \
        run check_cli --check --json
    [ "$status" -eq 1 ]
    printf '%s' "$output" | python3 -c '
import json, sys
d = json.load(sys.stdin)
assert d["ipv6"] is True
assert d["failures"] == 1
by_id = {c["id"]: c for c in d["checks"]}
assert by_id["ipv6_forward"]["status"] == "fail"
assert "ip6tables FORWARD rules for wlan0" in by_id["ipv6_forward"]["label"]
'
}

@test "--check --json JSON-escapes environment-derived strings (#488)" {
    load_check
    echo 1 > "${CHECK_SYSCTL_BASE}/ip_forward"
    echo 1 > "${CHECK_SYSCTL_BASE}/ip_dynaddr"
    INTERFACE='wlan"0\edge'
    run check_run_audit_json
    [ "$status" -eq 0 ]
    printf '%s' "$output" | python3 -c '
import json, sys
d = json.load(sys.stdin)
assert d["interface"] == "wlan\"0\\edge", d["interface"]
assert "wlan\"0\\edge" in d["checks"][1]["label"]
assert "wlan\"0\\edge" in d["checks"][3]["label"]
'
}

@test "--check --json accepts --json before --check and -c alias (#488)" {
    create_cli_stubs
    run check_cli -c --json
    [ "$status" -eq 0 ]
    [[ "$output" == *'"ok": true'* ]]

    run check_cli --json --check
    [ "$status" -eq 0 ]
    [[ "$output" == *'"ok": true'* ]]
}

@test "--json without --check is a usage error (#488)" {
    run env -i PATH="${PATH}" HOME="${HOME}" "${SCRIPT}" --json
    [ "$status" -eq 1 ]
    [[ "$output" == *"--json requires --check"* ]]
    [[ "$output" != *'"checks"'* ]]

    run env -i PATH="${PATH}" HOME="${HOME}" "${SCRIPT}" --validate --json
    [ "$status" -eq 1 ]
    [[ "$output" == *"--json requires --check"* ]]
}

@test "--validate and --check cannot be combined (#488)" {
    run env -i PATH="${PATH}" HOME="${HOME}" "${SCRIPT}" --validate --check
    [ "$status" -eq 1 ]
    [[ "$output" == *"cannot be combined"* ]]
}

@test "--check --json leaves stdout empty on pre-audit configuration errors (#488)" {
    local out="${BATS_TEST_TMPDIR}/json-out"
    local err="${BATS_TEST_TMPDIR}/json-err"
    run bash -c "env -i PATH='${PATH}' HOME='${HOME}' '${SCRIPT}' --check --json >'${out}' 2>'${err}'"
    [ "$status" -eq 1 ]
    [ ! -s "${out}" ]
    [[ "$(cat "${err}")" == *"An interface must be specified."* ]]
}
