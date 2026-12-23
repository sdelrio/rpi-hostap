#!/usr/bin/env bats

setup() {
    . "${BATS_TEST_DIRNAME}/../lib/core/ssid_hidden.sh"
    unset HIDE_SSID
}

@test "HIDE_SSID not set produces no config line" {
    run ssid_hidden_compute_line
    [ "$status" -eq 0 ]
    [ "$output" = "" ]
}

@test "HIDE_SSID=1 produces ssid_hidden=1" {
    HIDE_SSID=1
    run ssid_hidden_compute_line
    [ "$status" -eq 0 ]
    [ "$output" = "ssid_hidden=1" ]
}

@test "HIDE_SSID=0 produces no config line (#486)" {
    HIDE_SSID=0
    run ssid_hidden_compute_line
    [ "$status" -eq 0 ]
    [ "$output" = "" ]
}

@test "HIDE_SSID empty string produces no config line (#486)" {
    HIDE_SSID=""
    run ssid_hidden_compute_line
    [ "$status" -eq 0 ]
    [ "$output" = "" ]
}

@test "HIDE_SSID invalid value fails validation with option name (#486)" {
    HIDE_SSID=yes
    run ssid_hidden_compute_line
    [ "$status" -ne 0 ]
    [[ "$output" == *"Invalid HIDE_SSID 'yes'. Must be 0 or 1."* ]]
}
