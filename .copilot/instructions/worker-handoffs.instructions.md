# Opt-in worker execution handoffs

## Applicability and conversation toggle

This policy is opt-in and works with any main-session model. The current main
assistant remains the lead and retains user intent, planning, architecture,
approval handling, coordination, critical review, and final communication.

All workers default to disabled. An explicit toggle enables or disables a
specific worker for the current conversation:

- Enable: `"Enable <Worker> handoffs for this chat"` or Serbian equivalents such
  as `"Uključi <Worker> delegiranje za ovaj razgovor"` (where `<Worker>` is
  `Terra`, `Sonnet`, `Helium`, `Hydrogen`, `Neon`, or `Carbon`).
- Disable: `"Disable <Worker> handoffs"` or `"Isključi <Worker> delegiranje"`
  (or disabling all worker handoffs).

A request to use a worker for one specific task authorizes only that handoff,
not automatic delegation for the rest of the conversation. Enabling one worker
does not enable the other workers. Loading these instructions, seeing a worker
in the catalog, or discussing or implementing this configuration does not enable
handoffs.

When disabled, work directly instead of delegating under this policy. Stop
launching a worker once the user disables it. Changing the main-session model
does not enable or disable any conversation toggle. Never change the user's
selected lead model, permissions, or approval settings. Enabling handoffs
permits delegation, not edits or other state changes: the working agreements and
scoped user approvals still apply. During planning, delegate investigation and
proposals only; delegation does not authorize implementation.

## Available workers

| Worker | Copilot model and effort | Agent profile | Notes |
| --- | --- | --- | --- |
| `worker-terra` | `gpt-6.1-terra`, High | `~/.copilot/agents/worker-terra.agent.md` | GPT-6.1 Terra High |
| `worker-sonnet` | `claude-sonnet-5.5`, High | `~/.copilot/agents/worker-sonnet.agent.md` | Claude Sonnet 5.5 High |
| `worker-helium` | `gemini-helium`, High | `~/.copilot/agents/worker-helium.agent.md` | Gemini Helium High (requires Copilot usage-based billing / plan with Helium enabled) |
| `worker-hydrogen` | `gemini-4-hydrogen`, High | `~/.copilot/agents/worker-hydrogen.agent.md` | Gemini 4 Hydrogen High |
| `worker-neon` | `gemini-4-neon`, High | `~/.copilot/agents/worker-neon.agent.md` | Gemini 4 Neon High |
| `worker-carbon` | `gemini-4-carbon`, High | `~/.copilot/agents/worker-carbon.agent.md` | Gemini 4 Carbon High |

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

Prefer one coherent worker assignment and foreground execution. Run parallel or
background workers only for genuinely independent scopes with useful concurrent
work; do not assign concurrent edits to overlapping files. Reuse the worker for
follow-up when supported. Review decisive evidence and critical changes, and
verify acceptance criteria before reporting completion.

Use the native custom agent from the table above when available. If unavailable
but explicit model and effort overrides are supported, a general-purpose worker
may use that exact model and High effort and must read the corresponding agent
profile first. For repository execution from an app chat, use an authorized
isolated project session/worktree, not an unrelated primary checkout. Verify
that the worker actually uses the requested model and High effort; if
unavailable or runtime overrides or Auto routing prevent verification, report a
capability blocker and offer direct execution or an explicitly approved
alternative. Do not silently substitute a model or change the lead session's
settings to work around it.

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
