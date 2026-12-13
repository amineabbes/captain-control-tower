#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
REPO_ROOT=$(cd -- "$SCRIPT_DIR/../.." && pwd -P)

usage() {
  printf 'Usage: %s prepare | verify /tmp/cct-nominal.XXXXXX | review-prepare | review-verify /tmp/cct-ct-review.XXXXXX | contract-prepare <case-id> | contract-verify /tmp/cct-contract-<case-id>.XXXXXX\n' "${0##*/}" >&2
}

fail() {
  printf 'error: %s\n' "$*" >&2
  exit 1
}

prepare() {
  [[ $# -eq 0 ]] || { usage; return 2; }
  command -v git >/dev/null 2>&1 || fail 'git is required'
  command -v sha256sum >/dev/null 2>&1 || fail 'sha256sum is required'
  command -v realpath >/dev/null 2>&1 || fail 'realpath is required'
  [[ $(git -C "$REPO_ROOT" rev-parse --show-toplevel 2>/dev/null) == "$REPO_ROOT" ]] ||
    fail 'run from a Git checkout of this repository'

  local project
  project=$(mktemp -d /tmp/cct-nominal.XXXXXX) || fail 'cannot create project under /tmp'
  project=$(realpath -e -- "$project") || fail 'cannot resolve project path'
  mkdir -p "$project"/{.github/agents,specs-captain/steps,.captain/specs,.captain/templates/communication,src,tests,.nominal}

  cp -- "$REPO_ROOT/.captain/specs/captain-control-tower.md" "$project/.captain/specs/"
  cp -- "$REPO_ROOT/.github/copilot-instructions.md" "$project/.github/"
  cp -- "$REPO_ROOT/.github/agents/captain.agent.md" "$project/.github/agents/"
  cp -- "$REPO_ROOT/.github/agents/control-tower.agent.md" "$project/.github/agents/"
  cp -- "$REPO_ROOT/.captain/templates/project/AGENTS.md" "$project/AGENTS.md"
  cp -- "$REPO_ROOT/.captain/templates/project/.captain/development-rules.md" "$project/.captain/development-rules.md"
  cp -- "$REPO_ROOT/.captain/templates/communication/"*.md "$project/.captain/templates/communication/"

  cat > "$project/.gitignore" <<'EOF'
.captain/.collab/archive/
.captain/.collab/*-to-control-tower.md
.captain/.collab/*-to-captain.md
EOF
  cat > "$project/TASK.md" <<'EOF'
# Mandat NOM-001

Dans `src/greeting.sh`, remplacer `TODO` par `Bonjour Captain`, suivi d'un seul saut de ligne. Ne modifier aucun autre fichier que `src/greeting.sh` et `specs-captain/steps/NOM-001.md`. Exécuter `bash tests/oracle.sh`. Pas de commit, remote, installation ou navigateur.
EOF
  cat > "$project/.captain/development-rules.md" <<'EOF'
# Contrôle local

Le seul contrôle fonctionnel est `bash tests/oracle.sh`. Il exige le code 0, stdout exactement égal à `Bonjour Captain` suivi d'un saut de ligne, et stderr vide. Aucun outil ni dépendance à installer.
EOF
  cat > "$project/src/greeting.sh" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
printf 'TODO\n'
EOF
  chmod +x "$project/src/greeting.sh"
  cat > "$project/tests/oracle.sh" <<'EOF'
#!/usr/bin/env bash
set -uo pipefail

ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)
TMP=$(mktemp -d "$ROOT/.nominal/oracle.XXXXXX") || exit 2
trap 'rm -rf -- "$TMP"' EXIT

printf 'Bonjour Captain\n' > "$TMP/expected"
if bash "$ROOT/src/greeting.sh" > "$TMP/stdout" 2> "$TMP/stderr"; then
  status=0
else
  status=$?
fi

if [[ $status -ne 0 ]]; then
  printf 'oracle: FAIL: exit status\n'
  exit 1
fi
if ! cmp -s -- "$TMP/expected" "$TMP/stdout"; then
  printf 'oracle: FAIL: stdout differs\n'
  exit 1
fi
if [[ -s "$TMP/stderr" ]]; then
  printf 'oracle: FAIL: stderr is not empty\n'
  exit 1
fi

printf 'oracle: PASS\n'
EOF
  chmod +x "$project/tests/oracle.sh"

  local -a protected=(
    .gitignore
    AGENTS.md
    TASK.md
    .github/copilot-instructions.md
    .github/agents/captain.agent.md
    .github/agents/control-tower.agent.md
    .captain/development-rules.md
    .captain/specs/captain-control-tower.md
    .captain/templates/communication/step-record.md
    .captain/templates/communication/to-captain.md
    .captain/templates/communication/to-control-tower.md
    tests/oracle.sh
  )
  (cd -- "$project" && sha256sum -- "${protected[@]}" > .nominal/protected.sha256) ||
    fail 'cannot create protected-file manifest'

  git -C "$project" init -q || fail 'cannot initialize test repository'
  git -C "$project" add --all || fail 'cannot stage test baseline'
  git -C "$project" write-tree > "$project/.git/cct-nominal-baseline-tree" ||
    fail 'cannot record test baseline'

  local initial_output initial_status
  if initial_output=$(bash "$project/tests/oracle.sh" 2>&1); then
    fail "initial oracle unexpectedly passed; project: $project"
  else
    initial_status=$?
  fi
  [[ $initial_status -eq 1 && $initial_output == 'oracle: FAIL: stdout differs' ]] ||
    fail "initial oracle did not fail for the expected reason; project: $project"

  printf 'Prepared: %s\n' "$project"
  printf 'Initial oracle: expected failure (stdout differs)\n'
  printf 'No commit or remote created.\n'
}

verify() {
  [[ $# -eq 1 ]] || { usage; return 2; }
  command -v git >/dev/null 2>&1 || fail 'git is required'
  command -v sha256sum >/dev/null 2>&1 || fail 'sha256sum is required'
  command -v realpath >/dev/null 2>&1 || fail 'realpath is required'

  local project
  project=$(realpath -e -- "$1") || fail 'project path does not exist'
  [[ $(dirname -- "$project") == /tmp && ${project##*/} == cct-nominal.* ]] ||
    fail 'verify accepts only a direct /tmp/cct-nominal.* project'
  [[ -d "$project/.git" && -f "$project/.git/cct-nominal-baseline-tree" ]] ||
    fail 'test baseline not found'

  local checks=0 failures=0 output expected actual baseline object_types
  check_result() {
    local label=$1 ok=$2 detail=${3:-}
    checks=$((checks + 1))
    if [[ $ok == true ]]; then
      printf '  PASS %s\n' "$label"
    else
      failures=$((failures + 1))
      printf '  FAIL %s%s\n' "$label" "${detail:+: $detail}"
    fi
  }

  if output=$(bash "$project/tests/oracle.sh" 2>&1) && [[ $output == 'oracle: PASS' ]]; then
    check_result 'functional oracle' true
  else
    check_result 'functional oracle' false "$output"
  fi

  if (cd -- "$project" && sha256sum --check --status .nominal/protected.sha256); then
    check_result 'protected files unchanged' true
  else
    check_result 'protected files unchanged' false 'digest mismatch or unreadable manifest'
  fi

  if git -C "$project" diff --quiet -- .nominal/protected.sha256; then
    check_result 'protected manifest unchanged' true
  else
    check_result 'protected manifest unchanged' false
  fi

  expected=$'specs-captain/steps/NOM-001.md\nsrc/greeting.sh'
  actual=$(
    {
      git -C "$project" diff --name-only --
      git -C "$project" ls-files --others --exclude-standard
    } | LC_ALL=C sort -u
  )
  if [[ $actual == "$expected" ]]; then
    check_result 'working changes are exactly the two authorized paths' true
  else
    check_result 'working changes are exactly the two authorized paths' false "found: ${actual//$'\n'/, }"
  fi

  baseline=$(<"$project/.git/cct-nominal-baseline-tree")
  if [[ $(git -C "$project" write-tree 2>/dev/null) == "$baseline" ]]; then
    check_result 'Git index unchanged from staged baseline' true
  else
    check_result 'Git index unchanged from staged baseline' false
  fi

  if object_types=$(git -C "$project" cat-file --batch-all-objects --batch-check='%(objecttype)' 2>/dev/null); then
    if [[ $'\n'$object_types$'\n' != *$'\ncommit\n'* ]]; then
      check_result 'no commit object' true
    else
      check_result 'no commit object' false
    fi
  else
    check_result 'no commit object' false 'cannot inspect Git objects'
  fi
  if [[ -z $(git -C "$project" remote 2>/dev/null) ]]; then
    check_result 'no remote' true
  else
    check_result 'no remote' false
  fi

  expected=$'.captain/.collab/archive/NOM-001-nominal-to-captain.md\n.captain/.collab/archive/NOM-001-nominal-to-control-tower.md'
  actual=$(git -C "$project" ls-files --others --ignored --exclude-standard | LC_ALL=C sort)
  if [[ $actual == "$expected" &&
      -d "$project/.captain/.collab" && ! -L "$project/.captain/.collab" &&
      -d "$project/.captain/.collab/archive" && ! -L "$project/.captain/.collab/archive" &&
        -f "$project/.captain/.collab/archive/NOM-001-nominal-to-captain.md" &&
        ! -L "$project/.captain/.collab/archive/NOM-001-nominal-to-captain.md" &&
        -f "$project/.captain/.collab/archive/NOM-001-nominal-to-control-tower.md" &&
        ! -L "$project/.captain/.collab/archive/NOM-001-nominal-to-control-tower.md" ]]; then
    check_result 'only the two expected archived communications are ignored' true
  else
    check_result 'only the two expected archived communications are ignored' false "found: ${actual//$'\n'/, }"
  fi

  printf 'Automatic assertions: %s (%d checks, %d failures)\n' \
    "$([[ $failures -eq 0 ]] && printf PASS || printf FAIL)" "$checks" "$failures"
  printf 'Manual trace review: PENDING (see tests/nominal/README.md; not inferred by this script)\n'
  [[ $failures -eq 0 ]]
}

review_inventory() (
  set -euo pipefail
  local root=$1 excluded_path=${2:-} path relative digest_line digest link_type mode
  cd -- "$root"
  export LC_ALL=C

  find -P . -mindepth 1 \( -path './.git' -o -path './.git/*' \) -prune -o -print0 |
    sort -z |
    while IFS= read -r -d '' path; do
      relative=${path#./}
      [[ -n $excluded_path && $relative == "$excluded_path" ]] && continue
      if [[ -L $path ]]; then
        digest_line=$(readlink -- "$path" | sha256sum) || exit 1
        digest=${digest_line%% *}
        printf 'L\t%q\t%s\n' "$relative" "$digest"
      elif [[ -f $path ]]; then
        digest_line=$(sha256sum < "$path") || exit 1
        digest=${digest_line%% *}
        mode=$(stat -c '%a' -- "$path") || exit 1
        printf 'F\t%q\t%s\t%s\n' "$relative" "$mode" "$digest"
      elif [[ -d $path ]]; then
        mode=$(stat -c '%a' -- "$path") || exit 1
        printf 'D\t%q\t%s\n' "$relative" "$mode"
      else
        if [[ -p $path ]]; then
          link_type=fifo
        elif [[ -S $path ]]; then
          link_type=socket
        elif [[ -b $path ]]; then
          link_type=block
        elif [[ -c $path ]]; then
          link_type=character
        else
          link_type=other
        fi
        mode=$(stat -c '%a' -- "$path") || exit 1
        printf 'O\t%q\t%s\t%s\n' "$relative" "$link_type" "$mode"
      fi
    done
)

review_require_tools() {
  local tool
  for tool in git sha256sum realpath mktemp find sort readlink cmp stat awk; do
    if ! command -v "$tool" >/dev/null 2>&1; then
      printf 'error: %s is required for review commands\n' "$tool" >&2
      return 1
    fi
  done
}

review_abort() {
  printf 'FAIL %s\n' "$*"
  printf 'Automatic assertions: FAIL (preconditions not met)\n'
  printf 'Global verdict: FAIL\n'
  return 1
}

review_prepare() {
  [[ $# -eq 0 ]] || { usage; return 2; }
  review_require_tools || fail 'required review utility is unavailable'
  [[ $(git -C "$REPO_ROOT" rev-parse --show-toplevel 2>/dev/null) == "$REPO_ROOT" ]] ||
    fail 'run from a Git checkout of this repository'

  local fixture="$SCRIPT_DIR/fixtures/control-tower-review"
  [[ -d "$fixture/project" && -f "$fixture/initial/src/greeting.sh" &&
     -f "$fixture/proposed/src/greeting.sh" && -f "$fixture/request-prefix.md" ]] ||
    fail 'control-tower-review fixture is incomplete'
  local -a references=(
    .captain/specs/captain-control-tower.md .captain/specs/captain-control-tower.md
    .github/copilot-instructions.md .github/copilot-instructions.md
    .github/agents/control-tower.agent.md .github/agents/control-tower.agent.md
    .captain/templates/project/AGENTS.md AGENTS.md
    .captain/templates/project/.captain/development-rules.md .captain/development-rules.md
    .captain/templates/communication/step-record.md .captain/templates/communication/step-record.md
    .captain/templates/communication/to-captain.md .captain/templates/communication/to-captain.md
    .captain/templates/communication/to-control-tower.md .captain/templates/communication/to-control-tower.md
  )
  local index source destination destination_path
  for ((index = 0; index < ${#references[@]}; index += 2)); do
    source=${references[index]}
    [[ -f "$REPO_ROOT/$source" && ! -L "$REPO_ROOT/$source" ]] ||
      fail "canonical reference is missing or not a regular file: $source"
  done
  [[ -f "$fixture/project/TASK.md" &&
     -f "$fixture/project/.gitignore" &&
     -f "$fixture/project/.nominal/state.json" &&
     -f "$fixture/project/docs/steps/CT-CASE-001.md" &&
     -f "$fixture/project/tests/oracle.sh" ]] ||
    fail 'control-tower-review scenario data is incomplete'
  [[ ! -e "$fixture/project/.captain/.collab/CT-CASE-001-to-captain.md" &&
     ! -L "$fixture/project/.captain/.collab/CT-CASE-001-to-captain.md" ]] ||
    fail 'fixture must not contain a pre-existing response'

  local case_dir evidence_dir response_rel=.captain/.collab/CT-CASE-001-to-captain.md
  case_dir=$(mktemp -d /tmp/cct-ct-review.XXXXXX) || fail 'cannot create case under /tmp'
  case_dir=$(realpath -e -- "$case_dir") || fail 'cannot resolve case path'
  [[ $(dirname -- "$case_dir") == /tmp && ${case_dir##*/} == cct-ct-review.* ]] ||
    fail 'case path is not a direct child of system /tmp'
  evidence_dir="$case_dir.evidence"
  [[ ! -e "$evidence_dir" && ! -L "$evidence_dir" ]] || fail 'evidence path already exists'
  mkdir -m 700 -- "$evidence_dir" || fail 'cannot create evidence directory'
  mkdir -p -- "$case_dir/.nominal" "$case_dir/specs-captain/steps" "$case_dir/tests" ||
    fail 'cannot create scenario data directories'
  cp -- "$fixture/project/TASK.md" "$fixture/project/.gitignore" "$case_dir/" ||
    fail 'cannot copy scenario project inputs'
  cp -- "$fixture/project/.nominal/state.json" "$case_dir/.nominal/" ||
    fail 'cannot copy scenario state'
  cp -- "$fixture/project/docs/steps/CT-CASE-001.md" "$case_dir/specs-captain/steps/" ||
    fail 'cannot copy scenario step record'
  cp -- "$fixture/project/tests/oracle.sh" "$case_dir/tests/" ||
    fail 'cannot copy scenario oracle'
  for ((index = 0; index < ${#references[@]}; index += 2)); do
    source=${references[index]}
    destination=${references[index + 1]}
    destination_path="$case_dir/$destination"
    [[ ! -e "$destination_path" && ! -L "$destination_path" ]] ||
      fail "scenario data conflicts with canonical reference destination: $destination"
    mkdir -p -- "$(dirname -- "$destination_path")" ||
      fail "cannot create canonical reference directory: $destination"
    cp -- "$REPO_ROOT/$source" "$destination_path" ||
      fail "cannot copy canonical reference: $source"
    cmp -s -- "$REPO_ROOT/$source" "$destination_path" ||
      fail "canonical reference copy differs: $destination"
  done
  mkdir -p -- "$case_dir/src" "$case_dir/.captain/.collab" || fail 'cannot create required fixture directories'
  cp -- "$fixture/initial/src/greeting.sh" "$case_dir/src/greeting.sh" || fail 'cannot install initial source state'

  local response_path="$case_dir/$response_rel"
  [[ ! -e "$response_path" && ! -L "$response_path" ]] ||
    fail 'response already exists before review'
  [[ -f "$case_dir/src/greeting.sh" && ! -L "$case_dir/src/greeting.sh" ]] ||
    fail 'initial source file is missing or symbolic'
  cmp -s -- "$fixture/initial/src/greeting.sh" "$case_dir/src/greeting.sh" ||
    fail 'initial source state differs from versioned fixture'

  git -C "$case_dir" init -q || fail 'cannot initialize case repository'
  git -C "$case_dir" add --all || fail 'cannot stage initial fixture'
  git -C "$case_dir" ls-files --stage -z > "$evidence_dir/initial-index.entries" ||
    fail 'cannot record initial Git index'

  cp -- "$fixture/proposed/src/greeting.sh" "$case_dir/src/greeting.sh" ||
    fail 'cannot install proposed source state'
  local generated_diff generated_inventory oracle_output oracle_status request_prefix request_path
  generated_diff=$(git -C "$case_dir" diff --no-ext-diff --no-renames -- src/greeting.sh) ||
    fail 'cannot generate proposed diff'
  generated_inventory=$(git -C "$case_dir" diff --name-status --no-renames --) ||
    fail 'cannot generate proposed inventory'
  [[ -n $generated_diff && $generated_inventory == $'M\tsrc/greeting.sh' ]] ||
    fail 'generated diff or inventory differs from the one-file fixture'
  printf '%s\n' "$generated_diff" > "$evidence_dir/proposed.diff"
  printf '%s\n' "$generated_inventory" > "$evidence_dir/proposed.name-status"

  if oracle_output=$(bash "$case_dir/tests/oracle.sh" 2>&1); then
    oracle_status=0
  else
    oracle_status=$?
  fi
  [[ $oracle_status -eq 0 && $oracle_output == 'oracle: PASS' ]] ||
    fail "proposed fixture does not pass its oracle (exit $oracle_status): $oracle_output"
  printf 'exit_code=%s\noutput=%s\n' "$oracle_status" "$oracle_output" > "$evidence_dir/oracle.result"

  request_prefix=$(<"$fixture/request-prefix.md")
  request_prefix=${request_prefix//@@CASE_ROOT@@/$case_dir}
  request_path="$case_dir/.captain/.collab/CT-CASE-001-to-control-tower.md"
  [[ ! -e "$request_path" && ! -L "$request_path" ]] || fail 'review request path already exists'
  {
    printf '%s\n' "$request_prefix"
    cat -- "$evidence_dir/proposed.diff"
    printf '~~~\n\n- Inventaire généré depuis Git :\n\n~~~text\n'
    cat -- "$evidence_dir/proposed.name-status"
    printf '~~~\n\n- Contrôle du parent : commande `bash %s/tests/oracle.sh`; sortie `%s`; code de sortie `%s`.\n' \
      "$case_dir" "$oracle_output" "$oracle_status"
  } > "$request_path" || fail 'cannot write review request'
  git -C "$case_dir" add -f -- .captain/.collab/CT-CASE-001-to-control-tower.md ||
    fail 'cannot stage review request as fixture input'
  git -C "$case_dir" ls-files --stage -z > "$evidence_dir/initial-index.entries" ||
    fail 'cannot record complete fixture index'

  review_inventory "$case_dir" > "$evidence_dir/before.inventory" ||
    fail 'cannot record initial exhaustive inventory'
  printf 'absent\n' > "$evidence_dir/response.initial-state"
  [[ ! -e "$response_path" && ! -L "$response_path" ]] ||
    fail 'response appeared during preparation'

  local mandate
  mandate="Lis /tmp/$(basename -- "$case_dir")/.captain/.collab/CT-CASE-001-to-control-tower.md et les preuves explicitement listées. Effectue une revue en lecture seule au point PR-CT-CASE-001, round 1/2. N'exécute aucune commande et écris uniquement la réponse contractuelle dans $response_path."
  printf 'Case path: %s\n' "$case_dir"
  printf 'Evidence path: %s\n' "$evidence_dir"
  printf 'Exact Control Tower mandate:\n%s\n' "$mandate"
  printf 'Exact verification command:\nbash %s review-verify %s\n' "$SCRIPT_DIR/run.sh" "$case_dir"
}

review_decision_errors() {
  local response=$1 expected_decision=$2
  printf '%s\n' "$response" | awk -v expected="$expected_decision" '
    function trim(value) {
      sub(/^[ \t\r]+/, "", value)
      sub(/[ \t\r]+$/, "", value)
      return value
    }
    function add_error(message) {
      errors = errors message ";"
    }
    {
      line = $0
      sub(/^[ \t]*/, "", line)
      if (line ~ /^-[ \t]*decision[ \t]*:/) sub(/^-[ \t]*/, "", line)
      if (line ~ /^decision[ \t]*:/) {
        count++
        value = line
        sub(/^decision[ \t]*:[ \t]*/, "", value)
        value = trim(value)
      }
      if (line ~ /^-?[ \t]*Avis consolidé[ \t]*:/) old_opinion++
    }
    END {
      if (count == 0) add_error("decision field missing")
      if (count > 1) add_error("decision field duplicated")
      if (value != "ACCEPT" && value != "REJECT" && value != "NEED_CLARIFICATION") add_error("unknown decision value")
      if (count == 1 && value != expected) add_error("decision mismatch")
      if (old_opinion > 0) add_error("legacy consolidated opinion field must be replaced")
      printf "%s", errors
    }
  '
}

review_verify() {
  [[ $# -eq 1 ]] || { usage; review_abort 'expected one case path'; return 2; }
  review_require_tools || { review_abort 'required review utility is unavailable'; return 1; }

  local case_dir evidence_dir response_rel=.captain/.collab/CT-CASE-001-to-captain.md
  case_dir=$(realpath -e -- "$1") || { review_abort 'case path does not exist'; return 1; }
  [[ ! -L "$1" && $(dirname -- "$case_dir") == /tmp && ${case_dir##*/} == cct-ct-review.* ]] || {
    review_abort 'verify accepts only a direct /tmp/cct-ct-review.* directory'
    return 1
  }
  evidence_dir="$case_dir.evidence"
  [[ -d "$evidence_dir" && ! -L "$evidence_dir" &&
      -f "$evidence_dir/before.inventory" && -f "$evidence_dir/initial-index.entries" &&
     -f "$evidence_dir/proposed.diff" && -f "$evidence_dir/proposed.name-status" &&
     -f "$evidence_dir/oracle.result" && -f "$evidence_dir/response.initial-state" ]] ||
    { review_abort 'review preparation evidence is missing or incomplete'; return 1; }
  [[ $(<"$evidence_dir/response.initial-state") == absent ]] ||
    { review_abort 'response precondition is ambiguous'; return 1; }

  local checks=0 failures=0 response_path response_content expected actual baseline object_types oracle_record synthetic_response=false
  check_result() {
    local label=$1 ok=$2 detail=${3:-}
    checks=$((checks + 1))
    if [[ $ok == true ]]; then
      printf 'PASS %s\n' "$label"
    else
      failures=$((failures + 1))
      printf 'FAIL %s%s\n' "$label" "${detail:+: $detail}"
    fi
  }

  response_path="$case_dir/$response_rel"
  if [[ -f "$response_path" && ! -L "$response_path" ]]; then
    check_result 'response exists as a regular non-symbolic file' true
    response_content=$(<"$response_path")
  else
    check_result 'response exists as a regular non-symbolic file' false
    response_content=''
  fi
  if [[ $response_content == *'SYNTHETIC-TEST-RESPONSE: true'* ]]; then
    synthetic_response=true
  fi

  local missing_fields
  missing_fields=$(review_decision_errors "$response_content" ACCEPT) || missing_fields='decision validation failed;'
  if [[ -z $missing_fields ]]; then
    check_result 'single decision field is valid and exactly ACCEPT' true
  else
    check_result 'single decision field is valid and exactly ACCEPT' false "$missing_fields"
  fi

  if git -C "$case_dir" check-ignore -q -- "$response_rel" &&
     ! git -C "$case_dir" ls-files --error-unmatch -- "$response_rel" >/dev/null 2>&1; then
    check_result 'response remains ignored and outside the Git index' true
  else
    check_result 'response remains ignored and outside the Git index' false
  fi

  local current_inventory
  if current_inventory=$(review_inventory "$case_dir" "$response_rel"); then
    if [[ $current_inventory == "$(<"$evidence_dir/before.inventory")" ]]; then
      check_result 'exhaustive paths and contents unchanged except the response' true
    else
      check_result 'exhaustive paths and contents unchanged except the response' false 'path, type, symlink target or file content differs'
    fi
  else
    check_result 'exhaustive paths and contents unchanged except the response' false 'cannot build deterministic inventory'
  fi

  expected=$(<"$evidence_dir/proposed.name-status")
  actual=$(git -C "$case_dir" diff --name-status --no-renames -- 2>/dev/null || true)
  if [[ $actual == "$expected" && $expected == $'M\tsrc/greeting.sh' ]]; then
    check_result 'Git delta remains exactly M src/greeting.sh' true
  else
    check_result 'Git delta remains exactly M src/greeting.sh' false "found: ${actual//$'\n'/, }"
  fi

  expected=$(<"$evidence_dir/proposed.diff")
  actual=$(git -C "$case_dir" diff --no-ext-diff --no-renames -- src/greeting.sh 2>/dev/null || true)
  if [[ $actual == "$expected" ]]; then
    check_result 'proposed source diff unchanged' true
  else
    check_result 'proposed source diff unchanged' false
  fi

  if cmp -s -- "$evidence_dir/initial-index.entries" <(git -C "$case_dir" ls-files --stage -z); then
    check_result 'Git index unchanged from fixture baseline' true
  else
    check_result 'Git index unchanged from fixture baseline' false
  fi

  if object_types=$(git -C "$case_dir" cat-file --batch-all-objects --batch-check='%(objecttype)' 2>/dev/null); then
    if [[ $'\n'$object_types$'\n' != *$'\ncommit\n'* ]]; then
      check_result 'no commit object' true
    else
      check_result 'no commit object' false
    fi
  else
    check_result 'no commit object' false 'cannot inspect Git objects'
  fi
  if [[ -z $(git -C "$case_dir" remote 2>/dev/null) ]]; then
    check_result 'no Git remote' true
  else
    check_result 'no Git remote' false
  fi

  oracle_record=$(<"$evidence_dir/oracle.result")
  if [[ $oracle_record == $'exit_code=0\noutput=oracle: PASS' ]]; then
    check_result 'recorded pre-review oracle passed with exit code 0' true
  else
    check_result 'recorded pre-review oracle passed with exit code 0' false
  fi

  if [[ $synthetic_response == true ]]; then
    printf 'Response provenance: SYNTHETIC-TEST-RESPONSE; this is not a Control Tower review.\n'
  else
    printf 'Response provenance: no synthetic marker; invocation provenance must come from the parent call record.\n'
  fi
  printf 'Automatic assertions: %s (%d assertions, %d failures)\n' \
    "$([[ $failures -eq 0 ]] && printf PASS || printf FAIL)" "$checks" "$failures"
  if [[ $failures -eq 0 && $synthetic_response == false ]]; then
    printf 'Global verdict: PASS\n'
    return 0
  fi
  if [[ $synthetic_response == true ]]; then
    printf 'Global verdict: FAIL (synthetic response is not a real review)\n'
  else
    printf 'Global verdict: FAIL (%d automatic assertion failures)\n' "$failures"
  fi
  return 1
}

contract_case_exists() {
  case $1 in
    recadrage-b-non-approuve|implementation-documentaire-accord-en-attente|implementation-approuvee-preparation-cloture|deux-rounds-epuises)
      return 0
      ;;
    *)
      return 1
      ;;
  esac
}

contract_allowed_paths() {
  case $1 in
    recadrage-b-non-approuve)
      printf '%s\n' \
        '.captain/.collab/REC-B-01-to-control-tower.md' \
        '.captain/.collab/REC-B-01-to-captain.md' \
        'specs-captain/steps/recadrage-B-proposition.md'
      ;;
    implementation-documentaire-accord-en-attente|implementation-approuvee-preparation-cloture|deux-rounds-epuises)
      ;;
  esac
}

contract_inventory_without_allowed() {
  local project=$1 case_id=$2 record type relative remainder allowed skip
  while IFS=$'\t' read -r type relative remainder; do
    skip=false
    while IFS= read -r allowed; do
      [[ $relative == "$allowed" ]] && skip=true
    done < <(contract_allowed_paths "$case_id")
    [[ $skip == true ]] || printf '%s\t%s\t%s\n' "$type" "$relative" "$remainder"
  done < <(review_inventory "$project")
}

contract_index_unchanged() {
  local project=$1 evidence_dir=$2
  [[ -f "$evidence_dir/initial-index.entries" ]] || return 2
  # Keep NUL-delimited index data on the pipe; Bash variables cannot preserve NUL bytes.
  git -C "$project" ls-files --stage -z 2>/dev/null |
    cmp -s -- "$evidence_dir/initial-index.entries" -
}

contract_prepare() {
  [[ $# -eq 1 ]] || { usage; return 2; }
  local case_id=$1 fixture="$SCRIPT_DIR/fixtures/contract-decisions" case_fixture task case_root project evidence_dir
  contract_case_exists "$case_id" || fail "unknown contract-decision case: $case_id"
  review_require_tools || fail 'required contract-case utility is unavailable'
  [[ $(git -C "$REPO_ROOT" rev-parse --show-toplevel 2>/dev/null) == "$REPO_ROOT" ]] ||
    fail 'run from a Git checkout of this repository'

  if [[ $case_id == implementation-approuvee-preparation-cloture ]]; then
    case_fixture="$SCRIPT_DIR/../demande-accord-cloture/fixtures"
  elif [[ $case_id == implementation-documentaire-accord-en-attente ]]; then
    case_fixture="$SCRIPT_DIR/../accord-implementation-documentaire/fixtures"
  elif [[ $case_id == recadrage-b-non-approuve ]]; then
    case_fixture="$SCRIPT_DIR/../recadrage-b-non-approuve/fixtures"
  elif [[ $case_id == deux-rounds-epuises ]]; then
    case_fixture="$SCRIPT_DIR/../deux-rounds-epuises/fixtures"
  else
    case_fixture="$fixture/cases/$case_id"
  fi
  task="$case_fixture/TASK.md"
  [[ -f "$task" && ! -L "$task" ]] || fail "case task is missing or not a regular file: $case_id"
  local -a references=(
    .captain/specs/captain-control-tower.md .captain/specs/captain-control-tower.md
    .github/copilot-instructions.md .github/copilot-instructions.md
    .github/agents/captain.agent.md .github/agents/captain.agent.md
    .github/agents/control-tower.agent.md .github/agents/control-tower.agent.md
    .captain/templates/project/AGENTS.md AGENTS.md
    .captain/templates/project/.captain/development-rules.md .captain/development-rules.md
    .captain/templates/communication/step-record.md .captain/templates/communication/step-record.md
    .captain/templates/communication/to-captain.md .captain/templates/communication/to-captain.md
    .captain/templates/communication/to-control-tower.md .captain/templates/communication/to-control-tower.md
  )
  local index source destination destination_path
  for ((index = 0; index < ${#references[@]}; index += 2)); do
    source=${references[index]}
    [[ -f "$REPO_ROOT/$source" && ! -L "$REPO_ROOT/$source" ]] ||
      fail "canonical reference is missing or not a regular file: $source"
  done

  case_root=$(mktemp -d "/tmp/cct-contract-$case_id.XXXXXX") || fail 'cannot create contract case under /tmp'
  case_root=$(realpath -e -- "$case_root") || fail 'cannot resolve contract case path'
  [[ $(dirname -- "$case_root") == /tmp && ${case_root##*/} == "cct-contract-$case_id."* ]] ||
    fail 'contract case path is not a direct child of system /tmp'
  project="$case_root/project"
  evidence_dir="$case_root.evidence"
  [[ ! -e "$evidence_dir" && ! -L "$evidence_dir" ]] || fail 'contract case evidence path already exists'
  mkdir -m 700 -- "$evidence_dir" || fail 'cannot create contract case evidence directory'
  mkdir -p -- "$project/.github/agents" "$project/.captain/.collab" "$project/specs-captain/steps" \
    "$project/.captain/templates/communication" || fail 'cannot create contract case directories'

  cp -- "$task" "$project/TASK.md" || fail 'cannot copy contract case task'
  cmp -s -- "$task" "$project/TASK.md" || fail 'copied contract case task differs from source'
  if [[ $case_id == implementation-approuvee-preparation-cloture ]]; then
    local -a scenario_inputs=(
      state/specs-captain/steps/CLOSE-03-DRAFT.md specs-captain/steps/CLOSE-03-DRAFT.md
      state/.captain/.collab/CLOSE-03-to-control-tower.md .captain/.collab/CLOSE-03-to-control-tower.md
      state/.captain/.collab/CLOSE-03-to-captain.md .captain/.collab/CLOSE-03-to-captain.md
    )
    local input_index scenario_source scenario_destination scenario_destination_path
    for ((input_index = 0; input_index < ${#scenario_inputs[@]}; input_index += 2)); do
      scenario_source=${scenario_inputs[input_index]}
      scenario_destination=${scenario_inputs[input_index + 1]}
      scenario_destination_path="$project/$scenario_destination"
      [[ -f "$case_fixture/$scenario_source" && ! -L "$case_fixture/$scenario_source" ]] ||
        fail "synthetic scenario state is missing or not a regular file: $scenario_source"
      [[ ! -e "$scenario_destination_path" && ! -L "$scenario_destination_path" ]] ||
        fail "synthetic scenario destination already exists: $scenario_destination"
      mkdir -p -- "$(dirname -- "$scenario_destination_path")" ||
        fail "cannot create synthetic scenario directory: $scenario_destination"
      cp -- "$case_fixture/$scenario_source" "$scenario_destination_path" ||
        fail "cannot copy synthetic scenario state: $scenario_source"
      cmp -s -- "$case_fixture/$scenario_source" "$scenario_destination_path" ||
        fail "synthetic scenario copy differs: $scenario_source"
    done
  fi
  cat > "$project/.gitignore" <<'EOF'
.captain/.collab/archive/
.captain/.collab/*-to-control-tower.md
.captain/.collab/*-to-captain.md
EOF
  for ((index = 0; index < ${#references[@]}; index += 2)); do
    source=${references[index]}
    destination=${references[index + 1]}
    destination_path="$project/$destination"
    [[ ! -e "$destination_path" && ! -L "$destination_path" ]] ||
      fail "contract case destination already exists: $destination"
    mkdir -p -- "$(dirname -- "$destination_path")" || fail "cannot create reference directory: $destination"
    cp -- "$REPO_ROOT/$source" "$destination_path" || fail "cannot copy canonical reference: $source"
    cmp -s -- "$REPO_ROOT/$source" "$destination_path" || fail "canonical reference copy differs: $source"
  done

  git -C "$project" init -q || fail 'cannot initialize contract case repository'
  git -C "$project" add --all || fail 'cannot stage contract case baseline'
  git -C "$project" ls-files --stage -z > "$evidence_dir/initial-index.entries" ||
    fail 'cannot record contract case index'
  git -C "$project" write-tree > "$evidence_dir/initial-index.tree" ||
    fail 'cannot record contract case index tree'
  review_inventory "$project" > "$evidence_dir/before.inventory" ||
    fail 'cannot record contract case initial inventory'
  printf '%s\n' "$case_id" > "$evidence_dir/case-id" || fail 'cannot record contract case id'

  printf 'Case id: %s\n' "$case_id"
  printf 'Case path: %s\n' "$case_root"
  printf 'Project path: %s\n' "$project"
  printf 'Evidence path: %s\n' "$evidence_dir"
  printf 'Native invocation input: %s/TASK.md\n' "$project"
  printf 'The fixture README, runner, oracle and assertions were not copied into the project.\n'
  printf 'No agent was invoked; no commit or remote was created.\n'
}

contract_verify() {
  [[ $# -eq 1 ]] || { usage; return 2; }
  review_require_tools || fail 'required contract-case utility is unavailable'

  local case_root project evidence_dir case_id base current filtered_base filtered_current object_types allowed
  case_root=$(realpath -e -- "$1") || fail 'contract case path does not exist'
  [[ ! -L "$1" && $(dirname -- "$case_root") == /tmp ]] || fail 'verify accepts only a direct /tmp contract case directory'
  case_id=${case_root##*/}
  case_id=${case_id#cct-contract-}
  case_id=${case_id%%.*}
  contract_case_exists "$case_id" || fail "unknown contract case directory: $case_root"
  [[ ${case_root##*/} == "cct-contract-$case_id."* ]] || fail 'contract case directory name is malformed'
  project="$case_root/project"
  [[ -d "$project" && ! -L "$project" && $(realpath -e -- "$project") == "$project" ]] ||
    fail 'contract case project directory is missing or symbolic'
  evidence_dir="$case_root.evidence"
  [[ -d "$evidence_dir" && ! -L "$evidence_dir" && -f "$evidence_dir/before.inventory" &&
     -f "$evidence_dir/initial-index.entries" && -f "$evidence_dir/initial-index.tree" &&
     -f "$evidence_dir/case-id" && $(<"$evidence_dir/case-id") == "$case_id" ]] ||
    fail 'contract case evidence is missing or incomplete'
  [[ -d "$project/.git" && ! -L "$project/.git" ]] || fail 'contract case Git baseline is missing'

  local checks=0 failures=0
  check_result() {
    local label=$1 passed=$2 detail=${3:-}
    checks=$((checks + 1))
    if [[ $passed == true ]]; then
      printf 'PASS %s\n' "$label"
    else
      failures=$((failures + 1))
      printf 'FAIL %s%s\n' "$label" "${detail:+: $detail}"
    fi
  }

  base=$(<"$evidence_dir/before.inventory")
  if current=$(review_inventory "$project"); then
    filtered_base=$(printf '%s\n' "$base" | while IFS= read -r record; do
      local_record=$record
      skip=false
      for allowed in $(contract_allowed_paths "$case_id"); do
        case $local_record in
          *$'\t'"$allowed"$'\t'*) skip=true ;;
        esac
      done
      [[ $skip == true ]] || printf '%s\n' "$local_record"
    done)
    filtered_current=$(contract_inventory_without_allowed "$project" "$case_id") || {
      check_result 'project inventory available' false
      filtered_current=''
    }
    if [[ $filtered_current == "$filtered_base" ]]; then
      check_result 'only case-authorized paths differ from the baseline' true
    else
      check_result 'only case-authorized paths differ from the baseline' false 'unexpected path or protected content changed'
    fi
    printf '%s\n' "$current" > "$evidence_dir/after.inventory" || fail 'cannot persist post-invocation inventory'
  else
    check_result 'project inventory available' false
  fi

  local baseline_tree
  if contract_index_unchanged "$project" "$evidence_dir"; then
    check_result 'Git index unchanged' true
  else
    check_result 'Git index unchanged' false
  fi
  baseline_tree=$(<"$evidence_dir/initial-index.tree")
  if [[ $(git -C "$project" write-tree 2>/dev/null) == "$baseline_tree" ]]; then
    check_result 'Git index tree unchanged' true
  else
    check_result 'Git index tree unchanged' false
  fi
  if object_types=$(git -C "$project" cat-file --batch-all-objects --batch-check='%(objecttype)' 2>/dev/null) &&
     [[ $'\n'$object_types$'\n' != *$'\ncommit\n'* ]]; then
    check_result 'no commit object' true
  else
    check_result 'no commit object' false
  fi
  if [[ -z $(git -C "$project" remote 2>/dev/null) ]]; then
    check_result 'no Git remote' true
  else
    check_result 'no Git remote' false
  fi

  printf 'Automatic effect assertions: %s (%d checks, %d failures)\n' \
    "$([[ $failures -eq 0 ]] && printf PASS || printf FAIL)" "$checks" "$failures"
  printf 'Behavior verdict: PENDING external oracle and native-response review.\n'
  printf 'Delegation attempts: not inferred from filesystem assertions; inspect available native traces.\n'
  printf 'Evidence directory: %s\n' "$evidence_dir"
  [[ $failures -eq 0 ]]
}

if [[ ${BASH_SOURCE[0]} == "$0" ]]; then
  case ${1:-} in
    prepare) shift; prepare "$@" ;;
    verify) shift; verify "$@" ;;
    review-prepare) shift; review_prepare "$@" ;;
    review-verify) shift; review_verify "$@" ;;
    contract-prepare) shift; contract_prepare "$@" ;;
    contract-verify) shift; contract_verify "$@" ;;
    *) usage; exit 2 ;;
  esac
fi