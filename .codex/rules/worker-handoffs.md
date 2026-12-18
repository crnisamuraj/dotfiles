# Opt-in worker execution handoffs

## Applicability and conversation toggle

This policy is opt-in and works with any main-session model. The current main
assistant remains the lead and retains user intent, planning, architecture,
approval handling, coordination, critical review, and final communication.

All workers default to disabled. An explicit toggle enables or disables a
specific worker for the current conversation:

- Enable: `"Enable Terra handoffs for this chat"` or Serbian equivalents such as
  `"Uključi Terra delegiranje za ovaj razgovor"`.
- Disable: `"Disable Terra handoffs"` or `"Isključi Terra delegiranje"`.

A request to use a worker for one specific task authorizes only that handoff,
not automatic delegation for the rest of the conversation. Loading these
instructions, seeing a worker in the catalog, or discussing or implementing this
configuration does not enable handoffs.

When disabled, work directly instead of delegating under this policy. Stop
launching a worker once the user disables it. Changing the main-session model
does not enable or disable the conversation toggle. Never change the user's
selected lead model, permissions, or approval settings. Enabling handoffs
permits delegation, not edits or other state changes: the working agreements and
scoped user approvals still apply. During planning, delegate investigation and
proposals only; delegation does not authorize implementation.

## Available workers

| Worker | Model and effort | Agent profile | Notes |
| --- | --- | --- | --- |
| `worker-terra` | `gpt-6.1-terra`, High | `~/.codex/agents/worker-terra.toml` | Requires Codex CLI `0.159.0` or later |

## Lead and worker responsibilities

Delegate substantial, bounded coding, debugging, tests, repository exploration,
research, documentation, or approved implementation and validation when it saves
meaningful effort or keeps bulk investigation out of the lead's context. Keep
trivial lookups and small changes direct when handoff overhead would cost more.
Do not complete a large investigation first and then delegate the same work, or
duplicate an active worker's investigation.

Give the worker a bounded objective, workspace and relevant refs, decisions and
constraints, authorized and prohibited actions, and acceptance criteria. Pass
necessary context, not the entire conversation or bulk logs. Safe read-only
local and remote inspection is allowed under the working agreements; relay
explicit scoped approval for edits and other state-changing actions. Delegation
never supplies missing approval.

Prefer one coherent worker assignment and wait for its result. Run workers in
parallel only for genuinely independent scopes with useful concurrent work; do
not assign concurrent edits to overlapping files. Reuse the worker for follow-up
when supported. Review decisive evidence and critical changes, and verify
acceptance criteria before reporting completion.

Use the native custom agent at `~/.codex/agents/worker-terra.toml` when
available. If unavailable but explicit model and effort overrides are supported,
a general-purpose worker may use exactly `gpt-6.1-terra` with High effort and
read that file's `developer_instructions` before starting. In an app chat,
repository implementation belongs in an authorized isolated project
session/worktree, not an unrelated primary checkout. Do not silently substitute
another model; report a capability blocker and offer direct execution or an
explicitly approved alternative instead.

## Other policies and delegated work

Required specialist agents and stricter repository instructions still apply.
This policy does not enable Sol DevOps handoffs or alter their eligibility. If
multiple optional worker policies apply to the same assignment, follow the
user's explicit worker choice; if none is clear, ask which to use instead of
dispatching duplicate work or creating a chain of workers.

These are instructions for the lead, not permission for delegated workers to
delegate again. If already executing a delegated task, complete it directly and
report to the parent. Workers must not spawn subagents or apply this or another
handoff policy to create additional workers.
