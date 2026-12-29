#!/bin/sh
set -eu
tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT
cat > "$tmp"
status=ok
logrotate -d "$tmp" >/dev/null 2>&1 || status=fail
printf 'config=%s\nstatus=%s\n' "$tmp" "$status" | LC_ALL=C sort