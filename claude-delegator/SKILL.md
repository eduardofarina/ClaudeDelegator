---
name: claude-delegator
description: Delegate bounded implementation, research, refactor, and test subtasks from Codex to Claude Code CLI using the `claude` command, then integrate results back into the main task. Use when the user asks for multitasking, parallel workstreams, second-pass implementation, or explicit Claude CLI delegation.
---

# Claude Delegator

Delegate well-bounded subtasks to Claude CLI and integrate outputs back into the active Codex workflow.

## Define Delegation Boundary

1. Split work into independent subtasks with clear success criteria.
2. Keep ownership of orchestration, final integration, and final validation in Codex.
3. Delegate only bounded tasks such as:
- isolated file implementation
- focused refactor in one module
- targeted test creation
- API/doc research summary

## Build a High-Signal Handoff

Write a delegation prompt containing:
1. Objective and exact deliverable.
2. Relevant files and constraints.
3. Acceptance checks (tests, lint, behavior).
4. Output format request (diff-style summary plus changed files).

Read `references/delegation-prompts.md` and pick a template before dispatch.

## Dispatch via CLI

Run:

```bash
scripts/delegate_task.sh --task-file /absolute/path/to/task.md --output /absolute/path/to/result.md
```

Optional flags:
- `--workdir <dir>`: run Claude in a specific repository root.
- `--model <alias-or-model>`: set Claude model.
- `--permission-mode <mode>`: pass a Claude permission mode.

## Integrate Safely

1. Review delegated output critically.
2. Apply only correct changes.
3. Re-run local validation.
4. Produce the final user response from Codex, citing what was delegated.

## Guardrails

1. Never delegate secrets that are unnecessary for the subtask.
2. Never assume delegated output is correct without validation.
3. Prefer multiple small delegations over one broad prompt.
