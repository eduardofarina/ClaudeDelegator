#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<USAGE
Usage:
  $(basename "$0") --task-file <path> [--output <path>] [--workdir <path>] [--model <name>] [--permission-mode <mode>]

Description:
  Run Claude CLI in non-interactive mode with a task prompt loaded from --task-file.
USAGE
}

task_file=""
output_file=""
workdir="$(pwd)"
model=""
permission_mode=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --task-file)
      task_file="${2:-}"
      shift 2
      ;;
    --output)
      output_file="${2:-}"
      shift 2
      ;;
    --workdir)
      workdir="${2:-}"
      shift 2
      ;;
    --model)
      model="${2:-}"
      shift 2
      ;;
    --permission-mode)
      permission_mode="${2:-}"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown argument: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

if [[ -z "$task_file" ]]; then
  echo "Missing required --task-file" >&2
  usage >&2
  exit 1
fi

if [[ ! -f "$task_file" ]]; then
  echo "Task file not found: $task_file" >&2
  exit 1
fi

if ! command -v claude >/dev/null 2>&1; then
  echo "claude CLI is not installed or not in PATH" >&2
  exit 1
fi

prompt="$(cat "$task_file")"

cmd=(claude -p --output-format text)
if [[ -n "$model" ]]; then
  cmd+=(--model "$model")
fi
if [[ -n "$permission_mode" ]]; then
  cmd+=(--permission-mode "$permission_mode")
fi
cmd+=("$prompt")

if [[ -n "$output_file" ]]; then
  mkdir -p "$(dirname "$output_file")"
fi

(
  cd "$workdir"
  if [[ -n "$output_file" ]]; then
    "${cmd[@]}" | tee "$output_file"
  else
    "${cmd[@]}"
  fi
)
