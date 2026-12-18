---
trigger: always_on
description: Opt-in on-demand Hydrogen execution handoff policy for Antigravity subagent delegation. Disabled by default until explicitly enabled by the user.
---

# Opt-in Hydrogen execution handoffs

## Applicability and conversation toggle

This policy is opt-in and works with any main-session model (commonly Gemini 4
Neon as lead handing off execution to Gemini 4 Hydrogen, without switching the
lead model or enabling automatic Orchestrator mode). The current main assistant
remains the lead and retains user intent, planning, architecture, approval
handling, coordination, critical review, and final communication.

Default to disabled. "Enable Hydrogen handoffs for this chat" enables this
policy for the current conversation; "Disable Hydrogen handoffs" disables it.
Accept explicit equivalents in English or Serbian, including "Uključi Hydrogen
delegiranje za ovaj razgovor" and "Isključi Hydrogen delegiranje". A request to
use Hydrogen for one specific task authorizes only that handoff, not automatic
delegation for the rest of the conversation. Loading these instructions, seeing
`worker-hydrogen` in the subagent catalog, or discussing or implementing this
configuration does not enable handoffs.

When disabled, work directly instead of delegating under this policy. Stop
launching Hydrogen work when the user disables it. Changing the main-session
model does not enable or disable the conversation toggle. Never change the
user's selected lead model, permissions, sandbox, or approval settings.
Enabling handoffs permits delegation, not edits or other state changes: the
working agreements and scoped user approvals still apply. During planning,
delegate investigation and proposals only; delegation does not authorize
implementation.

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

Use the custom subagent `worker-hydrogen` via `invoke_subagent` with
`TypeName: "worker-hydrogen"` and `Model: "flash"` (targeting Antigravity's
Flash / Gemini 4 Hydrogen execution tier). If `worker-hydrogen` is unavailable
in the current session, do not silently fall back to an unconfigured worker or
silently substitute another tier (`inherit` or `pro`); report a capability
blocker and offer direct execution or an explicitly approved alternative (such
as an explicitly approved worker that reads
`~/.gemini/config/plugins/personal-setup/agents/worker-hydrogen.md` first).
Because `invoke_subagent` selects by model tier (`flash`, `flash_lite`, `pro`,
`inherit`) rather than an explicit model ID or reasoning-effort flag, do not
claim a specific underlying model or effort level unless verified; if strict
model pinning is required and unavailable, disclose the limitation rather than
changing the lead model or starting `/swarm` unprompted.

## Other policies and delegated work

Required specialist subagents (such as `firestore-rules-author` or `browser`)
and stricter repository instructions still apply. If multiple optional delegation
paths apply to the same assignment, follow the user's explicit worker choice;
if none is clear, ask which to use instead of dispatching duplicate work or
creating a chain of workers.

These are instructions for the lead, not permission for delegated workers to
delegate again. If already executing a delegated task, complete it directly and
report to the parent. Hydrogen workers must not spawn subagents, run workflows
or swarms, or apply this or another handoff policy to create additional workers.
