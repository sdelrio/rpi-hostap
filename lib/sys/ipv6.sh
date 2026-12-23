# shellcheck shell=bash
# Shared optional IPv6 support used by wlanstart.sh and tests.
#
# IPv6 is off by default. When IPV6=1:
#   - net.ipv6.conf.all.forwarding is set to 1
#   - dnsmasq announces RA/stateless DHCPv6 on the AP interface
#   - ip6tables FORWARD rules mirror the IPv4 handling
#
# ipv6_compute_dnsmasq_conf prints the extra dnsmasq.conf line (or nothing
# when disabled). Messages go to stderr.

# Ensure nat_parse_outgoings (lib/sys/nat.sh) is available so the rule functions
# below are self-contained and can be called without nat_apply_rules first.
# Prefer the declarative loader when present; fall back to a direct source
# for consumers that source this module without lib/bootstrap.sh.
if declare -F require_module > /dev/null 2>&1 ; then
    require_module nat
elif ! declare -F nat_parse_outgoings > /dev/null 2>&1 ; then
    # shellcheck source=lib/sys/nat.sh
    . "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/nat.sh"
fi
ipv6_compute_dnsmasq_conf() {
    if [ "${IPV6:-0}" != "1" ] ; then
        echo "[Info] IPV6 not enabled, skipping IPv6 RA/DHCPv6 configuration." >&2
        return 1
    fi
    echo "dhcp-range=::,constructor:${INTERFACE},ra-names,stateless"
}

# ipv6_enable_forwarding sets the forwarding sysctl via /proc, tolerating
# missing entries. IPV6_SYSCTL_BASE can be overridden in tests to point at
# a stubbed procfs tree.
IPV6_SYSCTL_BASE="${IPV6_SYSCTL_BASE:-/proc/sys/net/ipv6}"

ipv6_enable_forwarding() {
    echo 1 > "${IPV6_SYSCTL_BASE}/conf/all/forwarding" 2>/dev/null \
        || echo "[Warning] Cannot set net.ipv6.conf.all.forwarding" >&2
}

# Tracks whether ipv6_apply_rules has begun mutating ip6tables (#484).
_IPV6_RULES_APPLIED=0

# ipv6_apply_rules adds ip6tables FORWARD rules mirroring the IPv4 ones.
# shellcheck disable=SC2154
ipv6_apply_rules() {
    if [ "${OUTGOINGS}" ] ; then
        local int
        nat_validate_outgoings || return 1
        _IPV6_RULES_APPLIED=1
        for int in "${ints[@]}" ; do
            ip6tables -D FORWARD -i "${int}" -o "${INTERFACE}" -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT > /dev/null 2>&1 || true
            ip6tables -A FORWARD -i "${int}" -o "${INTERFACE}" -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT || return 1

            ip6tables -D FORWARD -i "${INTERFACE}" -o "${int}" -j ACCEPT > /dev/null 2>&1 || true
            ip6tables -A FORWARD -i "${INTERFACE}" -o "${int}" -j ACCEPT || return 1
        done
    else
        _IPV6_RULES_APPLIED=1
        ip6tables -D FORWARD -o "${INTERFACE}" -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT > /dev/null 2>&1 || true
        ip6tables -A FORWARD -o "${INTERFACE}" -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT || return 1

        ip6tables -D FORWARD -i "${INTERFACE}" -j ACCEPT > /dev/null 2>&1 || true
        ip6tables -A FORWARD -i "${INTERFACE}" -j ACCEPT || return 1
    fi
}

# ipv6_teardown removes the ip6tables rules, but only when IPv6 support
# was actually enabled at startup and ipv6_apply_rules started applying rules.
# Registered as a teardown hook so the IPV6 flag check lives next to the
# feature instead of in cleanup().
ipv6_teardown() {
    if [ "${IPV6:-0}" = "1" ] ; then
        ipv6_remove_rules
    fi
}

# Teardown hook registration for the phase-based lifecycle (issue #241).
# Reverse-dependency order: registered after nat, before interface.
PHASE_TEARDOWN+=("ipv6_teardown")

# ipv6_remove_rules deletes the ip6tables rules added by ipv6_apply_rules.
# It is a no-op when ipv6_apply_rules never applied or attempted any rules (#484).
ipv6_remove_rules() {
    if [ "${_IPV6_RULES_APPLIED:-0}" != "1" ] ; then
        return 0
    fi
    echo "Removing ip6tables rules..."
    if [ "${OUTGOINGS}" ] ; then
        local int
        nat_parse_outgoings
        for int in "${ints[@]}" ; do
            ip6tables -D FORWARD -i "${int}" -o "${INTERFACE}" -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT > /dev/null 2>&1 || true
            ip6tables -D FORWARD -i "${INTERFACE}" -o "${int}" -j ACCEPT > /dev/null 2>&1 || true
        done
    else
        ip6tables -D FORWARD -o "${INTERFACE}" -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT > /dev/null 2>&1 || true
        ip6tables -D FORWARD -i "${INTERFACE}" -j ACCEPT > /dev/null 2>&1 || true
    fi
}
