# shellcheck shell=bash
# shellcheck disable=SC2154
# Read-only runtime state audit used by `wlanstart.sh --check` (issue #288).
#
# Compares live system state against the resolved environment and reports
# each item as OK/FAIL. Never mutates state: only rule existence checks
# (iptables -C), reads of sysctl files and `ip addr/link show` queries.
#
# Requires nat.sh (nat_parse_outgoings) and the resolved env (INTERFACE,
# SUBNET, AP_ADDR, DHCP_PREFIX, OUTGOINGS, IPV6).

IPTABLES_BASE="${IPTABLES_BASE:-iptables}"
IP6TABLES_BASE="${IP6TABLES_BASE:-ip6tables}"
CHECK_IP_BASE="${CHECK_IP_BASE:-${IP_BASE:-ip}}"
CHECK_SYSCTL_BASE="${CHECK_SYSCTL_BASE:-${SYSCTL_BASE:-/proc/sys/net/ipv4}}"

_check_prefix() {
    echo "${SUBNET}/${DHCP_PREFIX:-24}"
}

# Collects audit results into parallel arrays (no associative arrays for
# Bash 3.2 portability). Each entry has a stable id, display label, and
# status of ok or fail (#488).
_CHECK_IDS=()
_CHECK_LABELS=()
_CHECK_STATUSES=()
_CHECK_FAILURES=0

# _check_item runs the given check command read-only and records its result.
_check_item() {
    local id="$1" label="$2"
    shift 2
    _CHECK_IDS+=("${id}")
    _CHECK_LABELS+=("${label}")
    if "$@" > /dev/null 2>&1 ; then
        _CHECK_STATUSES+=("ok")
    else
        _CHECK_STATUSES+=("fail")
        return 1
    fi
}

_check_masquerade_rule() {
    local int
    if [ "${OUTGOINGS}" ] ; then
        nat_parse_outgoings || return 1
        for int in "${ints[@]}" ; do
            "${IPTABLES_BASE}" -t nat -C POSTROUTING \
                -s "$(_check_prefix)" -o "${int}" -j MASQUERADE 2> /dev/null || return 1
        done
    else
        "${IPTABLES_BASE}" -t nat -C POSTROUTING \
            -s "$(_check_prefix)" -j MASQUERADE 2> /dev/null
    fi
}

_check_forward_rules() {
    local int
    if [ "${OUTGOINGS}" ] ; then
        nat_parse_outgoings || return 1
        for int in "${ints[@]}" ; do
            "${IPTABLES_BASE}" -C FORWARD \
                -i "${int}" -o "${INTERFACE}" -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT 2> /dev/null || return 1
            "${IPTABLES_BASE}" -C FORWARD \
                -i "${INTERFACE}" -o "${int}" -j ACCEPT 2> /dev/null || return 1
        done
    else
        "${IPTABLES_BASE}" -C FORWARD \
            -o "${INTERFACE}" -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT 2> /dev/null || return 1
        "${IPTABLES_BASE}" -C FORWARD \
            -i "${INTERFACE}" -j ACCEPT 2> /dev/null
    fi
}

_check_ipv6_rules() {
    local int
    if [ "${OUTGOINGS}" ] ; then
        nat_parse_outgoings || return 1
        for int in "${ints[@]}" ; do
            "${IP6TABLES_BASE}" -C FORWARD \
                -i "${int}" -o "${INTERFACE}" -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT 2> /dev/null || return 1
            "${IP6TABLES_BASE}" -C FORWARD \
                -i "${INTERFACE}" -o "${int}" -j ACCEPT 2> /dev/null || return 1
        done
    else
        "${IP6TABLES_BASE}" -C FORWARD \
            -o "${INTERFACE}" -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT 2> /dev/null || return 1
        "${IP6TABLES_BASE}" -C FORWARD \
            -i "${INTERFACE}" -j ACCEPT 2> /dev/null
    fi
}

_check_sysctls() {
    local i val
    for i in ip_forward ip_dynaddr ; do
        val="$(cat "${CHECK_SYSCTL_BASE}/${i}" 2>/dev/null)"
        [ "${val}" = "1" ] || return 1
    done
}

_check_interface_addr() {
    "${CHECK_IP_BASE}" link show dev "${INTERFACE}" 2> /dev/null | grep -q '<[^>]*UP' \
        && "${CHECK_IP_BASE}" addr show dev "${INTERFACE}" 2> /dev/null \
            | grep -q " ${AP_ADDR}/${DHCP_PREFIX:-24} "
}

# _check_collect_audit runs every audit item and fills the result arrays.
_check_collect_audit() {
    _CHECK_IDS=()
    _CHECK_LABELS=()
    _CHECK_STATUSES=()
    _CHECK_FAILURES=0
    local prefix
    prefix=$(_check_prefix)

    _check_item masquerade "MASQUERADE rule for ${prefix}" _check_masquerade_rule || _CHECK_FAILURES=$((_CHECK_FAILURES + 1))
    _check_item forward "FORWARD rules for ${INTERFACE}" _check_forward_rules || _CHECK_FAILURES=$((_CHECK_FAILURES + 1))
    if [ "${IPV6:-0}" = "1" ] ; then
        _check_item ipv6_forward "ip6tables FORWARD rules for ${INTERFACE}" _check_ipv6_rules || _CHECK_FAILURES=$((_CHECK_FAILURES + 1))
    fi
    _check_item sysctls "sysctls ip_forward/ip_dynaddr = 1" _check_sysctls || _CHECK_FAILURES=$((_CHECK_FAILURES + 1))
    _check_item interface_addr "${AP_ADDR}/${DHCP_PREFIX:-24} assigned to ${INTERFACE}, link UP" _check_interface_addr || _CHECK_FAILURES=$((_CHECK_FAILURES + 1))
}

# _check_render_text prints the collected results in the original text format.
_check_render_text() {
    local i
    local count=${#_CHECK_LABELS[@]}
    for ((i = 0; i < count; i++)); do
        if [ "${_CHECK_STATUSES[i]}" = "ok" ] ; then
            echo "[OK]   ${_CHECK_LABELS[i]}"
        else
            echo "[FAIL] ${_CHECK_LABELS[i]}"
        fi
    done
    if [ "${_CHECK_FAILURES}" -ne 0 ] ; then
        echo "[Error] Check failed with ${_CHECK_FAILURES} failure(s)." >&2
    fi
}

# _check_json_escape prints a JSON string-escaped value without quotes.
_check_json_escape() {
    local value=${1-} escaped c code out="" i
    local LC_ALL=C

    value=${value//\\/\\\\}
    value=${value//\"/\\\"}
    escaped=${value}
    for ((i = 0; i < ${#escaped}; i++)); do
        c=${escaped:i:1}
        if [[ "${c}" =~ [[:cntrl:]] ]] ; then
            printf -v code '\\u%04x' "'${c}"
            out+="${code}"
        else
            out+="${c}"
        fi
    done
    printf '%s' "${out}"
}

# _check_render_json prints the collected results as a JSON document.
_check_render_json() {
    local i
    local count=${#_CHECK_LABELS[@]}
    local ok="false" ipv6="false"

    [ "${_CHECK_FAILURES}" -eq 0 ] && ok="true"
    [ "${IPV6:-0}" = "1" ] && ipv6="true"

    printf '{\n'
    printf '  "interface": "%s",\n' "$(_check_json_escape "${INTERFACE:-}")"
    printf '  "subnet": "%s",\n' "$(_check_json_escape "${SUBNET:-}")"
    printf '  "prefix": %s,\n' "${DHCP_PREFIX:-24}"
    printf '  "ap_addr": "%s",\n' "$(_check_json_escape "${AP_ADDR:-}")"
    printf '  "ipv6": %s,\n' "${ipv6}"
    printf '  "ok": %s,\n' "${ok}"
    printf '  "failures": %s,\n' "${_CHECK_FAILURES}"
    printf '  "checks": [\n'
    for ((i = 0; i < count; i++)); do
        printf '    {"id": "%s", "label": "%s", "status": "%s"}' \
            "$(_check_json_escape "${_CHECK_IDS[i]}")" \
            "$(_check_json_escape "${_CHECK_LABELS[i]}")" \
            "$(_check_json_escape "${_CHECK_STATUSES[i]}")"
        if [ "${i}" -lt $((count - 1)) ] ; then
            printf ',\n'
        else
            printf '\n'
        fi
    done
    printf '  ]\n}\n'
}

# check_run_audit audits every runtime item, reporting OK/FAIL per item.
# Returns non-zero (after listing all failures) when any check fails.
check_run_audit() {
    _check_collect_audit
    _check_render_text
    [ "${_CHECK_FAILURES}" -eq 0 ]
}

# check_run_audit_json audits every runtime item and prints a JSON document.
# Returns non-zero when any check fails; no text summary is written.
check_run_audit_json() {
    _check_collect_audit
    _check_render_json
    [ "${_CHECK_FAILURES}" -eq 0 ]
}
