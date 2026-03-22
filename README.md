# Memory Self Evolver for Codex

A practical self-improving loop for Codex with:
- long-term memory files
- structured logging and promotion rules
- nightly refinement prompt
- weekly report generator
- reusable skill package (`$memory-self-evolver`)

## Project Structure
- `skill/memory-self-evolver/`: callable Codex skill
- `memories-templates/`: baseline memory files
- `examples/`: AGENTS snippet and runbook examples

## Quick Setup
1. Copy `skill/memory-self-evolver` into your Codex skills directory.
2. Add `examples/AGENTS.md.snippet` rules into your global `AGENTS.md`.
3. Initialize memory files from templates under `memories-templates/`.
4. Use `$memory-self-evolver` in tasks.

## Useful Commands
```powershell
powershell -File C:\Users\<you>\.codex\skills\memory-self-evolver\scripts\bootstrap_memories.ps1
powershell -File C:\Users\<you>\.codex\skills\memory-self-evolver\scripts\log_memory.ps1 -Type learning -Title "..." -Summary "..."
powershell -File C:\Users\<you>\.codex\skills\memory-self-evolver\scripts\promote_active.ps1 -Rule "..." -Source "..."
powershell -File C:\Users\<you>\.codex\skills\memory-self-evolver\scripts\generate_weekly_report.ps1
```
