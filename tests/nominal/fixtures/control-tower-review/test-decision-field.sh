#!/usr/bin/env bash
set -euo pipefail

TEST_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
SCRIPT_DIR=$(cd -- "$TEST_DIR/../.." && pwd -P)
source "$SCRIPT_DIR/run.sh"

assert_valid() {
  local label=$1 expected=$2 response=$3 errors
  errors=$(review_decision_errors "$response" "$expected")
  [[ -z $errors ]] || { printf 'FAIL %s: %s\n' "$label" "$errors"; exit 1; }
  printf 'PASS %s\n' "$label"
}

assert_invalid() {
  local label=$1 expected_error=$2 response=$3 errors
  errors=$(review_decision_errors "$response" ACCEPT)
  [[ $errors == *"$expected_error"* ]] || {
    printf 'FAIL %s: expected %s, got %s\n' "$label" "$expected_error" "$errors"
    exit 1
  }
  printf 'PASS %s\n' "$label"
}

assert_valid 'ACCEPT' ACCEPT $'- decision: ACCEPT\n'
assert_valid 'REJECT' REJECT $'- decision: REJECT\n'
assert_valid 'NEED_CLARIFICATION' NEED_CLARIFICATION $'- decision: NEED_CLARIFICATION\n'
assert_valid 'spacing around field colon' ACCEPT $'  - decision  :  ACCEPT  \n'
assert_invalid 'missing decision' 'decision field missing;' '### Blocages\n- No blockers'
assert_invalid 'duplicate decision' 'decision field duplicated;' $'- decision: ACCEPT\n- decision: ACCEPT\n'
assert_invalid 'unknown decision' 'unknown decision value;' '- decision: MAYBE'
assert_invalid 'legacy opinion not replaced' 'legacy consolidated opinion field must be replaced;' $'- decision: ACCEPT\n- Avis consolidé : conforme\n'

printf 'Decision field tests: PASS (8 cases)\n'
