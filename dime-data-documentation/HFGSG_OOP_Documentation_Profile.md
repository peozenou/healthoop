# HFGSG / OOP research profile
Custom research safeguards, not official standards. Prepared 2026-10-07.

## Evidence already retrieved (not a fresh dataset audit)
HFGSG_Master_Dataset_Metadata_Guide_v1.docx, sections 1, 6 and 10, reports a country-year panel keyed by wbcode and year and explicitly warns that the presentation and reviewed distributions differ in release labels, dimensions and terminal years. Recompute on the chosen input; do not inherit reported counts as verified results.
The guide documents oopche (% CHE), ooppc_usd (current US$ per capita), chegdp (% GDP), chepc_usd (current US$ per capita), ngdpc_usd (current US$), and pop_total (persons). These mappings remain subject to checking the chosen file and codebook.
OOP_Decomposition_Full_Research_Proposal.pdf, sections 3, 4, 6.1 and 14, proposes complementary household-resource and health-financing decompositions, coherent real-price treatment, vintage-aware inputs and a survey-year linkage. It is a draft research proposal, not proof of data validity.

## Candidate series to locate, not pre-approved mappings
OOP: oop_lcu, oop_usd, ooppc_usd, oopche.
CHE: che_lcu, che_usd, chepc_usd, chegdp.
GDP: ngdp_lcu_ghed, ngdp_lcu, ngdpc_usd_ghed, ngdpc_usd.
Consumption: consumption_lcu_ghed, consumption_lcu, consumption_usd, consumptiongdp.
Population: pop_ghed, pop_total.
Prices: gdp_deflator_ghed, gdp_deflator; documented constant-price alternatives if present.
Hardship: fh40_uhc and its component candidates; legacy cata10_gmr/cata25_gmr must remain distinct.
Service coverage: locate by exact codebook definition, not thematic name matching.
For each candidate confirm presence, source series, unit scale, definition and vintage. Never substitute population series or GDP sources silently. Verify whether consumption includes NPISH and whether it includes OOP. Verify health-account classification of OOP and CHE; do not confuse financing schemes with revenue classifications.

## Accounting QA specification
Document these proposed nominal identities using compatible totals and population:
OOP per capita = (OOP / C) * (C / GDP) * (GDP / population).
OOP per capita = (OOP / CHE) * (CHE / GDP) * (GDP / population).
Convert percentages to fractions explicitly. Record multipliers for monetary totals and population independently; derive per-capita scaling from documented units, never names.
For real analysis, approve one coherent price convention. Nominal shares times GDP per capita deflated by the selected common index reconstruct OOP per capita deflated by that same index. Do not mix nominal shares with independently rebased real series without explaining the implied estimand. GDP-deflated expenditure is not automatically a health-service volume measure.
Record absolute and relative reconciliation differences, positivity eligibility, and tolerances approved before production decomposition. Test separately against independently reported per-capita levels/shares where available. Closure of ratios derived from the same totals is a code check, not independent validation of those totals.
Do not run LMDI here. Prepare later tests for equal endpoints, zeros, negative inputs, gaps, chained versus endpoint conventions and near-zero net-change reporting. No arbitrary epsilon substitution.
Do not add the two decompositions: they are alternative allocations of the same change. Accounting contributions are not causal effects. Aggregate OOP/C is not the mean household budget share or a hardship-incidence indicator.

## Sample and linkage contract
No automatic historical cutoff. Derive coverage for each required series and distinguish observed, estimated, projected, imputed and unknown status. Record proposed versus approved inclusion rules. Country aggregates must be identified before country-level analysis. Preserve country-code changes and classification vintages.
For hardship linkage retain survey identifier, survey/reference year, definition version, denominator, recall period, weighting, uncertainty if available, matched macro year, matching distance and duplicate-survey handling. No silent nearest-year merge or interpolation. Missing survey metadata is an issue, not inferred from the indicator label. Keep service coverage as contextual evidence, not a direct measure of forgone care.
Global summaries need an approved common monetary basis and weighting convention; country-specific constant LCU levels cannot be added across countries.

## Immediate unresolved intake
- Canonical dataset copy and release to freeze.
- Classification and permission for value-level AI processing.
- Source vintages, status flags, missing codes and upstream construction code.
- Consumption definition/unit scale and price convention.
- QA tolerances, historical sample and survey-matching rule.
- Redistribution rights and intended submission route.
