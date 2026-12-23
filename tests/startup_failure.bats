#!/usr/bin/env bats

# Regression tests for graceful cleanup on startup failures after state has
# already been mutated (issue #482). Scenarios run extracted wlanstart.sh
# branches with stubbed system commands so they stay hermetic.

REPO_ROOT="$(cd "$(dirname "$BATS_TEST_FILENAME")/.." && pwd)"
SCRIPT="${REPO_ROOT}/wlanstart.sh"

write_preamble() {
    local scenario=$1
    local events=$2
    cat > "${scenario}" <<EOF
. "${REPO_ROOT}/lib/core/lifecycle.sh"
. "${REPO_ROOT}/lib/sys/nat.sh"
. "${REPO_ROOT}/lib/sys/ipv6.sh"
. "${REPO_ROOT}/lib/sys/interface.sh"
eval "\$(sed -n '/^cleanup()/,/^}/p' "${SCRIPT}")"
export INTERFACE=wlan0 AP_ADDR=192.168.254.1 SUBNET=192.168.254.0 OUTGOINGS="" DHCP_PREFIX=24
LOG="${events}"
EOF
}

@test "interface_setup failure at link up performs no teardown mutations" {
    local scenario="${BATS_TEST_TMPDIR}/iface-link.sh"
    local events="${BATS_TEST_TMPDIR}/iface-link.log"
    rm -f "${events}"
    write_preamble "${scenario}" "${events}"
    cat >> "${scenario}" <<EOF
ip() {
    echo "ip \$*" >> "\${LOG}"
    case "\$*" in
        "link set wlan0 up") return 1 ;;
    esac
    return 0
}
iptables() { echo "iptables \$*" >> "\${LOG}"; }
ip6tables() { echo "ip6tables \$*" >> "\${LOG}"; }
$(grep -F 'interface_setup ||' "${SCRIPT}")
EOF

    run bash "${scenario}"
    [ "$status" -ne 0 ]
    [ "$(grep -c 'Shutting down...' <<<"${output}")" -eq 1 ]
    grep -qx 'ip link set wlan0 up' "${events}"
    ! grep -q '^ip addr del ' "${events}"
    ! grep -q '^ip link set wlan0 down$' "${events}"
    ! grep -q '^iptables ' "${events}"
    ! grep -q '^ip6tables ' "${events}"
}

@test "interface_setup failure after addr flush runs cleanup and reverts interface" {
    local scenario="${BATS_TEST_TMPDIR}/iface-flush.sh"
    local events="${BATS_TEST_TMPDIR}/iface-flush.log"
    rm -f "${events}"
    write_preamble "${scenario}" "${events}"
    cat >> "${scenario}" <<EOF
ip() {
    echo "ip \$*" >> "\${LOG}"
    case "\$*" in
        "addr flush dev wlan0") return 1 ;;
    esac
    return 0
}
iptables() { echo "iptables \$*" >> "\${LOG}"; }
ip6tables() { echo "ip6tables \$*" >> "\${LOG}"; }
$(grep -F 'interface_setup ||' "${SCRIPT}")
EOF

    run bash "${scenario}"
    [ "$status" -ne 0 ]
    [ "$(grep -c 'Shutting down...' <<<"${output}")" -eq 1 ]
    grep -qx 'ip link set wlan0 up' "${events}"
    grep -qx 'ip addr flush dev wlan0' "${events}"
    grep -qx 'ip addr del 192.168.254.1/24 dev wlan0' "${events}"
    grep -qx 'ip link set wlan0 down' "${events}"
    [ "$(grep -c '^ip addr del ' "${events}")" -eq 1 ]
    [ "$(grep -c '^ip link set wlan0 down$' "${events}")" -eq 1 ]
}

@test "interface_setup failure after addr add runs cleanup and reverts interface" {
    local scenario="${BATS_TEST_TMPDIR}/iface-add.sh"
    local events="${BATS_TEST_TMPDIR}/iface-add.log"
    rm -f "${events}"
    write_preamble "${scenario}" "${events}"
    cat >> "${scenario}" <<EOF
ip() {
    echo "ip \$*" >> "\${LOG}"
    case "\$*" in
        "addr add 192.168.254.1/24 dev wlan0") return 1 ;;
    esac
    return 0
}
iptables() { echo "iptables \$*" >> "\${LOG}"; }
ip6tables() { echo "ip6tables \$*" >> "\${LOG}"; }
$(grep -F 'interface_setup ||' "${SCRIPT}")
EOF

    run bash "${scenario}"
    [ "$status" -ne 0 ]
    [ "$(grep -c 'Shutting down...' <<<"${output}")" -eq 1 ]
    grep -qx 'ip addr add 192.168.254.1/24 dev wlan0' "${events}"
    grep -qx 'ip addr del 192.168.254.1/24 dev wlan0' "${events}"
    grep -qx 'ip link set wlan0 down' "${events}"
    [ "$(grep -n '^ip addr add ' "${events}" | cut -d: -f1)" -lt \
      "$(grep -n '^ip addr del ' "${events}" | cut -d: -f1)" ]
}

@test "radio_apply_tx_power failure runs cleanup and tears down interface" {
    local scenario="${BATS_TEST_TMPDIR}/txpower.sh"
    local events="${BATS_TEST_TMPDIR}/txpower.log"
    rm -f "${events}"
    write_preamble "${scenario}" "${events}"
    cat >> "${scenario}" <<EOF
. "${REPO_ROOT}/lib/sys/radio.sh"
ip() { echo "ip \$*" >> "\${LOG}"; }
iptables() { echo "iptables \$*" >> "\${LOG}"; }
ip6tables() { echo "ip6tables \$*" >> "\${LOG}"; }
iw() { echo "iw \$*" >> "\${LOG}"; return 1; }
export TX_POWER=15 COUNTRY_CODE=EU
interface_setup
$(grep -F 'radio_apply_tx_power ||' "${SCRIPT}")
EOF

    run bash "${scenario}"
    [ "$status" -ne 0 ]
    [ "$(grep -c 'Shutting down...' <<<"${output}")" -eq 1 ]
    grep -qx 'ip addr add 192.168.254.1/24 dev wlan0' "${events}"
    grep -qx 'iw dev wlan0 set txpower fixed 15' "${events}"
    grep -qx 'ip addr del 192.168.254.1/24 dev wlan0' "${events}"
    grep -qx 'ip link set wlan0 down' "${events}"
    [ "$(grep -c '^ip addr del ' "${events}")" -eq 1 ]
    [ "$(grep -c '^ip link set wlan0 down$' "${events}")" -eq 1 ]
}

@test "dnsmasq config write failure runs cleanup for interface, NAT, and IPv6 state" {
    local scenario="${BATS_TEST_TMPDIR}/dnsmasq-write.sh"
    local events="${BATS_TEST_TMPDIR}/dnsmasq-write.log"
    rm -f "${events}"
    write_preamble "${scenario}" "${events}"
    cat >> "${scenario}" <<EOF
export IPV6=1
ip() { echo "ip \$*" >> "\${LOG}"; }
iptables() { echo "iptables \$*" >> "\${LOG}"; }
ip6tables() { echo "ip6tables \$*" >> "\${LOG}"; }
atomic_write_config() { echo "atomic_write_config \$*" >> "\${LOG}"; echo "FAILURE" >> "\${LOG}"; return 1; }
interface_setup
nat_apply_rules
ipv6_apply_rules
$(grep -F 'atomic_write_config dnsmasq_conf_emit' "${SCRIPT}")
EOF

    run bash "${scenario}"
    [ "$status" -ne 0 ]
    [ "$(grep -c 'Shutting down...' <<<"${output}")" -eq 1 ]
    local cleanup_log
    cleanup_log=$(sed -n '/^FAILURE$/,$p' "${events}")
    grep -qx 'ip addr del 192.168.254.1/24 dev wlan0' <<<"${cleanup_log}"
    grep -qx 'ip link set wlan0 down' <<<"${cleanup_log}"
    grep -Fq 'iptables -t nat -D POSTROUTING -s 192.168.254.0/24 -j MASQUERADE' <<<"${cleanup_log}"
    grep -Fq 'iptables -D FORWARD -o wlan0 -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT' <<<"${cleanup_log}"
    grep -Fq 'iptables -D FORWARD -i wlan0 -j ACCEPT' <<<"${cleanup_log}"
    grep -Fq 'ip6tables -D FORWARD -o wlan0 -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT' <<<"${cleanup_log}"
    grep -Fq 'ip6tables -D FORWARD -i wlan0 -j ACCEPT' <<<"${cleanup_log}"
    [ "$(grep -c '^iptables .*-D ' <<<"${cleanup_log}")" -eq 3 ]
    [ "$(grep -c '^ip6tables -D ' <<<"${cleanup_log}")" -eq 2 ]
    [ "$(grep -c '^ip addr del ' <<<"${cleanup_log}")" -eq 1 ]
    [ "$(grep -c '^ip link set wlan0 down$' <<<"${cleanup_log}")" -eq 1 ]
}

@test "partial NAT rule apply failure cleans up previously applied rules" {
    local scenario="${BATS_TEST_TMPDIR}/nat-partial.sh"
    local events="${BATS_TEST_TMPDIR}/nat-partial.log"
    rm -f "${events}"
    write_preamble "${scenario}" "${events}"
    cat >> "${scenario}" <<EOF
ip() { echo "ip \$*" >> "\${LOG}"; }
iptables() {
    echo "iptables \$*" >> "\${LOG}"
    case "\$*" in
        "-A FORWARD -o wlan0 -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT") echo "FAILURE" >> "\${LOG}"; return 1 ;;
    esac
    return 0
}
ip6tables() { echo "ip6tables \$*" >> "\${LOG}"; }
$(grep -F 'nat_apply_rules ||' "${SCRIPT}")
EOF

    run bash "${scenario}"
    [ "$status" -ne 0 ]
    [ "$(grep -c 'Shutting down...' <<<"${output}")" -eq 1 ]
    local cleanup_log
    cleanup_log=$(sed -n '/^FAILURE$/,$p' "${events}")
    grep -Fq -- 'iptables -t nat -D POSTROUTING -s 192.168.254.0/24 -j MASQUERADE' <<<"${cleanup_log}"
    grep -Fq -- 'iptables -D FORWARD -o wlan0 -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT' <<<"${cleanup_log}"
    grep -Fq -- 'iptables -D FORWARD -i wlan0 -j ACCEPT' <<<"${cleanup_log}"
    [ "$(grep -c '^iptables .*-A ' <<<"${cleanup_log}")" -eq 0 ]
}

@test "partial IPv6 rule apply failure cleans up previously applied rules" {
    local scenario="${BATS_TEST_TMPDIR}/ipv6-partial.sh"
    local events="${BATS_TEST_TMPDIR}/ipv6-partial.log"
    rm -f "${events}"
    write_preamble "${scenario}" "${events}"
    cat >> "${scenario}" <<EOF
export IPV6=1
ip() { echo "ip \$*" >> "\${LOG}"; }
iptables() { echo "iptables \$*" >> "\${LOG}"; }
ip6tables() {
    echo "ip6tables \$*" >> "\${LOG}"
    case "\$*" in
        "-A FORWARD -o wlan0 -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT") echo "FAILURE" >> "\${LOG}"; return 1 ;;
    esac
    return 0
}
$(grep -F 'ipv6_apply_rules ||' "${SCRIPT}")
EOF

    run bash "${scenario}"
    [ "$status" -ne 0 ]
    [ "$(grep -c 'Shutting down...' <<<"${output}")" -eq 1 ]
    local cleanup_log
    cleanup_log=$(sed -n '/^FAILURE$/,$p' "${events}")
    grep -Fq -- 'ip6tables -D FORWARD -o wlan0 -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT' <<<"${cleanup_log}"
    grep -Fq -- 'ip6tables -D FORWARD -i wlan0 -j ACCEPT' <<<"${cleanup_log}"
    [ "$(grep -c '^ip6tables .*-A ' <<<"${cleanup_log}")" -eq 0 ]
}
