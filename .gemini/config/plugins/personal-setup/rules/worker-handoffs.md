---
trigger: always_on
description: Opt-in on-demand Gemini subagent execution handoff policy for Antigravity (Helium, Hydrogen, Neon, Carbon). Disabled by default until explicitly enabled by the user.
---

# Opt-in worker execution handoffs

## Applicability and conversation toggle

This policy is opt-in and works with any main-session model without switching
the lead model or enabling automatic Orchestrator mode. The current main
assistant remains the lead and retains user intent, planning, architecture,
approval handling, coordination, critical review, and final communication.

All workers default to disabled. An explicit toggle enables or disables a
specific worker for the current conversation:

- Enable: `"Enable <Worker> handoffs for this chat"` or Serbian equivalents such
  as `"Uključi <Worker> delegiranje za ovaj razgovor"` (where `<Worker>` is
  `Helium`, `Hydrogen`, `Neon`, or `Carbon`).
- Disable: `"Disable <Worker> handoffs"` or `"Isključi <Worker> delegiranje"`
  (or disabling all worker handoffs).

A request to use a worker for one specific task authorizes only that handoff,
not automatic delegation for the rest of the conversation. Enabling one worker
does not enable the other workers. Loading these instructions, seeing
`worker-*` in the subagent catalog, or discussing or implementing this
configuration does not enable handoffs.

When disabled, work directly instead of delegating under this policy. Stop
launching a worker once the user disables it. Changing the main-session model
does not enable or disable any conversation toggle. Never change the user's
selected lead model, permissions, sandbox, or approval settings. Enabling
handoffs permits delegation, not edits or other state changes: the working
agreements and scoped user approvals still apply. During planning, delegate
investigation and proposals only; delegation does not authorize implementation.

## Available workers

| Worker (`TypeName`) | Default `invoke_subagent` `Model` | Supported effort levels | Agent profile |
| --- | --- | --- | --- |
| `worker-helium` | `"Gemini Helium (High)"` | `Low`, `Medium`, `High`, `XHigh` | `~/.gemini/config/plugins/personal-setup/agents/worker-helium.md` |
| `worker-hydrogen` | `"Gemini Hydrogen (High)"` | `Low`, `Medium`, `High`, `XHigh` | `~/.gemini/config/plugins/personal-setup/agents/worker-hydrogen.md` |
| `worker-neon` | `"Gemini Neon (High)"` | `Low`, `Medium`, `High`, `XHigh` | `~/.gemini/config/plugins/personal-setup/agents/worker-neon.md` |
| `worker-carbon` | `"Gemini Carbon (High)"` | `Low`, `Medium`, `High` (no `XHigh`) | `~/.gemini/config/plugins/personal-setup/agents/worker-carbon.md` |

Use the default `High` `Model` string above unless the user explicitly requests
another supported effort level for that worker.

## Lead and worker responsibilities

Delegate substantial, bounded coding, debugging, tests, repository exploration,
research, documentation, or approved implementation and validation when it saves
meaningful effort or keeps bulk investigation out of the lead's context. Keep
trivial lookups and small changes direct when handoff overhead would cost more.
Do not complete a large investigation first and then delegate the same work, or
duplicate an active worker's investigation.

Give the worker a bounded objective, workspace and relevant refs, decisions and
constraints, explicit authorized and prohibited actions, and acceptance
criteria. Pass necessary context, not the entire conversation or bulk logs. Safe
read-only inspection is allowed under the working agreements; relay explicit
scoped approval for edits and other state-changing actions. Delegation never
supplies missing approval.

Prefer one coherent worker assignment and wait for its result via reactive
wakeup rather than polling. Launch parallel workers only for genuinely
independent scopes with useful concurrent work; do not assign concurrent edits
to overlapping files (use `Workspace: "share"` or `"branch"` only when isolated
concurrent repository work is explicitly appropriate, otherwise `"inherit"`).
Reuse an active worker via `send_message` for follow-up on the same task.
Review decisive evidence and critical changes, and verify acceptance criteria
before reporting completion.

Dispatch via `invoke_subagent` using the matching `TypeName` and explicit
`Model` from the table above. If the requested custom subagent or exact `Model`
option is unavailable in the current session, do not silently fall back to an
unconfigured worker or silently substitute another model or tier (`inherit`,
`flash`, `pro`, or a different Gemini model); report a capability blocker and
offer direct execution or an explicitly approved alternative (such as an
explicitly approved worker reading that worker's profile first). Never change
the lead model or start `/swarm` unprompted to work around it.

## Other policies and delegated work

Required specialist subagents (such as `firestore-rules-author` or `browser`)
and stricter repository instructions still apply. If multiple optional workers
are enabled for the same assignment, follow the user's explicit worker choice;
if none is clear, ask which to use instead of dispatching duplicate work or
creating a chain of workers.

These are instructions for the lead, not permission for delegated workers to
delegate again. If already executing a delegated task, complete it directly and
report to the parent. Workers must not spawn subagents, run workflows or swarms,
or apply this or another handoff policy to create additional workers.
