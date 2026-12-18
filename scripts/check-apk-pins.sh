#!/usr/bin/env bash
# Check or update `apk add` version pins in the Dockerfile against the Alpine
# branch it builds on.
#
# Dependabot only updates the `FROM` line and never edits `apk add` pins, so a
# branch rebuild of a pinned package (for example openssl) silently breaks the
# next build with `breaks: world[...]`. This check rebuilds that invariant from
# the published branch indexes instead of running apk or Docker.
#
# Usage: check-apk-pins.sh [--fix] [DOCKERFILE]
#
# With --fix, stale pins are rewritten to the versions in the branch indexes
# and the script exits 0. Missing packages still fail without changing the
# Dockerfile.
#
# Exit codes:
#   0  every pin matches the branch index (or --fix updated all stale pins)
#   1  at least one pin is stale (pinned version != available version)
#   2  the check could not run: bad Dockerfile, download/extract failure, or a
#      pinned package is absent from both indexes
#
# Network failures fail closed with exit 2 and are not retried. A red run is
# therefore either real drift (1) or a real infrastructure problem (2), and the
# outcome never depends on how many retries happened to succeed.
#
# ALPINE_MIRROR may point at another mirror root (the tests use a file://
# fixture); the branch path is appended to it.
set -euo pipefail

ROOT="$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd)"
ALPINE_MIRROR="${ALPINE_MIRROR:-https://dl-cdn.alpinelinux.org/alpine}"
ARCH="${APK_ARCH:-x86_64}"

check_apk_pins_die() {
  echo "check-apk-pins: $*" >&2
  exit 2
}

FIX=0
DOCKERFILE=""
for arg in "$@"; do
  case "$arg" in
    --fix)
      FIX=1
      ;;
    -*)
      check_apk_pins_die "unknown option: $arg"
      ;;
    *)
      if [ -n "$DOCKERFILE" ]; then
        check_apk_pins_die "multiple Dockerfile arguments given"
      fi
      DOCKERFILE="$arg"
      ;;
  esac
done
DOCKERFILE="${DOCKERFILE:-$ROOT/Dockerfile}"

# Derive `vX.Y` from the first `FROM alpine:X.Y.Z` line.
check_apk_pins_branch() {
  local from branch
  from=$(awk 'toupper($1) == "FROM" { print $2; exit }' "$1")
  from="${from%%@*}"
  case "$from" in
    alpine:[0-9]*.[0-9]*) ;;
    *)
      echo "check-apk-pins: cannot parse 'alpine:X.Y.Z' from $1 (found '${from:-nothing}')" >&2
      return 1
      ;;
  esac
  branch="${from#alpine:}"
  branch="v$(printf '%s' "$branch" | cut -d. -f1,2)"
  printf '%s\n' "$branch"
}

# Join RUN continuations and print every `name=version` token in an apk add.
check_apk_pins_pins() {
  awk '
    {
      line = $0
      sub(/^[[:space:]]+/, "", line)
      if (line ~ /^#/) next
      if (pending != "") line = pending " " line
      if (line ~ /\\[[:space:]]*$/) {
        sub(/\\[[:space:]]*$/, "", line)
        pending = line
        next
      }
      pending = ""
      if (line !~ /(^|[[:space:]])apk[[:space:]]+add([[:space:]]|$)/) next
      n = split(line, tokens, /[[:space:]]+/)
      for (i = 1; i <= n; i++) {
        if (tokens[i] ~ /^[A-Za-z0-9][A-Za-z0-9._+-]*=[^=[:space:]]+$/) {
          print tokens[i]
        }
      }
    }
  ' "$1"
}

check_apk_pins_download() {
  local url="$1" out="$2"
  if ! curl -fsSL "$url" -o "$out"; then
    check_apk_pins_die "failed to download $url"
  fi
}

# Print the V: field for a P: stanza, or nothing when the package is absent.
check_apk_pins_available() {
  local pkg="$1" file="$2"
  awk -v pkg="$pkg" '
    /^P:/ { cur = substr($0, 3) }
    /^V:/ { if (cur == pkg) { print substr($0, 3); exit } }
  ' "$file"
}

# Rewrite standalone pin tokens using `old new` pairs from a replacement file.
# Comment lines are left untouched.
check_apk_pins_apply_fix() {
  local dockerfile="$1" replacements="$2"
  local tmp="$CHECK_APK_PINS_TMPDIR/Dockerfile.fixed"
  if ! awk '
    NR == FNR {
      old = $1
      new = $2
      if (old != "") {
        n++
        olds[n] = old
        news[n] = new
      }
      next
    }
    function replace_token(line, old, new,   out, pos, pre, post) {
      out = ""
      while ((pos = index(line, old)) > 0) {
        pre = substr(line, 1, pos - 1)
        post = substr(line, pos + length(old))
        if ((pos == 1 || pre ~ /[[:space:]]$/) && (post == "" || post ~ /^[[:space:]\\]/)) {
          out = out pre new
        } else {
          out = out pre old
        }
        line = post
      }
      return out line
    }
    {
      line = $0
      if (line !~ /^[[:space:]]*#/) {
        for (i = 1; i <= n; i++) {
          line = replace_token(line, olds[i], news[i])
        }
      }
      print line
    }
  ' "$replacements" "$dockerfile" > "$tmp"; then
    check_apk_pins_die "failed to rewrite $dockerfile"
  fi
  if ! cat "$tmp" > "$dockerfile"; then
    check_apk_pins_die "failed to write $dockerfile"
  fi
}

check_apk_pins_main() {
  local branch pins repo archive pin name pinned available
  local stale=0 missing=0 updated=0
  local replacements

  if ! branch=$(check_apk_pins_branch "$DOCKERFILE"); then
    exit 2
  fi

  pins=$(check_apk_pins_pins "$DOCKERFILE")
  if [ -z "$pins" ]; then
    check_apk_pins_die "no name=version pins found in an apk add block in $DOCKERFILE"
  fi

  CHECK_APK_PINS_TMPDIR=$(mktemp -d) || check_apk_pins_die "cannot create a temporary directory"
  trap 'rm -rf "${CHECK_APK_PINS_TMPDIR:-}"' EXIT
  replacements="$CHECK_APK_PINS_TMPDIR/replacements"
  : > "$replacements"

  for repo in main community; do
    archive="$CHECK_APK_PINS_TMPDIR/$repo.tar.gz"
    check_apk_pins_download \
      "$ALPINE_MIRROR/$branch/$repo/$ARCH/APKINDEX.tar.gz" "$archive"
    tar -xzf "$archive" -C "$CHECK_APK_PINS_TMPDIR" APKINDEX 2>/dev/null ||
      check_apk_pins_die "cannot extract APKINDEX from $branch/$repo"
    mv "$CHECK_APK_PINS_TMPDIR/APKINDEX" "$CHECK_APK_PINS_TMPDIR/APKINDEX.$repo"
  done

  echo "check-apk-pins: checking pins against $branch"
  while IFS= read -r pin; do
    name="${pin%%=*}"
    pinned="${pin#*=}"
    available=$(check_apk_pins_available "$name" "$CHECK_APK_PINS_TMPDIR/APKINDEX.main")
    if [ -z "$available" ]; then
      available=$(check_apk_pins_available "$name" "$CHECK_APK_PINS_TMPDIR/APKINDEX.community")
    fi
    if [ -z "$available" ]; then
      echo "MISSING $name: pinned $pinned but not in $branch main/community" >&2
      missing=$((missing + 1))
      continue
    fi
    if [ "$pinned" != "$available" ]; then
      if [ "$FIX" = "1" ]; then
        echo "UPDATE  $name: $pinned -> $available"
        printf '%s %s\n' "$pin" "$name=$available" >> "$replacements"
        updated=$((updated + 1))
      else
        echo "STALE   $name: pinned $pinned, available $available"
        stale=$((stale + 1))
      fi
    else
      echo "OK      $name: $pinned"
    fi
  done <<< "$pins"

  if [ "$missing" -ne 0 ]; then
    check_apk_pins_die "$missing pinned package(s) missing from $branch indexes"
  fi
  if [ "$stale" -ne 0 ]; then
    echo "check-apk-pins: $stale stale pin(s) for $branch; update $DOCKERFILE" >&2
    exit 1
  fi
  if [ "$updated" -ne 0 ]; then
    check_apk_pins_apply_fix "$DOCKERFILE" "$replacements"
    echo "check-apk-pins: updated $updated pin(s) for $branch in $DOCKERFILE"
  else
    echo "check-apk-pins: all pins match $branch"
  fi
}

check_apk_pins_main
