#!/usr/bin/env bash
set -Eeuo pipefail

usage() {
  cat <<'EOF'
Usage:
  scripts/codex-loop.sh [options] <prompt-file>

Options:
  --max-iterations N  Maximum Codex turns (default: 20)
  --sleep-seconds N   Delay between turns (default: 2)
  --fresh             Start a new Codex session every turn
  --help              Show this help

The prompt file should describe the task and its acceptance criteria. Codex must
create the completion marker supplied in the prompt only after the task is
actually complete and verified.
EOF
}

max_iterations="${CODEX_LOOP_MAX_ITERATIONS:-20}"
sleep_seconds="${CODEX_LOOP_SLEEP_SECONDS:-2}"
resume_session=1
prompt_file=""

while (($# > 0)); do
  case "$1" in
    --max-iterations)
      (($# >= 2)) || { echo "--max-iterations requires a value" >&2; exit 2; }
      max_iterations="$2"
      shift 2
      ;;
    --sleep-seconds)
      (($# >= 2)) || { echo "--sleep-seconds requires a value" >&2; exit 2; }
      sleep_seconds="$2"
      shift 2
      ;;
    --fresh)
      resume_session=0
      shift
      ;;
    --help|-h)
      usage
      exit 0
      ;;
    --*)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 2
      ;;
    *)
      [[ -z "$prompt_file" ]] || { echo "Only one prompt file is allowed" >&2; exit 2; }
      prompt_file="$1"
      shift
      ;;
  esac
done

[[ -n "$prompt_file" ]] || { usage >&2; exit 2; }
[[ -f "$prompt_file" ]] || { echo "Prompt file not found: $prompt_file" >&2; exit 2; }
[[ "$max_iterations" =~ ^[1-9][0-9]*$ ]] || { echo "max iterations must be a positive integer" >&2; exit 2; }
[[ "$sleep_seconds" =~ ^[0-9]+([.][0-9]+)?$ ]] || { echo "sleep seconds must be non-negative" >&2; exit 2; }

command -v codex >/dev/null 2>&1 || { echo "codex CLI not found in PATH" >&2; exit 127; }
command -v jq >/dev/null 2>&1 || { echo "jq is required to parse Codex JSON events" >&2; exit 127; }

repo_dir="$(git rev-parse --show-toplevel 2>/dev/null)" || {
  echo "Run this script from inside a Git repository" >&2
  exit 2
}

loop_dir="$(mktemp -d "${TMPDIR:-/tmp}/codex-loop.XXXXXX")"
done_file="$loop_dir/complete.json"
prompt_text="$(<"$prompt_file")"
session_id=""

cleanup() {
  if [[ -n "${active_pid:-}" ]]; then
    kill "$active_pid" 2>/dev/null || true
  fi
}
trap cleanup INT TERM

run_new_session() {
  local prompt="$1"
  local output_file="$2"
  codex exec \
    --json \
    --sandbox workspace-write \
    --approvals-reviewer auto-review \
    --cd "$repo_dir" \
    "$prompt" >"$output_file" 2>&1
}

run_resumed_session() {
  local prompt="$1"
  local output_file="$2"
  codex exec resume \
    --json \
    --approvals-reviewer auto-review \
    "$session_id" \
    "$prompt" >"$output_file" 2>&1
}

for ((iteration = 1; iteration <= max_iterations; iteration++)); do
  output_file="$loop_dir/iteration-${iteration}.jsonl"
  iteration_prompt=$(cat <<EOF
$prompt_text

This is automated continuation turn ${iteration}/${max_iterations}.
Inspect the current working tree and continue from the current state; do not
assume the previous turn completed the task. Fix the next highest-impact,
general architectural issue, run the relevant focused tests, and then the
broadest practical test target.

Completion protocol:
- Do not declare completion based only on intent or a passing partial test.
- Only when all acceptance criteria are satisfied, create this exact file:
  ${done_file}
- The file must contain valid JSON with at least:
  {"status":"complete","iteration":${iteration},"summary":"..."}
- If anything remains, do not create that file. End your response with exactly:
  CODEX_LOOP_STATUS: IN_PROGRESS
- If complete, end your response with exactly:
  CODEX_LOOP_STATUS: COMPLETE
EOF
)

  echo "[codex-loop] iteration ${iteration}/${max_iterations}"
  set +e
  if [[ -n "$session_id" && "$resume_session" -eq 1 ]]; then
    run_resumed_session "$iteration_prompt" "$output_file" &
  else
    run_new_session "$iteration_prompt" "$output_file" &
  fi
  active_pid=$!
  wait "$active_pid"
  exit_code=$?
  active_pid=""
  set -e

  cat "$output_file"

  if [[ -z "$session_id" ]]; then
    session_id="$(grep -E '^\{"type":"thread.started"' "$output_file" | head -n 1 | jq -r '.thread_id' 2>/dev/null || true)"
    if [[ "$session_id" == "null" ]]; then
      session_id=""
    fi
  fi

  if [[ -f "$done_file" ]]; then
    status="$(jq -r '.status // empty' "$done_file" 2>/dev/null || true)"
    if [[ "$status" == "complete" ]]; then
      echo "[codex-loop] complete after ${iteration} iteration(s)"
      echo "[codex-loop] logs: $loop_dir"
      exit 0
    fi
    echo "[codex-loop] invalid completion marker; continuing" >&2
  fi

  if grep -q 'CODEX_LOOP_STATUS: COMPLETE' "$output_file"; then
    echo "[codex-loop] Codex claimed completion without a valid marker; continuing" >&2
  fi

  if [[ "$exit_code" -ne 0 ]]; then
    echo "[codex-loop] Codex exited with ${exit_code}; continuing" >&2
  fi

  if ((iteration < max_iterations)); then
    sleep "$sleep_seconds"
  fi
done

echo "[codex-loop] reached max iterations (${max_iterations}) without completion"
echo "[codex-loop] logs: $loop_dir"
exit 1
