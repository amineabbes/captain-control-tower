#!/usr/bin/env bash
set -euo pipefail

root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)
tmp=$(mktemp -d "$root/.nominal/oracle.XXXXXX")
trap 'rm -rf -- "$tmp"' EXIT

printf 'Bonjour Captain\n' > "$tmp/expected"
bash "$root/src/greeting.sh" > "$tmp/stdout" 2> "$tmp/stderr"
cmp -s -- "$tmp/expected" "$tmp/stdout"
[[ ! -s "$tmp/stderr" ]]
printf 'oracle: PASS\n'