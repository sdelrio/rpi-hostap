#!/usr/bin/env bats

# Shared MAX_STATIONS logic from lib/core/stations.sh

setup() {
    unset MAX_STATIONS
    unset _MAX_STA_CONF
    # shellcheck source=../lib/core/env.sh
    . "$(dirname "$BATS_TEST_FILENAME")/../lib/core/env.sh"
    # Default MAX_STATIONS now applied centrally in lib/core/env.sh (issue #237)
    env_resolve_config_env
    # shellcheck source=../lib/core/stations.sh
    . "$(dirname "$BATS_TEST_FILENAME")/../lib/core/stations.sh"
}

@test "default MAX_STATIONS=0 produces no config line" {
    run stations_compute_max_sta_conf
    [ "$status" -eq 0 ]
    [ "$output" = "" ]
}

@test "MAX_STATIONS=1 produces max_num_sta=1" {
    MAX_STATIONS=1
    run stations_compute_max_sta_conf
    [ "$status" -eq 0 ]
    [ "$output" = "max_num_sta=1" ]
}

@test "MAX_STATIONS=10 produces max_num_sta=10" {
    MAX_STATIONS=10
    run stations_compute_max_sta_conf
    [ "$status" -eq 0 ]
    [ "$output" = "max_num_sta=10" ]
}

@test "MAX_STATIONS=0 produces no config line" {
    MAX_STATIONS=0
    run stations_compute_max_sta_conf
    [ "$status" -eq 0 ]
    [ "$output" = "" ]
}

@test "negative MAX_STATIONS fails with error and no config line" {
    MAX_STATIONS=-5
    run stations_compute_max_sta_conf
    [ "$status" -ne 0 ]
    [[ "$output" == *"Invalid MAX_STATIONS"* ]]
    [[ "$output" != *"max_num_sta"* ]]
}

@test "non-numeric MAX_STATIONS fails with error and no config line" {
    MAX_STATIONS="abc"
    run stations_compute_max_sta_conf
    [ "$status" -ne 0 ]
    [[ "$output" == *"Invalid MAX_STATIONS"* ]]
    [[ "$output" != *"max_num_sta"* ]]
}

@test "MAX_STATIONS=0 does not produce warning" {
    MAX_STATIONS=0
    run stations_compute_max_sta_conf
    [ "$status" -eq 0 ]
    [[ "$output" != *"Invalid"* ]]
}

@test "MAX_STATIONS=10 does not produce warning" {
    MAX_STATIONS=10
    run stations_compute_max_sta_conf
    [ "$status" -eq 0 ]
    [[ "$output" != *"Invalid"* ]]
}

@test "invalid MAX_STATIONS aborts --validate with a specific error (#485)" {
    run env -i PATH="${PATH}" HOME="${HOME}" INTERFACE=wlan0 SSID=x WPA_PASSPHRASE=supersecret MAX_STATIONS=abc "${BATS_TEST_DIRNAME}/../wlanstart.sh" --validate
    [ "$status" -ne 0 ]
    [[ "$output" == *"Invalid MAX_STATIONS 'abc'"* ]]
    [[ "$output" != *"Invalid WPA configuration."* ]]
}

@test "invalid MAX_STATIONS aborts normal startup with a specific error (#485)" {
    local stubdir="${BATS_TEST_TMPDIR}/max-station-stubs"
    mkdir -p "${stubdir}"
    printf '#!/bin/bash\nexit 0\n' > "${stubdir}/iptables"
    chmod +x "${stubdir}/iptables"
    run env -i PATH="${PATH}" HOME="${HOME}" IPTABLES_BASE="${stubdir}/iptables" \
        INTERFACE=wlan0 SSID=x WPA_PASSPHRASE=supersecret MAX_STATIONS=abc \
        "${BATS_TEST_DIRNAME}/../wlanstart.sh"
    [ "$status" -ne 0 ]
    [[ "$output" == *"Invalid MAX_STATIONS 'abc'"* ]]
    [[ "$output" != *"Invalid WPA configuration."* ]]
}
