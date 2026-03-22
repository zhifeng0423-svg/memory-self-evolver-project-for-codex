---
name: memory-self-evolver
description: Maintain a Codex long-term memory loop (logging, promotion, nightly refinement, weekly reporting). Use when the user wants OpenClaw-like self-learning and long-term memory, needs memory bootstrap, wants to log reusable learnings/errors/feature gaps, promote stable rules to ACTIVE or PROFILE, or generate a weekly evolution report.
---

# Memory Self Evolver

## Overview
Build and maintain a controllable self-improving loop for Codex: log during daily work, refine nightly, and review progress weekly.

## Quick Start
1. Bootstrap memory files.
```powershell
powershell -File C:\Users\zhife\.codex\skills\memory-self-evolver\scripts\bootstrap_memories.ps1
```
2. Log high-value memory.
```powershell
powershell -File C:\Users\zhife\.codex\skills\memory-self-evolver\scripts\log_memory.ps1 -Type learning -Title "..." -Summary "..."
```
3. Promote a stable rule into ACTIVE.
```powershell
powershell -File C:\Users\zhife\.codex\skills\memory-self-evolver\scripts\promote_active.ps1 -Rule "..." -Source "..."
```
4. Generate a weekly report.
```powershell
powershell -File C:\Users\zhife\.codex\skills\memory-self-evolver\scripts\generate_weekly_report.ps1
```

## Workflow
1. Read `PROFILE.md` and `ACTIVE.md` before new tasks.
2. Log only non-obvious and reusable signals into raw memory files.
3. Promote only stable and cross-task rules to `ACTIVE.md`.
4. Run nightly refinement to deduplicate, merge, and update statuses.
5. Run weekly report to evaluate progress and prioritize next capability work.

## Routing Rules
- `LEARNINGS.md`: reusable lessons, corrections, best practices.
- `ERRORS.md`: repeatable failures, troubleshooting patterns, environment gotchas.
- `FEATURE_REQUESTS.md`: missing capabilities and long-term asks.
- Skip one-off chatter and low-value noise.

## Promotion Rules
- Promote to `ACTIVE.md` only if the item is stable, cross-task, and verified.
- Promote to `PROFILE.md` only if the item is a durable preference or identity fact.
- Keep uncertain items in raw logs.

## References
- Workflow details: `references/workflow.md`
- Promotion quality checks: `references/quality-checklist.md`
- Weekly report structure: `references/weekly-report.md`