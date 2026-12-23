#!/usr/bin/env bats

setup() {
    ROOT="${BATS_TEST_DIRNAME}/.."
    unset HW_MODE
    unset CHANNEL
    unset COUNTRY_CODE
    unset _ACS_WARNED
    unset _DFS_WARNED
    # shellcheck source=../lib/core/env.sh
    . "${ROOT}/lib/core/env.sh"
    # Defaults now live centrally in lib/core/env.sh (issue #237)
    env_resolve_config_env
    # shellcheck source=../lib/core/channel.sh
    . "${ROOT}/lib/core/channel.sh"
}

# --- g/b mode (2.4 GHz) ---

@test "default values pass validation" {
    run channel_validate
    [ "$status" -eq 0 ]
}

@test "hw_mode=g with channel 1 passes" {
    HW_MODE="g"
    CHANNEL="1"
    run channel_validate
    [ "$status" -eq 0 ]
}

@test "hw_mode=g with channel 13 passes (EU default)" {
    HW_MODE="g"
    CHANNEL="13"
    run channel_validate
    [ "$status" -eq 0 ]
}

@test "hw_mode=g with channel 14 fails (EU default)" {
    HW_MODE="g"
    CHANNEL="14"
    run channel_validate
    [ "$status" -eq 1 ]
    [[ "$output" == *"Error"*"Channel 14 is only allowed in Japan"* ]]
}

@test "hw_mode=g with channel 36 fails" {
    HW_MODE="g"
    CHANNEL="36"
    run channel_validate
    [ "$status" -eq 1 ]
    [[ "$output" == *"Error"*"not allowed"* ]]
}

@test "hw_mode=b with channel 1 passes" {
    HW_MODE="b"
    CHANNEL="1"
    run channel_validate
    [ "$status" -eq 0 ]
}

@test "hw_mode=b with channel 13 passes (EU default)" {
    HW_MODE="b"
    CHANNEL="13"
    run channel_validate
    [ "$status" -eq 0 ]
}

@test "hw_mode=b with channel 14 fails (EU default)" {
    HW_MODE="b"
    CHANNEL="14"
    run channel_validate
    [ "$status" -eq 1 ]
    [[ "$output" == *"Error"*"Channel 14 is only allowed in Japan"* ]]
}

# --- a mode (5 GHz) ---

@test "hw_mode=a with non-DFS low band channels passes (any country)" {
    HW_MODE="a"
    for ch in 36 40 44 48; do
        CHANNEL="${ch}"
        run channel_validate
        [ "$status" -eq 0 ]
    done
}

@test "hw_mode=a with high band channels 149-165 passes in US/CA/MX/JP" {
    HW_MODE="a"
    for cc in US CA MX JP us ca mx jp; do
        COUNTRY_CODE="${cc}"
        for ch in 149 153 157 161 165; do
            CHANNEL="${ch}"
            run channel_validate
            [ "$status" -eq 0 ]
        done
    done
}

@test "hw_mode=a rejects channel 149-165 in ETSI countries (issue #221)" {
    HW_MODE="a"
    for pair in "EU EU" "ES ES" "eu EU" "es ES" "ZZ ZZ"; do
        set -- ${pair}
        COUNTRY_CODE="$1"
        for ch in 149 153 157 161 165; do
            CHANNEL="${ch}"
            run channel_validate
            [ "$status" -eq 1 ]
            [[ "$output" == *"Error"*"Channel ${ch} not allowed for country $2"* ]]
        done
    done
}

@test "hw_mode=a rejects channel 149 without COUNTRY_CODE (EU fallback)" {
    HW_MODE="a"
    CHANNEL="149"
    run channel_validate
    [ "$status" -eq 1 ]
    [[ "$output" == *"Error"*"not allowed for country"* ]]
}

@test "hw_mode=a with DFS channel 52 warns but passes" {
    HW_MODE="a"
    CHANNEL="52"
    COUNTRY_CODE="EU"
    run channel_validate
    [ "$status" -eq 0 ]
    [[ "$output" == *"Warning"*"DFS"* ]]
}

@test "hw_mode=a with DFS channel 100 warns but passes" {
    HW_MODE="a"
    CHANNEL="100"
    run channel_validate
    [ "$status" -eq 0 ]
    [[ "$output" == *"Warning"*"DFS"* ]]
}

@test "hw_mode=a with DFS channel 144 warns but passes" {
    HW_MODE="a"
    CHANNEL="144"
    run channel_validate
    [ "$status" -eq 0 ]
    [[ "$output" == *"Warning"*"DFS"* ]]
}

@test "hw_mode=a with invalid channel fails with clear error" {
    HW_MODE="a"
    for ch in 15 34 50 145 1650; do
        CHANNEL="${ch}"
        run channel_validate
        [ "$status" -eq 1 ]
        [[ "$output" == *"Error"*"not allowed for hw_mode=a"* ]]
    done
}

@test "hw_mode=a rejects channel 11 (2.4 GHz only)" {
    HW_MODE="a"
    CHANNEL="11"
    run channel_validate
    [ "$status" -eq 1 ]
    [[ "$output" == *"Error"*"not allowed for hw_mode=a"* ]]
}

@test "hw_mode=a rejects channel 1 (2.4 GHz only)" {
    HW_MODE="a"
    CHANNEL="1"
    run channel_validate
    [ "$status" -eq 1 ]
    [[ "$output" == *"Error"*"not allowed for hw_mode=a"* ]]
}

# --- ACS (automatic channel selection) ---

@test "CHANNEL=acs passes with hw_mode=g and warns" {
    HW_MODE="g"
    CHANNEL="acs"
    run channel_validate
    [ "$status" -eq 0 ]
    [[ "$output" == *"Warning"*"acs"* ]]
}

@test "CHANNEL=acs passes with hw_mode=a and warns" {
    HW_MODE="a"
    CHANNEL="acs"
    run channel_validate
    [ "$status" -eq 0 ]
    [[ "$output" == *"Warning"*"HEALTHCHECK_START_PERIOD"* ]]
}

@test "CHANNEL=ACS (uppercase, case-insensitive) passes with any HW_MODE" {
    for hw in b g a; do
        HW_MODE="${hw}"
        CHANNEL="ACS"
        run channel_validate
        [ "$status" -eq 0 ]
    done
}

@test "CHANNEL=acs passes strict validation" {
    HW_MODE="g"
    CHANNEL="acs"
    run channel_validate_strict
    [ "$status" -eq 0 ]
    [[ "$output" == *"Warning"*"acs"* ]]
}

@test "CHANNEL=Acs and CHANNEL=aCS (mixed case) pass validation" {
    for value in Acs aCS AcS; do
        HW_MODE="g"
        CHANNEL="${value}"
        run channel_validate
        [ "$status" -eq 0 ]
    done
}

# --- informational warnings emit at most once per run (issue #231) ---

@test "ACS warning printed once across repeated calls" {
    run bash -c '
        . "'"${ROOT}"'/lib/core/channel.sh"
        HW_MODE="g"; CHANNEL="acs"; COUNTRY_CODE="EU"
        channel_validate || exit 1
        channel_validate || exit 1
        channel_validate_strict || exit 1
    '
    [ "$status" -eq 0 ]
    [ "$(printf '%s' "$output" | grep -c 'Warning')" -eq 2 ]
}

@test "DFS warning printed once across repeated calls" {
    run bash -c '
        . "'"${ROOT}"'/lib/core/channel.sh"
        HW_MODE="a"; CHANNEL="52"; COUNTRY_CODE="EU"
        channel_validate || exit 1
        CHANNEL="100"
        channel_validate || exit 1
    '
    [ "$status" -eq 0 ]
    [ "$(printf '%s' "$output" | grep -c 'Warning')" -eq 1 ]
}

@test "errors print on every call even after warnings were deduped" {
    HW_MODE="a"
    CHANNEL="acs"
    run channel_validate
    [ "$status" -eq 0 ]
    CHANNEL="11"
    run channel_validate
    [ "$status" -eq 1 ]
    [[ "$output" == *"Error"*"not allowed for hw_mode=a"* ]]
    run channel_validate
    [ "$status" -eq 1 ]
    [[ "$output" == *"Error"*"not allowed for hw_mode=a"* ]]
}

@test "emit_hostapd_conf emits channel=acs unchanged" {
    export INTERFACE=wlan0 SSID=test WPA_PASSPHRASE=passw0rd
    export HW_MODE=g CHANNEL=acs COUNTRY_CODE=EU WPA_VERSION=2
    export MAX_STATIONS=0
    . "${BATS_TEST_DIRNAME}/../lib/bootstrap.sh"
    require_module hostapd_conf
    run hostapd_conf_emit
    [ "$status" -eq 0 ]
    grep -qx 'channel=acs' <<< "$output"
}

# --- case normalization (issue #222) ---

@test "lowercase country code 'us' limits channel to 11" {
    COUNTRY_CODE="us"
    HW_MODE="g"
    CHANNEL="12"
    run channel_validate
    [ "$status" -eq 1 ]
    [[ "$output" == *"country US"* ]]
}

@test "lowercase country code 'jp' allows channel 14 with hw_mode=b" {
    COUNTRY_CODE="jp"
    HW_MODE="b"
    CHANNEL="14"
    run channel_validate
    [ "$status" -eq 0 ]
}

@test "uppercase hw_mode 'G' validates like 'g'" {
    HW_MODE="G"
    CHANNEL="1"
    run channel_validate_strict
    [ "$status" -eq 0 ]
}

@test "uppercase hw_mode 'A' validates like 'a'" {
    HW_MODE="A"
    CHANNEL="36"
    run channel_validate_strict
    [ "$status" -eq 0 ]
}

@test "uppercase hw_mode 'B' allows JP channel 14" {
    COUNTRY_CODE="JP"
    HW_MODE="B"
    CHANNEL="14"
    run channel_validate_strict
    [ "$status" -eq 0 ]
}

@test "VHT_ENABLED set with uppercase HW_MODE=A passes" {
    HW_MODE="A"
    VHT_ENABLED="1"
    run channel_validate_vht
    [ "$status" -eq 0 ]
}

@test "channel_validate normalizes env for generated hostapd.conf" {
    COUNTRY_CODE="us"
    HW_MODE="G"
    CHANNEL="6"
    channel_validate || exit 1
    [ "${HW_MODE}" = "g" ]
    [ "${COUNTRY_CODE}" = "US" ]
}

# --- non-numeric channel ---

@test "non-numeric channel with hw_mode=g fails" {
    HW_MODE="g"
    CHANNEL="foo"
    run channel_validate
    [ "$status" -eq 1 ]
    [[ "$output" == *"Error"*"positive integer"* ]]
}

@test "non-numeric channel with hw_mode=a fails" {
    HW_MODE="a"
    CHANNEL="bar"
    run channel_validate
    [ "$status" -eq 1 ]
    [[ "$output" == *"Error"*"positive integer"* ]]
}

@test "non-numeric channel with hw_mode=b fails" {
    HW_MODE="b"
    CHANNEL="baz"
    run channel_validate
    [ "$status" -eq 1 ]
    [[ "$output" == *"Error"*"positive integer"* ]]
}

# --- unknown hw_mode ---

@test "unknown hw_mode issues warning and passes" {
    HW_MODE="x"
    CHANNEL="1"
    run channel_validate
    [ "$status" -eq 0 ]
    [[ "$output" == *"Warning"*"Unknown hw_mode"* ]]
}

# --- country/regulatory domain validation ---

@test "US allows channel 11 but rejects 12" {
    COUNTRY_CODE="US"
    HW_MODE="g"
    CHANNEL="11"
    run channel_validate
    [ "$status" -eq 0 ]
    CHANNEL="12"
    run channel_validate
    [ "$status" -eq 1 ]
    [[ "$output" == *"not allowed for country US"* ]]
}

@test "CA rejects channel 12" {
    COUNTRY_CODE="CA"
    HW_MODE="g"
    CHANNEL="12"
    run channel_validate
    [ "$status" -eq 1 ]
}

@test "MX rejects channel 13" {
    COUNTRY_CODE="MX"
    HW_MODE="b"
    CHANNEL="13"
    run channel_validate
    [ "$status" -eq 1 ]
}

@test "EU allows channels 1-13 but rejects 14" {
    COUNTRY_CODE="EU"
    HW_MODE="g"
    for ch in 1 6 11 13; do
        CHANNEL="${ch}"
        run channel_validate
        [ "$status" -eq 0 ]
    done
    CHANNEL="14"
    run channel_validate
    [ "$status" -eq 1 ]
    [[ "$output" == *"Channel 14 is only allowed in Japan"* ]]
}

@test "UK/ES/DE treated as Europe (max 13)" {
    for cc in UK ES DE; do
        COUNTRY_CODE="${cc}"
        HW_MODE="g"
        CHANNEL="13"
        run channel_validate
        [ "$status" -eq 0 ]
        CHANNEL="14"
        run channel_validate
        [ "$status" -eq 1 ]
    done
}

@test "JP + hw_mode=b allows channels 1-14" {
    COUNTRY_CODE="JP"
    HW_MODE="b"
    for ch in 1 6 12 13 14; do
        CHANNEL="${ch}"
        run channel_validate
        [ "$status" -eq 0 ]
    done
}

@test "JP + hw_mode=b + channel 14 passes (802.11b Japan exception)" {
    COUNTRY_CODE="JP"
    HW_MODE="b"
    CHANNEL="14"
    run channel_validate
    [ "$status" -eq 0 ]
    run channel_validate_strict
    [ "$status" -eq 0 ]
}

@test "unknown country falls back to EU limits (max 13)" {
    COUNTRY_CODE="ZZ"
    HW_MODE="g"
    CHANNEL="13"
    run channel_validate
    [ "$status" -eq 0 ]
    CHANNEL="14"
    run channel_validate
    [ "$status" -eq 1 ]
}

@test "default region is EU (channel 14 rejected without COUNTRY_CODE)" {
    HW_MODE="g"
    CHANNEL="14"
    run channel_validate
    [ "$status" -eq 1 ]
}

@test "JP + hw_mode=g + channel 14 rejected with clear message" {
    COUNTRY_CODE="JP"
    HW_MODE="g"
    CHANNEL="14"
    run channel_validate
    [ "$status" -eq 1 ]
    [[ "$output" == *"Channel 14 is only allowed in Japan (COUNTRY_CODE=JP) with hw_mode=b (802.11b)"* ]]
    run channel_validate_strict
    [ "$status" -eq 1 ]
}

@test "JP + unknown hw_mode + channel 14 rejected" {
    COUNTRY_CODE="JP"
    HW_MODE="n"
    CHANNEL="14"
    run channel_validate
    [ "$status" -eq 1 ]
}

@test "non-JP + hw_mode=b + channel 14 still rejected" {
    COUNTRY_CODE="US"
    HW_MODE="b"
    CHANNEL="14"
    run channel_validate
    [ "$status" -eq 1 ]
    [[ "$output" == *"Channel 14 is only allowed in Japan"* ]]
}

@test "acs channel still passes regardless of country/hw_mode" {
    for pair in "JP b" "EU g" "US a"; do
        set -- ${pair}
        COUNTRY_CODE="$1"
        HW_MODE="$2"
        unset CHANNEL
        CHANNEL="acs"
        run channel_validate
        [ "$status" -eq 0 ]
        CHANNEL="ACS"
        run channel_validate
        [ "$status" -eq 0 ]
    done
}

# --- strict validation mode (unknown hw_mode is an error) ---

@test "strict: unknown hw_mode fails with error" {
    HW_MODE="gn"
    CHANNEL="1"
    run channel_validate_strict
    [ "$status" -eq 1 ]
    [[ "$output" == *"Error"*"Unknown hw_mode='gn'"* ]]
}

@test "strict: valid hw_modes pass" {
    for pair in "a 36" "b 1" "g 6"; do
        set -- ${pair}
        HW_MODE="$1"
        CHANNEL="$2"
        run channel_validate_strict
        [ "$status" -eq 0 ]
    done
}

@test "strict: default hw_mode (g) passes" {
    unset HW_MODE
    env_resolve_config_env
    CHANNEL="1"
    run channel_validate_strict
    [ "$status" -eq 0 ]
}

@test "strict: channel errors still fail" {
    HW_MODE="g"
    CHANNEL="14"
    run channel_validate_strict
    [ "$status" -eq 1 ]
}

# --- VHT_ENABLED requires HW_MODE=a ---

@test "VHT_ENABLED set with default HW_MODE fails" {
    unset HW_MODE
    env_resolve_config_env
    VHT_ENABLED="1"
    run channel_validate_vht
    [ "$status" -eq 1 ]
    [[ "$output" == *"[Error] VHT_ENABLED requires HW_MODE=a (5 GHz)."* ]]
}

@test "VHT_ENABLED set with HW_MODE=g fails" {
    HW_MODE="g"
    VHT_ENABLED="1"
    run channel_validate_vht
    [ "$status" -eq 1 ]
    [[ "$output" == *"Error"* ]]
}

@test "VHT_ENABLED set with HW_MODE=b fails" {
    HW_MODE="b"
    VHT_ENABLED="1"
    run channel_validate_vht
    [ "$status" -eq 1 ]
}

@test "VHT_ENABLED set with HW_MODE=a passes" {
    HW_MODE="a"
    VHT_ENABLED="1"
    run channel_validate_vht
    [ "$status" -eq 0 ]
}

@test "VHT_ENABLED unset with HW_MODE=g passes" {
    HW_MODE="g"
    unset VHT_ENABLED
    run channel_validate_vht
    [ "$status" -eq 0 ]
}

@test "VHT_ENABLED=0 with HW_MODE=g passes (#486)" {
    HW_MODE="g"
    VHT_ENABLED="0"
    run channel_validate_vht
    [ "$status" -eq 0 ]
}

@test "VHT_ENABLED invalid value fails with option name (#486)" {
    HW_MODE="a"
    VHT_ENABLED="yes"
    run channel_validate_vht
    [ "$status" -eq 1 ]
    [[ "$output" == *"Invalid VHT_ENABLED 'yes'. Must be 0 or 1."* ]]
}

# --- HE_ENABLED requires HW_MODE=a (mirrors VHT rules) ---

@test "HE_ENABLED set with default HW_MODE fails" {
    unset HW_MODE
    env_resolve_config_env
    HE_ENABLED="1"
    run channel_validate_he
    [ "$status" -eq 1 ]
    [[ "$output" == *"[Error] HE_ENABLED requires HW_MODE=a (5 GHz)."* ]]
}

@test "HE_ENABLED set with HW_MODE=g fails" {
    HW_MODE="g"
    HE_ENABLED="1"
    run channel_validate_he
    [ "$status" -eq 1 ]
    [[ "$output" == *"Error"* ]]
}

@test "HE_ENABLED set with HW_MODE=b fails" {
    HW_MODE="b"
    HE_ENABLED="1"
    run channel_validate_he
    [ "$status" -eq 1 ]
}

@test "HE_ENABLED set with HW_MODE=a passes" {
    HW_MODE="a"
    HE_ENABLED="1"
    run channel_validate_he
    [ "$status" -eq 0 ]
}

@test "HE_ENABLED set with uppercase HW_MODE=A passes" {
    HW_MODE="A"
    HE_ENABLED="1"
    run channel_validate_he
    [ "$status" -eq 0 ]
}

@test "HE_ENABLED unset with HW_MODE=g passes" {
    HW_MODE="g"
    unset HE_ENABLED
    run channel_validate_he
    [ "$status" -eq 0 ]
}

@test "HE_ENABLED=0 with HW_MODE=g passes (#486)" {
    HW_MODE="g"
    HE_ENABLED="0"
    run channel_validate_he
    [ "$status" -eq 0 ]
}

@test "HE_ENABLED invalid value fails with option name (#486)" {
    HW_MODE="a"
    HE_ENABLED="yes"
    run channel_validate_he
    [ "$status" -eq 1 ]
    [[ "$output" == *"Invalid HE_ENABLED 'yes'. Must be 0 or 1."* ]]
}
