#!/usr/bin/env bats

# Tests for graceful shutdown cleanup function

setup() {
    export INTERFACE="wlan0"
    export SUBNET="192.168.254.0"
    export OUTGOINGS=""
}

load_cleanup() {
    # shellcheck source=../lib/core/lifecycle.sh
    . "$(dirname "$BATS_TEST_FILENAME")/../lib/core/lifecycle.sh"
    # shellcheck source=../lib/sys/nat.sh
    . "$(dirname "$BATS_TEST_FILENAME")/../lib/sys/nat.sh"
    # shellcheck source=../lib/sys/interface.sh
    . "$(dirname "$BATS_TEST_FILENAME")/../lib/sys/interface.sh"
    # shellcheck source=../lib/sys/ipv6.sh
    . "$(dirname "$BATS_TEST_FILENAME")/../lib/sys/ipv6.sh"
    eval "$(sed -n '/^cleanup()/,/^}/p' wlanstart.sh)"
}

run_cleanup_mocked() {
    local mock_log
    mock_log=$(mktemp)
    export _MOCK_LOG="$mock_log"

    bash -c "
_mock_log() { echo \"\$@\" >> \"$_MOCK_LOG\"; }
iptables() { _mock_log \"iptables \$@\"; }
ip() { _mock_log \"ip \$@\"; }
kill() { _mock_log \"kill \$@\"; }
wait() { _mock_log \"wait \$@\"; }
. '$PWD/lib/core/lifecycle.sh'
. '$PWD/lib/sys/nat.sh'
. '$PWD/lib/sys/interface.sh'
. '$PWD/lib/sys/ipv6.sh'
$(sed -n '/^cleanup()/,/^}/p' wlanstart.sh)
INTERFACE="$INTERFACE"
AP_ADDR="${AP_ADDR:-192.168.254.1}"
SUBNET="$SUBNET"
OUTGOINGS="$OUTGOINGS"
IPV6="${IPV6:-0}"
_NAT_RULES_APPLIED=1
_IPV6_RULES_APPLIED=1
_INTERFACE_SETUP_ACTIVE=1
cleanup
"
    cat "$mock_log"
    rm -f "$mock_log"
}

@test "nat_parse_outgoings parses comma-separated interfaces" {
    load_cleanup
    OUTGOINGS="eth0,wlan0" nat_parse_outgoings
    [ "${#ints[@]}" -eq 2 ]
    [ "${ints[0]}" = "eth0" ]
    [ "${ints[1]}" = "wlan0" ]
}

@test "nat_parse_outgoings collapses repeated commas" {
    load_cleanup
    OUTGOINGS="eth0,,wlan0," nat_parse_outgoings
    [ "${#ints[@]}" -eq 2 ]
    [ "${ints[0]}" = "eth0" ]
    [ "${ints[1]}" = "wlan0" ]
}

@test "nat_parse_outgoings yields empty array when OUTGOINGS unset" {
    load_cleanup
    OUTGOINGS="" nat_parse_outgoings
    [ "${#ints[@]}" -eq 0 ]
}

@test "cleanup function is defined" {
    load_cleanup
    [ "$(type -t cleanup)" = "function" ]
}

@test "trap is set for SIGINT SIGTERM SIGHUP" {
    eval "$(sed -n '/^trap /p' wlanstart.sh)"
    local traps
    traps=$(trap -p)
    [[ "$traps" == *"handle_signal"*"SIGINT"* ]]
    [[ "$traps" == *"handle_signal"*"SIGTERM"* ]]
    [[ "$traps" == *"handle_signal"*"SIGHUP"* ]]
}

@test "cleanup prints shutdown message" {
    load_cleanup
    run cleanup
    [[ "$output" == *"Shutting down..."* ]]
}

@test "cleanup no longer kills daemon PIDs (multirun handles signals)" {
    ! grep -q 'DNSMASQ_PID\|HOSTAPD_PID' wlanstart.sh
    ! grep -qE 'wait "\$\{DNSMASQ_PID\}"' wlanstart.sh
}

@test "handle_signal forwards signal to multirun" {
    eval "$(sed -n '/^_MULTIRUN_PID=/p; /^_SIGNALED=/p; /^handle_signal()/,/^}/p; /^trap /p' wlanstart.sh)"
    _MULTIRUN_PID="4242"
    _SIGNALED=0
    run bash -c "
kill() { echo \"kill \$@\"; }
$(sed -n '/^handle_signal()/,/^}/p' "${BATS_TEST_DIRNAME}/../wlanstart.sh")
_MULTIRUN_PID=4242
_SIGNALED=0
handle_signal
"
    [ "$status" -eq 0 ]
    [[ "$output" == *"kill 4242"* ]]
}

@test "wlanstart launches daemons via multirun with [name] output tags" {
    grep -q '\[dnsmasq\]' wlanstart.sh
    grep -q '\[hostapd\]' wlanstart.sh
    grep -q '^multirun \\$' wlanstart.sh
    ! grep -q 'multirun "exec' wlanstart.sh
    ! grep -q 'wait "${DNSMASQ_PID}" "${HOSTAPD_PID}"' wlanstart.sh
}

@test "cleanup prints iptables removal message" {
    load_cleanup
    _NAT_RULES_APPLIED=1
    run cleanup
    [[ "$output" == *"Removing iptables rules..."* ]]
}

@test "cleanup tears down iptables and interface without touching daemons" {
    run run_cleanup_mocked
    [[ "$output" != *"kill "* ]]
    [[ "$output" != *"wait "* ]]
}

@test "cleanup removes iptables rules without OUTGOINGS" {
    run run_cleanup_mocked
    [[ "$output" == *"iptables -t nat -D POSTROUTING -s 192.168.254.0/24 -j MASQUERADE"* ]]
    [[ "$output" == *"iptables -D FORWARD -o wlan0 -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT"* ]]
    [[ "$output" == *"iptables -D FORWARD -i wlan0 -j ACCEPT"* ]]
}

@test "cleanup removes iptables rules with single OUTGOING" {
    export OUTGOINGS="eth0"
    run run_cleanup_mocked
    [[ "$output" == *"iptables -t nat -D POSTROUTING -s 192.168.254.0/24 -o eth0 -j MASQUERADE"* ]]
    [[ "$output" == *"iptables -D FORWARD -i eth0 -o wlan0 -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT"* ]]
    [[ "$output" == *"iptables -D FORWARD -i wlan0 -o eth0 -j ACCEPT"* ]]
}

@test "cleanup removes iptables rules with multiple OUTGOINGS" {
    export OUTGOINGS="eth0,eth1"
    run run_cleanup_mocked
    [[ "$output" == *"Removing iptables for outgoing traffics on eth0..."* ]]
    [[ "$output" == *"Removing iptables for outgoing traffics on eth1..."* ]]
    [[ "$output" == *"iptables -t nat -D POSTROUTING -s 192.168.254.0/24 -o eth0 -j MASQUERADE"* ]]
    [[ "$output" == *"iptables -t nat -D POSTROUTING -s 192.168.254.0/24 -o eth1 -j MASQUERADE"* ]]
}

@test "cleanup removes only configured AP address and brings link down" {
    run run_cleanup_mocked
    [[ "$output" == *"ip addr del 192.168.254.1/24 dev wlan0"* ]]
    [[ "$output" == *"ip link set wlan0 down"* ]]
}

@test "cleanup teardown does not flush all interface addresses" {
    run run_cleanup_mocked
    [[ "$output" != *"ip addr flush"* ]]
}

@test "interface_teardown removes only AP_ADDR (issue #188)" {
    . lib/sys/interface.sh
    INTERFACE="wlan0"
    AP_ADDR="192.168.254.1"
    DHCP_PREFIX=""
    _INTERFACE_SETUP_ACTIVE=1
    local log
    log=$(mktemp)
    ip() { echo "ip $@" >> "$log"; }
    interface_teardown
    grep -q "ip addr del 192.168.254.1/24 dev wlan0" "$log"
    ! grep -q "addr flush" "$log"
    rm -f "$log"
}

@test "cleanup skips interface teardown when INTERFACE unset" {
    export INTERFACE=""
    run run_cleanup_mocked
    [[ "$output" != *"ip addr flush"* ]]
    [[ "$output" != *"ip link set"* ]]
}

@test "cleanup exits with status 0" {
    load_cleanup
    run cleanup
    [ "$status" -eq 0 ]
}

@test "cleanup before any setup performs no host-state mutations (#484)" {
    local log="${BATS_TEST_TMPDIR}/noop.log"
    rm -f "${log}"
    REPO_ROOT="${BATS_TEST_DIRNAME}/.." LOG="${log}" \
    run bash -c '
        . "${REPO_ROOT}/lib/core/lifecycle.sh"
        . "${REPO_ROOT}/lib/sys/nat.sh"
        . "${REPO_ROOT}/lib/sys/interface.sh"
        . "${REPO_ROOT}/lib/sys/ipv6.sh"
        eval "$(sed -n "/^cleanup()/,/^}/p" "${REPO_ROOT}/wlanstart.sh")"
        export INTERFACE=wlan0 AP_ADDR=192.168.254.1 SUBNET=192.168.254.0 OUTGOINGS= IPV6=1
        iptables() { echo "iptables $*" >> "${LOG}"; }
        ip6tables() { echo "ip6tables $*" >> "${LOG}"; }
        ip() { echo "ip $*" >> "${LOG}"; }
        cleanup
    '
    [ "$status" -eq 0 ]
    [[ "$output" == *"Shutting down..."* ]]
    [[ "$output" != *"Removing iptables rules"* ]]
    [[ "$output" != *"Removing ip6tables rules"* ]]
    [[ "$output" != *"Removing 192.168.254.1"* ]]
    [ ! -s "${log}" ]
}

@test "cleanup only reverts modules whose setup started (#484)" {
    local log="${BATS_TEST_TMPDIR}/partial-state.log"
    rm -f "${log}"
    REPO_ROOT="${BATS_TEST_DIRNAME}/.." LOG="${log}" \
    run bash -c '
        . "${REPO_ROOT}/lib/core/lifecycle.sh"
        . "${REPO_ROOT}/lib/sys/nat.sh"
        . "${REPO_ROOT}/lib/sys/interface.sh"
        . "${REPO_ROOT}/lib/sys/ipv6.sh"
        export INTERFACE=wlan0 AP_ADDR=192.168.254.1 SUBNET=192.168.254.0 OUTGOINGS= IPV6=1
        _NAT_RULES_APPLIED=1
        iptables() { echo "iptables $*" >> "${LOG}"; }
        ip6tables() { echo "ip6tables $*" >> "${LOG}"; }
        ip() { echo "ip $*" >> "${LOG}"; }
        lifecycle_run_teardown
    '
    [ "$status" -eq 0 ]
    grep -q -- "iptables -t nat -D POSTROUTING" "${log}"
    ! grep -q '^ip6tables ' "${log}"
    ! grep -q '^ip ' "${log}"
}
