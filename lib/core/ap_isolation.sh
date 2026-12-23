# shellcheck shell=bash
# Shared AP isolation logic used by wlanstart.sh and tests.
#
# ap_isolation_validate and ap_isolation_compute_line read AP_ISOLATION from
# the environment. Accepted values are unset/empty and 0 (disabled) or 1
# (enabled); ap_isolation_compute_line prints `ap_isolate=1` only when enabled.

# shellcheck source=lib/core/validation.sh
. "$(dirname "${BASH_SOURCE[0]}")/validation.sh"

ap_isolation_validate() {
    validation_validate_boolean AP_ISOLATION "${AP_ISOLATION:-}"
}

ap_isolation_compute_line() {
    ap_isolation_validate || return 1
    if [ "${AP_ISOLATION:-}" = "1" ] ; then
        echo "ap_isolate=1"
    fi
}
