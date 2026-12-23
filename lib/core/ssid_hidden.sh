# shellcheck shell=bash
# Shared hidden SSID logic used by wlanstart.sh and tests.
#
# ssid_hidden_validate and ssid_hidden_compute_line read HIDE_SSID from the
# environment. Accepted values are unset/empty and 0 (disabled) or 1 (enabled);
# ssid_hidden_compute_line prints hostapd's `ssid_hidden=1` only when enabled.

# shellcheck source=lib/core/validation.sh
. "$(dirname "${BASH_SOURCE[0]}")/validation.sh"

ssid_hidden_validate() {
    validation_validate_boolean HIDE_SSID "${HIDE_SSID:-}"
}

ssid_hidden_compute_line() {
    ssid_hidden_validate || return 1
    if [ "${HIDE_SSID:-}" = "1" ] ; then
        echo "ssid_hidden=1"
    fi
}
