# shellcheck shell=bash
# hostapd.conf emission (issue #238): pure module, prints the generated
# hostapd.conf to stdout from the current environment. All computation is
# delegated to core compute helpers; no system commands are invoked.

# shellcheck source=lib/core/validation.sh
. "$(dirname "${BASH_SOURCE[0]}")/validation.sh"

# hostapd_conf_validate_ht validates HT_ENABLED for the shared validation
# phase and config emission (#486). VHT_ENABLED and HE_ENABLED are validated
# by channel_validate_vht/he in the shared phase and re-checked on emission.
hostapd_conf_validate_ht() {
    validation_validate_boolean HT_ENABLED "${HT_ENABLED:-}"
}

# Emit hostapd.conf to stdout from the current environment.
hostapd_conf_emit() {
    local wpa_conf ap_isolation_conf ssid_hidden_conf mac_filter_conf max_sta_conf ctrl_conf
    local ht_line="" vht_line="" he_line="" bool_errors=0

    hostapd_conf_validate_ht || bool_errors=$((bool_errors + 1))
    validation_validate_boolean VHT_ENABLED "${VHT_ENABLED:-}" || bool_errors=$((bool_errors + 1))
    validation_validate_boolean HE_ENABLED "${HE_ENABLED:-}" || bool_errors=$((bool_errors + 1))
    [ "${bool_errors}" -eq 0 ] || return 1

    wpa_conf=$(wpa_compute_conf) || return 1
    ap_isolation_conf=$(ap_isolation_compute_line) || return 1
    ssid_hidden_conf=$(ssid_hidden_compute_line) || return 1
    mac_filter_conf=$(mac_filter_compute_conf)
    max_sta_conf=$(stations_compute_max_sta_conf) || return 1
    ctrl_conf=$(ctrl_interface_compute_conf)

    if [ "${HT_ENABLED:-}" = "1" ] ; then ht_line="ieee80211n=1" ; fi
    if [ "${VHT_ENABLED:-}" = "1" ] ; then vht_line="ieee80211ac=1" ; fi
    if [ "${HE_ENABLED:-}" = "1" ] ; then he_line="ieee80211ax=1" ; fi

    printf '%s\n' \
        "interface=${INTERFACE}" \
        "${DRIVER+"driver=${DRIVER}"}" \
        "ssid=${SSID}" \
        "${ssid_hidden_conf}" \
        "hw_mode=${HW_MODE}" \
        "channel=${CHANNEL}" \
        "${COUNTRY_CODE+"country_code=${COUNTRY_CODE}"}" \
        "${wpa_conf}" \
        "wpa_ptk_rekey=600" \
        "wmm_enabled=1" \
        "${max_sta_conf}" \
        "${ap_isolation_conf}" \
        "${mac_filter_conf}" \
        "${ctrl_conf}" \
        "" \
        "# Activate channel selection for HT High Throughput (802.11an)" \
        "" \
        "${ht_line}" \
        "${HT_CAPAB+"ht_capab=${HT_CAPAB}"}" \
        "" \
        "# Activate channel selection for VHT Very High Throughput (802.11ac)" \
        "" \
        "${vht_line}" \
        "${VHT_CAPAB+"vht_capab=${VHT_CAPAB}"}" \
        "" \
        "# Activate channel selection for HE High Efficiency (802.11ax)" \
        "" \
        "${he_line}" \
        "${HE_CAPAB+"he_capab=${HE_CAPAB}"}"

    extra_opts_compute_lines
}
