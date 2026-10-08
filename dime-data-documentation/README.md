# Custom DIME-informed data documentation skill
Version 0.1.0. This is an instruction-and-template skill, not a bundled automatic profiler or an official certification. No dataset values were processed when this package was created. No skill-creator resource was available in the connected skill catalog, so this is a manually authored draft.

## Contents
SKILL.md: reusable workflow and safeguards.
references/standards.md: source pointers, scope and standards-refresh rules.
references/hfgsg-oop.md: project-specific evidence, candidate variables and readiness gates.
assets/schemas.json: machine-readable output contracts.
assets/*_template.csv: empty output templates, not results.
assets/README_template.md: living dataset documentation outline.

## Use
Place the entire dime-data-documentation folder in the skill directory supported by your agent. Ask the agent to read SKILL.md and apply the HFGSG OOP profile. The host must have authorized data access and a suitable runtime to execute profiling; the instruction file alone does not install those capabilities.
First resolve classification, canonical file and processing permission. Then run documentation only. Do not confuse template creation with dataset validation.

## Suggested first prompt
Read dime-data-documentation/SKILL.md and references/hfgsg-oop.md. Document the approved HFGSG dataset and codebook for OOP decomposition research. Preserve all raw inputs. Document the full schema and deeply audit the research subset. Stop affected analyses at unresolved units, vintages, observation status or key conflicts. Do not estimate models. Return documentation, executable profiling code if authorized, an issue register and a standards crosswalk with evidence.

## Design choices
Separates full-schema documentation from deep research-subset checks; reported metadata from fresh computation; analyst proposals from approvals; documentation readiness from formal verification. This prevents AI-assisted work from silently carrying unresolved definitions into the final reproducibility package.
