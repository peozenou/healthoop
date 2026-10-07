# Project instructions
## Purpose and design
- Historical dual-lens OOP accounting first; survey-year welfare linkage second; forecasts gated.
- q=(O/C)(C/Y)g=(O/H)(H/Y)g. Never add lenses or include all four share logs together.
- Accounting attribution and panel associations are not causal policy effects.
## Data contract
- Data/outputs live outside this clone in approved storage. Never upload raw data or secrets.
- GHED totals are million LCU; population is thousands. Per capita requires factor 1000.
- Consumption unit, survey provenance, source status and country list require human confirmation.
- Do not recode sentinels globally, interpolate primary hardship, add epsilon, or silently drop outliers.
## Workflow
- Read docs/research-design.md and docs/decisions.md before research changes.
- Small branch/patch per issue; show changed files and tests. Human approves merges.
- Run python -m pytest -q. run.py is financing-lens reference only.
- Do not claim survey regressions, resource lens or forecasts have been implemented.
- Never install dependencies, access external data, run network commands, delete files or push without permission.
## Memory
- Record durable approved decisions in docs/decisions.md; session state in docs/session-handoff.md.
- Memory/instructions and .gitignore are not security boundaries. Restrict tool access independently.

Shared instructions: ../AGENTS.md. Verify loaded instructions in the active agent session.
