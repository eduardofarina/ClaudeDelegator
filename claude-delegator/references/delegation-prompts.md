# Delegation Prompt Templates

Use these templates to prepare `task.md` files consumed by `scripts/delegate_task.sh`.

## Template A: Focused Implementation

```markdown
# Task
Implement <feature> in <files>.

# Context
- Repo root: <path>
- Constraints: <rules>
- Existing behavior: <summary>

# Acceptance Criteria
- <criterion 1>
- <criterion 2>
- Tests updated: yes/no

# Output Format
Return:
1. Summary of approach
2. Exact files changed
3. Risks or assumptions
```

## Template B: Targeted Refactor

```markdown
# Task
Refactor <module> to improve <goal> without changing behavior.

# Must Keep
- Public API unchanged
- Performance not worse

# Verification
- Run <commands>
- Confirm no regressions in <areas>

# Output Format
Provide a concise change log and verification notes.
```

## Template C: Research + Recommendation

```markdown
# Task
Analyze <topic> and recommend one approach for this codebase.

# Context
- Current stack: <stack>
- Constraints: <constraints>

# Output Format
Return:
1. Recommendation
2. Tradeoffs
3. Minimal implementation plan
```
