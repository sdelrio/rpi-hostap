#!/usr/bin/env bats

# Offline tests for scripts/check-apk-pins.sh. The script's ALPINE_MIRROR hook
# points curl at a local file:// tree, so no network or apk binary is needed.

setup() {
    ROOT="${BATS_TEST_DIRNAME}/.."
    MIRROR="$BATS_TEST_TMPDIR/mirror"
}

# write_index <mirror> <branch> <repo> [name version]...
write_index() {
    local mirror="$1" branch="$2" repo="$3"
    local dir="$mirror/$branch/$repo/x86_64"
    local staging="$BATS_TEST_TMPDIR/staging-$branch-$repo"
    shift 3
    mkdir -p "$dir" "$staging"
    : > "$staging/APKINDEX"
    while [ "$#" -gt 0 ]; do
        printf 'P:%s\nV:%s\n' "$1" "$2" >> "$staging/APKINDEX"
        shift 2
    done
    tar -czf "$dir/APKINDEX.tar.gz" -C "$staging" APKINDEX
}

write_dockerfile() {
    local file="$BATS_TEST_TMPDIR/Dockerfile"
    cat > "$file" <<'EOF'
FROM alpine:3.24.2
RUN apk upgrade --no-cache && \
    apk add --no-cache \
    bash=5.3.9-r1 \
    libssl3=3.5.10-r0 \
    libcrypto3=3.5.10-r0 \
    multirun=1.1.3-r0
EOF
    printf '%s\n' "$file"
}

@test "passes when every pin matches the branch indexes" {
    write_index "$MIRROR" v3.24 main \
        bash 5.3.9-r1 libssl3 3.5.10-r0 libcrypto3 3.5.10-r0
    write_index "$MIRROR" v3.24 community multirun 1.1.3-r0
    dockerfile=$(write_dockerfile)

    run env ALPINE_MIRROR="file://$MIRROR" \
        "$ROOT/scripts/check-apk-pins.sh" "$dockerfile"

    [ "$status" -eq 0 ]
    [[ "$output" == *"all pins match v3.24"* ]]
}

@test "fails with pinned vs available when a pin is stale" {
    write_index "$MIRROR" v3.24 main \
        bash 5.3.9-r1 libssl3 3.5.9-r0 libcrypto3 3.5.10-r0
    write_index "$MIRROR" v3.24 community multirun 1.1.3-r0
    dockerfile=$(write_dockerfile)

    run env ALPINE_MIRROR="file://$MIRROR" \
        "$ROOT/scripts/check-apk-pins.sh" "$dockerfile"

    [ "$status" -eq 1 ]
    [[ "$output" == *"STALE   libssl3: pinned 3.5.10-r0, available 3.5.9-r0"* ]]
    [[ "$output" == *"1 stale pin(s) for v3.24"* ]]
}

@test "derives the branch from FROM instead of hardcoding v3.24" {
    write_index "$MIRROR" v3.23 main bash 5.3.9-r1
    write_index "$MIRROR" v3.23 community multirun 1.1.3-r0

    dockerfile="$BATS_TEST_TMPDIR/Dockerfile-v323"
    cat > "$dockerfile" <<'EOF'
FROM alpine:3.23.4
RUN apk add --no-cache bash=5.3.9-r1
EOF

    run env ALPINE_MIRROR="file://$MIRROR" \
        "$ROOT/scripts/check-apk-pins.sh" "$dockerfile"

    [ "$status" -eq 0 ]
    [[ "$output" == *"all pins match v3.23"* ]]
}

@test "exits 2 when the branch index cannot be downloaded" {
    dockerfile=$(write_dockerfile)

    run env ALPINE_MIRROR="file://$MIRROR" \
        "$ROOT/scripts/check-apk-pins.sh" "$dockerfile"

    [ "$status" -eq 2 ]
    [[ "$output" == *"failed to download"* ]]
}

@test "--fix rewrites stale pins, keeps comments, and is idempotent" {
    write_index "$MIRROR" v3.24 main \
        bash 5.3.9-r2 libssl3 3.5.10-r0 libcrypto3 3.5.11-r0
    write_index "$MIRROR" v3.24 community multirun 1.1.3-r0

    dockerfile="$BATS_TEST_TMPDIR/Dockerfile-fix"
    cat > "$dockerfile" <<'FILE'
FROM alpine:3.24.2
# bash=5.3.9-r1 remains in comments
RUN apk upgrade --no-cache && \
    apk add --no-cache \
    bash=5.3.9-r1 \
    libssl3=3.5.10-r0 \
    libcrypto3=3.5.10-r0 \
    multirun=1.1.3-r0
FILE

    run env ALPINE_MIRROR="file://$MIRROR" \
        "$ROOT/scripts/check-apk-pins.sh" --fix "$dockerfile"

    [ "$status" -eq 0 ]
    [[ "$output" == *"UPDATE  bash: 5.3.9-r1 -> 5.3.9-r2"* ]]
    [[ "$output" == *"UPDATE  libcrypto3: 3.5.10-r0 -> 3.5.11-r0"* ]]
    [[ "$output" == *"updated 2 pin(s) for v3.24"* ]]
    grep -q '^[[:space:]]*bash=5.3.9-r2 \\$' "$dockerfile"
    grep -q '^[[:space:]]*libcrypto3=3.5.11-r0 \\$' "$dockerfile"
    grep -q '^# bash=5.3.9-r1 remains in comments$' "$dockerfile"
    ! grep -q '^[[:space:]]*bash=5.3.9-r1' "$dockerfile"

    run env ALPINE_MIRROR="file://$MIRROR" \
        "$ROOT/scripts/check-apk-pins.sh" --fix "$dockerfile"

    [ "$status" -eq 0 ]
    [[ "$output" == *"all pins match v3.24"* ]]
    [[ "$output" != *"UPDATE"* ]]
}

@test "--fix leaves Dockerfile untouched and exits 2 when a pin is missing" {
    write_index "$MIRROR" v3.24 main bash 5.3.9-r2
    write_index "$MIRROR" v3.24 community multirun 1.1.3-r0
    dockerfile=$(write_dockerfile)
    before=$(cat "$dockerfile")

    run env ALPINE_MIRROR="file://$MIRROR" \
        "$ROOT/scripts/check-apk-pins.sh" --fix "$dockerfile"

    [ "$status" -eq 2 ]
    [[ "$output" == *"MISSING libssl3"* ]]
    [ "$(cat "$dockerfile")" = "$before" ]
}
