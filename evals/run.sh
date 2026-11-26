#!/usr/bin/env bash
# Check which skill Claude Code picks for each prompt in cases.tsv.
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
CASES="$DIR/cases.tsv"
MODEL=sonnet
BUDGET=0.50
ONLY=""
MODE=run
GRADE_DIR=""

usage() {
  cat <<'EOF'
Usage: evals/run.sh [--model M] [--budget USD] [--only TEXT] [--dry-run]
       evals/run.sh --grade RESULTS_DIR [--only TEXT]

Runs each case in cases.tsv with `claude -p` in a temp copy of evals/fixture
(read-only tools only) and checks which pien-* skill it invoked.

  --model M        model for every case (default: sonnet)
  --budget USD     spend cap per case (default: 0.50)
  --only TEXT      run only cases whose id contains TEXT
  --dry-run        print the commands, run nothing
  --grade DIR      grade saved results without running anything
  -h, --help       show this help
EOF
}

while [ $# -gt 0 ]; do
  case "$1" in
    --model) MODEL=${2:?--model needs a value}; shift 2 ;;
    --budget) BUDGET=${2:?--budget needs a value}; shift 2 ;;
    --only) ONLY=${2:?--only needs a value}; shift 2 ;;
    --dry-run) MODE=dry; shift ;;
    --grade) MODE=grade; GRADE_DIR=${2:?--grade needs a folder}; shift 2 ;;
    -h|--help) usage; exit 0 ;;
    *) usage >&2; exit 2 ;;
  esac
done

# Print "id<TAB>expect<TAB>prompt" for each selected case.
cases() {
  tail -n +2 "$CASES" | while IFS="$(printf '\t')" read -r id expect prompt; do
    [ -n "$id" ] || continue
    case "$id" in *"$ONLY"*) printf '%s\t%s\t%s\n' "$id" "$expect" "$prompt" ;; esac
  done
}

# Skills invoked in one stream-json transcript, comma-separated, plugin prefix stripped.
invoked_skills() {
  jq -R -r 'fromjson? // empty
    | select(.type == "assistant")
    | .message.content[]?
    | select(.type == "tool_use" and .name == "Skill")
    | .input.skill // empty
    | sub("^.*:"; "")' "$1" | paste -sd, -
}

grade() {
  local dir=$1 total=0 passed=0 id expect prompt file got status
  while IFS="$(printf '\t')" read -r id expect prompt; do
    total=$((total + 1))
    file="$dir/$id.jsonl"
    if [ ! -f "$file" ]; then
      status=MISSING; got=-
    else
      got=$(invoked_skills "$file")
      if [ "$expect" = none ]; then
        case ",$got," in *,pien-*) status=FAIL ;; *) status=PASS ;; esac
      else
        case ",$got," in *",$expect,"*) status=PASS ;; *) status=FAIL ;; esac
      fi
      [ -n "$got" ] || got=-
    fi
    [ "$status" = PASS ] && passed=$((passed + 1))
    printf '%-7s  %-20s  expect=%-18s  got=%s\n' "$status" "$id" "$expect" "$got"
  done < <(cases)
  printf '%d/%d passed\n' "$passed" "$total"
  [ "$passed" -eq "$total" ]
}

if [ "$MODE" = grade ]; then
  grade "$GRADE_DIR"
  exit $?
fi

command -v jq >/dev/null || { echo "jq is required" >&2; exit 2; }
if [ "$MODE" = run ]; then
  command -v claude >/dev/null || { echo "claude CLI not found" >&2; exit 2; }
  OUT="$DIR/results/$(date -u +%Y%m%dT%H%M%SZ)"
  mkdir -p "$OUT"
fi

while IFS="$(printf '\t')" read -r id expect prompt; do
  if [ "$MODE" = dry ]; then
    printf 'claude -p %q --output-format stream-json --verbose --permission-mode dontAsk --allowedTools Skill,Read,Grep,Glob --max-budget-usd %q --model %q\n' \
      "$prompt" "$BUDGET" "$MODEL"
    continue
  fi
  printf 'running %s ...\n' "$id" >&2
  work=$(mktemp -d)
  cp -R "$DIR/fixture/." "$work/"
  (cd "$work" && git init -q && git add -A &&
    git -c user.name=eval -c user.email=eval@example.invalid commit -q -m "fixture") >/dev/null
  rc=0
  (cd "$work" && claude -p "$prompt" --output-format stream-json --verbose \
    --permission-mode dontAsk --allowedTools Skill,Read,Grep,Glob \
    --max-budget-usd "$BUDGET" --model "$MODEL" \
    </dev/null >"$OUT/$id.jsonl" 2>"$OUT/$id.err") || rc=$?
  [ "$rc" -eq 0 ] || printf '  claude exited %d (see %s.err)\n' "$rc" "$id" >&2
  rm -rf "$work"
done < <(cases)

[ "$MODE" = dry ] && exit 0
printf 'results: %s\n' "$OUT"
grade "$OUT"
