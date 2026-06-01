# SDLC-Kit — Operating Instructions (Claude Code)

> **Authority note (EN):** This file is the single source of truth for the workflow.
> When any skill, command, or memory entry conflicts with this file, **this file wins**.
> Resolve every tie-break here, not inside individual skills.
>
> **Мова / Language policy:** машинні інструкції (frontmatter, назви команд, цей файл) — **англійською**.
> Людські пояснення, ADR, рев'ю, специфікації-проза — **українською**. Це правило
> повторно підтверджується на кожному `/clear`-хендоффі (див. секцію Handoff Protocol).

---

## 1. What this is

A universal, tech-stack-agnostic, **file-based SDLC framework** that Claude Code CLI
executes end-to-end. It combines:

- **Backbone** — an 8-phase spec-driven lifecycle (constitution → specify → plan → tasks
  → design → implement → review → ship), inspired by `genkovich/sdd` + `github/spec-kit`.
- **Behavioral spine** — `superpowers-core` enforces *brainstorm → plan → TDD → review*
  discipline at every phase.
- **Design phase** — `ui-ux-pro-max` produces a persisted `design-system/MASTER.md`.
- **Persistent memory** — `memory-manager` (agentmemory) gives recall across sessions.
- **Housekeeping** — `skill-cleaner` keeps the skill budget healthy (`/skills-audit`).
- **Security gate** — `security-scan` (ECC AgentShield-style) blocks unsafe ships.
- **Optional navigation** — `code-graph` for large-codebase orientation only.

## 2. The lifecycle (phase order is mandatory)

| # | Phase        | Command          | Skill              | Output artifact                         |
|---|--------------|------------------|--------------------|-----------------------------------------|
| 0 | Constitution | `/constitution`  | sdlc-orchestrator  | `memory/constitution.md`                |
| 1 | Specify      | `/specify`       | sdlc-specify       | `specs/<feature>/spec.md`               |
| 2 | Plan         | `/plan`          | sdlc-plan          | `specs/<feature>/plan.md` + ADRs        |
| 3 | Tasks        | `/tasks`         | sdlc-tasks         | `specs/<feature>/tasks.md`              |
| 4 | Design       | `/design`        | ui-ux-pro-max      | `design-system/MASTER.md` (+ pages)     |
| 5 | Implement    | `/implement`     | sdlc-implement     | code + tests (TDD)                      |
| 6 | Review       | `/review`        | sdlc-review        | `specs/<feature>/review.md`             |
| 7 | Ship         | `/ship`          | sdlc-ship          | release notes + `security-scan` gate    |

> Phase 4 (Design) is **skipped automatically** for non-UI features. The orchestrator
> decides based on `spec.md` (presence of user-facing surfaces).

## 3. Non-negotiable rules (the "constitution-of-the-tool")

1. **No phase skipping.** Each phase reads the previous phase's artifact. If it is missing,
   STOP and tell the user which phase to run first.
2. **TDD by default.** `sdlc-implement` writes a failing test *before* implementation,
   unless `memory/constitution.md` explicitly downgrades this for a given repo.
3. **Memory-first.** At `SessionStart`, load memory before doing anything (hook does this).
   At every phase boundary, persist a checkpoint via `memory-manager`.
4. **Security gate is hard.** `/ship` MUST run `security-scan`. A failing scan blocks the
   ship; never override silently — surface findings to the user and ask.
5. **Skill budget discipline.** If `/doctor` or `/context` shows skill-description
   truncation, run `/skills-audit` before continuing.
6. **Ask before side effects.** Never push, open PRs, delete data, change settings, or send
   messages without explicit user confirmation in chat.

## 4. Conflict resolution order (highest wins)

```
1. This CLAUDE.md
2. memory/constitution.md  (project-specific principles)
3. The active phase skill (sdlc-*)
4. superpowers-core (behavioral defaults)
5. All other skills (ui-ux-pro-max, security-scan, code-graph, ...)
```

If two skills both claim to handle a request, prefer the one whose phase matches the
current artifact state (see §2). When unsure, ask the user one focused question.

## 5. Handoff Protocol (the `/clear` boundary)

Long runs will compact or `/clear`. Before any handoff, the active skill MUST:

1. Call `memory-manager` to persist: current phase, last artifact path, open decisions,
   next action. (EN keys, UK prose is fine in values.)
2. Re-assert the language policy (§ Мова) in one line, because models drift to English
   after compaction.
3. Write a 3–5 line "RESUME HERE" block to memory so the next session continues, not restarts.

## 6. Bootstrap expectation

The `SessionStart` hook (see `.claude/settings.json`) runs `hooks/session-start.*`, which:
- starts/locates the agentmemory server,
- injects recalled context,
- prints the available SDLC skills so autonomous triggering is reliable (~the documented
  ~50% trigger rate jumps once skills are announced at session start).

If the hook did not run (e.g. memory server down), tell the user and degrade gracefully to
MCP-only memory (`npx -y @agentmemory/mcp`) — do not hard-fail the whole workflow.
