# HFGSG OOP project profile
## Purpose
Document research inputs for complementary household-resource and health-financing decompositions, not estimate production models. Read the master baseline first; keep this profile as a project overlay. The OOP_Decomposition_Full_Research_Proposal.pdf is a draft design, not proof of data validity.

## Candidate variable contract
Locate OOP: oop_lcu, oop_usd, ooppc_usd, oopche, cooppc_lcu, cooppc_usd.
Locate CHE: che_lcu, che_usd, chepc_usd, chegdp, cchepc_lcu, cchepc_usd.
Locate GDP: ngdp_lcu_ghed, ngdp_lcu, ngdpc_usd_ghed, ngdpc_usd, cgdp_lcu_ghed, cgdpc_usd_ghed, cgdp_lcu23, cgdpc_usd23.
Locate consumption: consumption_lcu_ghed, consumption_lcu, consumption_usd, consumptiongdp, consumption_lcu23, consumption_usd23.
Locate population: pop_ghed, pop_total. Locate prices: gdp_deflator_ghed, gdp_deflator.
Locate hardship: fh40_uhc and components; keep legacy cata10_gmr/cata25_gmr definitions distinct. Locate service coverage by exact codebook definition.
These are candidates, not approved substitutions. Confirm presence, labels, exact source, scale, denominator and vintage. Verify consumption's household/NPISH boundary and OOP inclusion. Confirm financing-scheme versus revenue classification; do not mix them.

## Accounting QA
Proposed nominal identities:
OOP per capita = (OOP / consumption) * (consumption / GDP) * (GDP / population).
OOP per capita = (OOP / CHE) * (CHE / GDP) * (GDP / population).
Use compatible totals and denominator units. Convert percentages explicitly. Verify scale factors from labels; do not assume population is persons or monetary totals are units. Report independent-source reconciliation separately from identities using ratios constructed from the same inputs.
For real analysis approve one coherent price convention. Nominal shares multiplied by GDP per capita deflated by a common index reconstruct OOP per capita deflated by that same index. Do not assume independently rebased real components close exactly. GDP-deflated expenditure is not automatically a health-service volume measure. Document constant 2023 construction methods before use.
Record absolute/relative wedges, positivity eligibility and tolerances approved before decomposition. Do not run LMDI here. Prepare later tests for equal endpoints, zeros, negatives, gaps, chained versus endpoint conventions and near-zero net change; prohibit arbitrary epsilon replacement.
Never add the two decompositions: they allocate the same change differently. Accounting contributions are not causal effects. Aggregate OOP/consumption is not the mean household budget share or hardship incidence.

## Sample and survey linkage
Do not impose a historical cutoff or carry draft sample counts forward. Establish coverage/status for each required variable; retain observed, estimated, projected, imputed and unknown statuses. Identify aggregate economies and code/classification changes. Record proposed versus approved sample rules and attrition reasons.
For hardship linkage retain survey identifier/year, definition version, denominator, recall period, weights, uncertainty when available, matched macro year, distance and duplicate-survey rule. No silent nearest-year merge or interpolation. Service coverage is contextual evidence, not a direct measure of forgone care.
Global summaries require an approved common monetary basis and weights. Preserve zero/missing distinctions and document sensitivity choices separately.

## Unresolved decisions
Canonical input and permissions; source vintages/status; consumption scale and definition; price/PPP/deflator convention and construction code; QA tolerances; sample/aggregation rules; survey matching; rights and submission route. Record approval before changing readiness status.
