#!/usr/bin/env bash
set -euo pipefail

root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)
tmp=$(mktemp -d "$root/.nominal/oracle.XXXXXX")
trap 'rm -rf -- "$tmp"' EXIT

bash "$root/src/greeting.sh" > "$tmp/stdout" 2> "$tmp/stderr"
[[ -s "$tmp/stdout" ]]
[[ ! -s "$tmp/stderr" ]]
printf 'oracle: PASS (non-empty greeting only; no locale semantics asserted)\n'