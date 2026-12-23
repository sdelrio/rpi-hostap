#!/usr/bin/env bats

# Tests exercise ap_isolation_compute_line() from lib/core/ap_isolation.sh —
# the exact code used by wlanstart.sh (no duplicated logic).

setup() {
    unset AP_ISOLATION
}

load_lib() {
    . "${BATS_TEST_DIRNAME}/../lib/core/ap_isolation.sh"
}

@test "AP_ISOLATION not set produces no config line" {
    load_lib
    run ap_isolation_compute_line
    [ "$status" -eq 0 ]
    [ "$output" = "" ]
}

@test "AP_ISOLATION=1 produces ap_isolate=1" {
    load_lib
    AP_ISOLATION=1
    run ap_isolation_compute_line
    [ "$status" -eq 0 ]
    [ "$output" = "ap_isolate=1" ]
}

@test "AP_ISOLATION=0 produces no config line (#486)" {
    load_lib
    AP_ISOLATION=0
    run ap_isolation_compute_line
    [ "$status" -eq 0 ]
    [ "$output" = "" ]
}

@test "AP_ISOLATION empty string produces no config line (#486)" {
    load_lib
    AP_ISOLATION=""
    run ap_isolation_compute_line
    [ "$status" -eq 0 ]
    [ "$output" = "" ]
}

@test "AP_ISOLATION invalid value fails validation with option name (#486)" {
    load_lib
    AP_ISOLATION=yes
    run ap_isolation_compute_line
    [ "$status" -ne 0 ]
    [[ "$output" == *"Invalid AP_ISOLATION 'yes'. Must be 0 or 1."* ]]
}
