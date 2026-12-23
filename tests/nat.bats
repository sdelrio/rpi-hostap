#!/usr/bin/env bats

# Logic shared with wlanstart.sh
REPO_ROOT="$(cd "$(dirname "$BATS_TEST_FILENAME")/.." && pwd)"
# shellcheck source=../lib/sys/nat.sh
. "${REPO_ROOT}/lib/sys/nat.sh"

setup() {
    export INTERFACE="wlan0"
    export SUBNET="192.168.254.0"
    export OUTGOINGS=""
}

@test "nat_parse_outgoings parses comma-separated interfaces" {
    OUTGOINGS="eth0,wlan0" nat_parse_outgoings
    [ "${#ints[@]}" -eq 2 ]
    [ "${ints[0]}" = "eth0" ]
    [ "${ints[1]}" = "wlan0" ]
}

@test "nat_parse_outgoings collapses repeated commas" {
    OUTGOINGS="eth0,,wlan0," nat_parse_outgoings
    [ "${#ints[@]}" -eq 2 ]
}

@test "nat_parse_outgoings yields empty array when OUTGOINGS unset" {
    OUTGOINGS="" nat_parse_outgoings
    [ "${#ints[@]}" -eq 0 ]
}

@test "nat_apply_rules adds rules per interface with OUTGOINGS" {
    export OUTGOINGS="eth0,eth1"
    ip() { return 0; }
    nat_parse_outgoings
    iptables() { echo "iptables $*"; }
    run nat_apply_rules
    [ "$status" -eq 0 ]
    [[ "${output}" == *"Setting iptables for outgoing traffics on eth0..."* ]]
    [[ "${output}" == *"iptables -t nat -A POSTROUTING -s 192.168.254.0/24 -o eth0 -j MASQUERADE"* ]]
    [[ "${output}" == *"iptables -t nat -A POSTROUTING -s 192.168.254.0/24 -o eth1 -j MASQUERADE"* ]]
    [[ "${output}" == *"iptables -A FORWARD -i eth0 -o wlan0 -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT"* ]]
    [[ "${output}" == *"iptables -A FORWARD -i wlan0 -o eth1 -j ACCEPT"* ]]
}

@test "nat_apply_rules adds generic rules without OUTGOINGS" {
    iptables() { echo "iptables $*"; }
    run nat_apply_rules
    [ "$status" -eq 0 ]
    [[ "${output}" == *"Setting iptables for outgoing traffics on all interfaces..."* ]]
    [[ "${output}" == *"iptables -t nat -A POSTROUTING -s 192.168.254.0/24 -j MASQUERADE"* ]]
    [[ "${output}" == *"iptables -A FORWARD -o wlan0 -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT"* ]]
    [[ "${output}" == *"iptables -A FORWARD -i wlan0 -j ACCEPT"* ]]
}

@test "nat_apply_rules fails fast naming nonexistent OUTGOINGS interface" {
    export OUTGOINGS="eth0,doesnotexist0"
    ip() { [[ "$*" != *"doesnotexist0"* ]]; }
    iptables() { echo "iptables $*"; }
    run nat_apply_rules
    [ "$status" -eq 1 ]
    [[ "${output}" == *"[Error] OUTGOINGS interface 'doesnotexist0' does not exist"* ]]
    [[ "${output}" != *"Setting iptables"* ]]
}

@test "nat_apply_rules proceeds when all OUTGOINGS interfaces exist (stubbed ip)" {
    export OUTGOINGS="eth0"
    ip() { return 0; }
    iptables() { echo "iptables $*"; }
    run nat_apply_rules
    [ "$status" -eq 0 ]
    [[ "${output}" == *"Setting iptables for outgoing traffics on eth0..."* ]]
}

@test "nat_validate_outgoings fails for missing interface without real network tools" {
    export OUTGOINGS="bogus9"
    export IP_BASE="${BATS_TEST_TMPDIR}/no-ip"
    run nat_validate_outgoings
    [ "$status" -eq 1 ]
    [[ "${output}" == *"[Error] OUTGOINGS interface 'bogus9' does not exist"* ]]
}

@test "nat_apply_rules removes stale rule before adding (delete precedes append)" {
    local log="${BATS_TEST_TMPDIR}/iptables-order.log"
    iptables() { echo "$1" >> "${log}"; }
    nat_apply_rules
    [ "$(grep -n '^-D' "${log}" | head -1 | cut -d: -f1)" -lt "$(grep -n '^-A' "${log}" | head -1 | cut -d: -f1)" ]
}

@test "nat_remove_rules deletes generic rules without OUTGOINGS" {
    local log
    log=$(mktemp)
    OUTGOINGS="" INTERFACE="wlan0" SUBNET="192.168.254.0" \
    REPO_ROOT="$REPO_ROOT" LOG="$log" \
    run bash -c '
        iptables() { case "$*" in *"-D "*) echo "$*" >> "${LOG}" ;; esac ; }
        . "${REPO_ROOT}/lib/sys/nat.sh"
        _NAT_RULES_APPLIED=1
        nat_remove_rules
    '
    [ "$status" -eq 0 ]
    grep -q -- "-t nat -D POSTROUTING -s 192.168.254.0/24 -j MASQUERADE" "${log}"
    grep -q -- "-D FORWARD -i wlan0 -j ACCEPT" "${log}"
    rm -f "${log}"
}

@test "nat_remove_rules is a no-op when nat_apply_rules never ran (#484)" {
    local log="${BATS_TEST_TMPDIR}/nat-noop.log"
    rm -f "${log}"
    OUTGOINGS="" INTERFACE="wlan0" SUBNET="192.168.254.0" \
    REPO_ROOT="$REPO_ROOT" LOG="${log}" \
    run bash -c '
        iptables() { echo "iptables $*" >> "${LOG}"; }
        . "${REPO_ROOT}/lib/sys/nat.sh"
        nat_remove_rules
    '
    [ "$status" -eq 0 ]
    [ ! -s "${log}" ]
    [[ "${output}" != *"Removing iptables rules"* ]]
}

@test "nat_apply_rules uses DHCP_PREFIX when set" {
    DHCP_PREFIX=28
    iptables() { echo "iptables $*"; }
    run nat_apply_rules
    [ "$status" -eq 0 ]
    [[ "${output}" == *"iptables -t nat -A POSTROUTING -s 192.168.254.0/28 -j MASQUERADE"* ]]
}

@test "nat_remove_rules deletes rules per interface with OUTGOINGS" {
    local log
    log=$(mktemp)
    OUTGOINGS="eth0,eth1" INTERFACE="wlan0" SUBNET="192.168.254.0" \
    REPO_ROOT="$REPO_ROOT" LOG="$log" \
    run bash -c '
        iptables() { case "$*" in *"-D "*) echo "$*" >> "${LOG}" ;; esac ; }
        . "${REPO_ROOT}/lib/sys/nat.sh"
        _NAT_RULES_APPLIED=1
        nat_remove_rules
    '
    [ "$status" -eq 0 ]
    grep -q -- "-t nat -D POSTROUTING -s 192.168.254.0/24 -o eth0 -j MASQUERADE" "${log}"
    grep -q -- "-t nat -D POSTROUTING -s 192.168.254.0/24 -o eth1 -j MASQUERADE" "${log}"
    grep -q -- "-D FORWARD -i wlan0 -o eth0 -j ACCEPT" "${log}"
    rm -f "${log}"
}

@test "nat_set_sysctls skips sysctls already set to 1" {
    local dir="${BATS_TEST_TMPDIR}/proc"
    mkdir -p "${dir}"
    echo 1 > "${dir}/ip_dynaddr"
    SYSCTL_BASE="${dir}" run nat_set_sysctls ip_dynaddr
    [ "$status" -eq 0 ]
    [[ "${output}" == *"ip_dynaddr already 1"* ]]
    [ "$(cat "${dir}/ip_dynaddr")" = "1" ]
}

@test "nat_set_sysctls sets sysctl when value is not 1" {
    local dir="${BATS_TEST_TMPDIR}/proc"
    mkdir -p "${dir}"
    echo 0 > "${dir}/ip_forward"
    SYSCTL_BASE="${dir}" run nat_set_sysctls ip_forward
    [ "$status" -eq 0 ]
    [ "$(cat "${dir}/ip_forward")" = "1" ]
}

@test "nat_set_sysctls warns and continues for missing sysctl" {
    local dir="${BATS_TEST_TMPDIR}/proc"
    mkdir -p "${dir}"
    echo 0 > "${dir}/ip_forward"
    # ip_dynaddr lives under a nonexistent base so both read and write
    # fail regardless of privileges (CI may run as root).
    local missing="${BATS_TEST_TMPDIR}/no-such-proc"
    # shellcheck disable=SC2016
    run bash -c ". '${REPO_ROOT}/lib/sys/nat.sh'; SYSCTL_BASE='${missing}' nat_set_sysctls ip_dynaddr && SYSCTL_BASE='${dir}' nat_set_sysctls ip_forward 2>&1"
    [ "$status" -eq 0 ]
    [[ "${output}" == *"[Warning] Cannot set ip_dynaddr"* ]]
    [ "$(cat "${dir}/ip_forward")" = "1" ]
}

@test "nat_show_sysctls prints labeled values" {
    local dir="${BATS_TEST_TMPDIR}/proc"
    mkdir -p "${dir}"
    echo 1 > "${dir}/ip_dynaddr"
    echo 0 > "${dir}/ip_forward"
    SYSCTL_BASE="${dir}" run nat_show_sysctls ip_dynaddr ip_forward
    [ "$status" -eq 0 ]
    [[ "${output}" == *"ip_dynaddr=1"* ]]
    [[ "${output}" == *"ip_forward=0"* ]]
}

@test "nat_show_sysctls prints ? for missing sysctl" {
    local dir="${BATS_TEST_TMPDIR}/no-such-proc"
    SYSCTL_BASE="${dir}" run nat_show_sysctls ip_dynaddr
    [ "$status" -eq 0 ]
    [[ "${output}" == *"ip_dynaddr=?"* ]]
}

@test "nat_set_sysctls warns when write fails on non-numeric value" {
    local dir="${BATS_TEST_TMPDIR}/proc"
    mkdir -p "${dir}"
    echo "garbage" > "${dir}/ip_dynaddr"
    chmod 444 "${dir}/ip_dynaddr"
    # shellcheck disable=SC2016
    run bash -c ". '${REPO_ROOT}/lib/sys/nat.sh'; SYSCTL_BASE='${dir}' nat_set_sysctls ip_dynaddr 2>&1"
    [ "$status" -eq 0 ]
    [[ "${output}" == *"[Warning] Cannot set ip_dynaddr"* ]]
}

@test "nat_apply_rules validation failure leaves teardown as a no-op (#484)" {
    local log="${BATS_TEST_TMPDIR}/nat-validation-fail.log"
    rm -f "${log}"
    OUTGOINGS="doesnotexist0" INTERFACE="wlan0" SUBNET="192.168.254.0" \
    REPO_ROOT="$REPO_ROOT" LOG="${log}" \
    run bash -c '
        iptables() { echo "iptables $*" >> "${LOG}"; }
        ip() { return 1; }
        . "${REPO_ROOT}/lib/sys/nat.sh"
        IP_BASE=ip
        nat_apply_rules || true
        nat_remove_rules
    '
    [ "$status" -eq 0 ]
    [ ! -s "${log}" ]
}

@test "nat_apply_rules returns non-zero when iptables fails (issue #279)" {
    iptables() { return 1; }
    run nat_apply_rules
    [ "$status" -eq 1 ]
}
