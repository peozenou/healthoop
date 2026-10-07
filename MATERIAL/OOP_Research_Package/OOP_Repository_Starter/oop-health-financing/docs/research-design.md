# Executive summary

The project explains whether changes in household health payments reflect expanding resources and access, greater health-sector intensity, or increased reliance on direct household financing. Historical accounting is the main contribution. Survey-year financial hardship and service coverage supply the welfare interpretation; forecasts are a gated operational extension.

The attached proposal and note correctly prioritize historical decomposition and distinguish macro accounts from household welfare. This revision preserves that architecture while tightening novelty claims, estimands, units, aggregation, survey provenance and inference. It is a revised research protocol, not completed estimates.

The inspected hfgsg-master.xlsx contains 15,478 rows, 1,417 columns, 218 economy codes and years 1960–2030, with no duplicate wbcode-year keys. The Codebook has 1,356 entries and truncated labels. These are file dimensions, not an estimation sample. The metadata guide warns of discrepancies between the July presentation and embedded December 2025 label. Freeze the file hash and obtain steward confirmation. [HFGSG audit; metadata guide]

Proposed common window: 2000–2023. Only 22 OOP records extend to 2024. Raw OOP–hardship matching yields 969 country-years across 155 economy codes before exclusions and comparability checks; 188 raw 2013/2023 endpoint pairs exist. These are feasibility diagnostics, not findings. [HFGSG audit]

# 1. Motivation, literature and contribution

OOP is payment without pooling beyond the household. More spending may accompany resources and access but also displace essential consumption. Less spending may reflect pooling or forgone care. The welfare criterion is improved access to needed quality care with less hardship, not minimizing OOP alone. [Stocktake; Xu; Hardship]

Fan and Savedoff separate rising health spending from declining OOP share and associates composition with revenue capacity. The global stocktake already compares macro indicators and household outcomes. Health-sector LMDI applications also exist. Novelty must rest on the combined global dual-lens application, revised hardship linkage, reconciliation discipline and new findings, not a new method claim. Uniqueness remains provisional. [Transition; Stocktake; Kou; Ang2001]

Questions: What accounts for real OOP change? Do financing-share contributions correlate differently with hardship than resource contributions? Do improvements coexist with service coverage? Can component forecasts beat simple benchmarks?

Hypotheses: falling OOP/CHE can coexist with rising real OOP per capita; financing-share increases are positively associated with hardship conditional on resources; OOP declines without coverage gains do not establish protection; forecasts must outperform benchmarks. These are accounting implications, associations and decision rules, not causal policy claims.

# 2. Framework and estimands

Let O, C, H, Y and N denote nominal OOP, household/NPISH consumption, CHE, GDP and population. D is the GDP deflator relative to its base. Define q=O/(ND), g=Y/(ND), a=O/C, c=C/Y, s=O/H and h=H/Y. Monetary totals within an identity require compatible units, coverage and vintage.

q=a × c × g=s × h × g. The bridge a × c=s × h=O/Y implies log(a)+log(c)=log(s)+log(h). The lenses allocate the same change differently; never add their contributions or include all four share logs in one regression.

Primary estimand: within-country GDP-deflated OOP-per-capita change and its accounting contributions. The GDP deflator preserves the identity but does not identify health quantities, relative medical prices, quality or need. Cross-country monetary aggregation needs a documented fixed common-currency/PPP basis; do not sum real LCU or mix changing exchange rates with real growth.

National-accounts household/NPISH consumption is not the survey discretionary budget. Revised SDG 3.8.2 uses positive OOP exceeding 40% of discretionary budget relative to the societal poverty line. This differs from subsistence-capacity and legacy 10/25% thresholds. Never splice definitions or PPP vintages. [Hardship; UNSD; Xu]

# 3. Decomposition and aggregation

For positive endpoints, L(q1,q0)=(q1−q0)/(log(q1)−log(q0)), with L(q,q)=q. Each factor contributes Cx=L(q1,q0) log(x1/x0). Contributions sum to q1−q0. Record closure residuals; residual-free accounting does not imply measurement accuracy or causality. [Ang2001; Ang2005; Ang2015]

Report annual log-point contributions and chained level contributions, alongside direct endpoint LMDI for 2013–2023 and the common full window. Chained and endpoint allocations can differ although both close. Use 100 × Cx/q0 for baseline-normalized cumulative contributions, not shares of near-zero net change or additive CAGR components.

Zeros require a separately reviewed limiting-value or Shapley implementation. Starter LMDI rejects zeros instead of adding epsilon. Investigate negative denominators/OOP. Missing remains missing; no blanket sentinel recoding, winsorization or interpolation in the primary analysis.

Primary group estimand: equal-country mean annual log contributions, common sample and frozen baseline income groups. It describes a typical economy, not a typical person. Sensitivities: fixed-baseline population weights and medians. Never multiply factor means or average shares of net change.

For changing population weights, Q_t=sum_i w_it q_it satisfies ΔQ=sum_i w_i0 Δq_i+sum_i Δw_i q_i1. Substitute country LMDI in the first term and report the second as composition change. Changing membership requires an entry/exit term. Monetary Q requires common currency. This is the proposed aggregation contract.

The February 2026 correspondence reports simple averages and very large shares when net growth is small. Reproduce old output as a benchmark, then use signed contributions and explicit weights. This reviews methodology, not individual performance. [Internal decomposition correspondence]

# 4. HFGSG analytical spine

Freeze immutable raw data, SHA-256, acquisition date, embedded label and source vintages. Verify actual/estimate/projection status by series; a past year is not proof of observation. Inspected GHED OOP ends in 2024 and SCI in 2023 despite the master extending to 2030. [HFGSG audit; metadata guide]

Primary financing inputs: oop_lcu, che_lcu, ngdp_lcu_ghed, pop_ghed and gdp_deflator_ghed. Totals are million LCU and population thousands, so nominal OOP per capita is 1,000 × oop_lcu/pop_ghed. Divide by gdp_deflator_ghed/100. Construct real GDP per capita identically. [HFGSG Codebook]

consumption_lcu_ghed has a truncated unit label. Its median ratio to WDI consumption_lcu is 1,000, consistent with million versus billion LCU, but this is a diagnostic inference. Confirm before releasing household-resource results. Financing decomposition can proceed without this field.

Compare oopche/100 with oop_lcu/che_lcu and chegdp/100 with che_lcu/ngdp_lcu_ghed. Preserve rounding/vintage wedges. Closure from common totals proves algebra, not external accuracy. Do not add OOP to domestic private expenditure; it is already included. Detailed function/disease spending is not an OOP cross-tab. [Metadata guide; Codebook]

Use a steward-approved country list and source-break flags. util_outp_ihme is blocked because its label says outpatient cost despite its utilization name. Resolve full labels, scales and fiscal coverage before model inclusion. [Codebook]

# 5. Survey-year empirical strategy

Unit: country–survey-year. Require survey ID, welfare concept, recall period, PPP base, sampling uncertainty, population/household denominator and observed/modelled status. These fields are not verified in the master. Retrieve provenance before treating annual-looking hardship values as independent surveys.

Primary F: fh40_uhc in percentage points after scale verification. Secondary outcomes: impoverishing and large non-impoverishing components; verify F≈F_impov+F_large. Further impoverished and pushed-into-poverty components are nested within impoverishment and must not be counted twice. Legacy thresholds remain separate. [Hardship; Codebook]

Separate level lenses: F_it=α_i+τ_t+β_s log(s_it)+β_h log(h_it)+β_g log(gPPP_it)+γZ_it+u_it; and F_it=α_i+τ_t+β_a log(a_it)+β_c log(c_it)+β_g log(gPPP_it)+γZ_it+u_it. These estimate within-country associations, not causal reform effects. Fixed effects do not remove time-varying confounding, reverse causality or measurement error.

For consecutive comparable survey rounds, annualize hardship change and summed annual log contributions by the survey gap. If total OOP log change enters, omit the resource contribution; remaining coefficients compare composition relative to resource growth. Never include total change and every component.

Z includes prespecified demographics and inequality. Poverty partly enters hardship construction; coverage may be endogenous or a mediator. Show nested models with/without them. Cluster by country, report interpretable percentage-point effects and confidence intervals, and bootstrap whole country histories for generated-regressor uncertainty. This does not capture GHED measurement error.

Inspect within variation, gaps, rank, influence, residual dependence and source changes. Compare region-by-period/common-factor sensitivities. Long-run elasticity/PMG models require sufficient time length and integration/cointegration diagnostics; they are not defaults for sparse surveys. Total-spending elasticities do not transfer to OOP or hardship. [Baltagi; Gerdtham; Casas; PMG]

A causal reform extension needs externally documented timing, eligibility and a credible comparison design under a separate protocol. Lags, fixed effects or correlation-selected instruments are not identification.

# 6. Welfare and policy interpretation

Jointly display OOP, financing share, hardship and SCI. OOP decline with falling hardship and rising SCI is consistent with improvement, not proof for every group. OOP decline with weak SCI is an access warning. OOP growth with falling financing share may reflect resources/use, but hardship still matters. [Xu; Catastrophic; Hardship]

SCI is not direct unmet need. The master cannot recover household distributions, need, zero-OOP selection, debt or asset sales. A microdata extension needs utilization/unmet-need questions and weights. Two-part spending models separate participation and positive spending; Heckman selection requires a defensible exclusion restriction.

Proposed diagnostics: financing-share pressure motivates pooling/benefits/copayment investigation; health-intensity growth motivates prices, service mix and purchasing; weak resources motivate fiscal/household constraints. These are follow-up priorities, not estimated policy effects. Macro comparisons do not establish household incidence.

# 7. Forecasting and evaluation

Forecast through one coherent identity, preferably s × h × g, and compare direct OOP models. Bounded financing shares can use logits; positive health/GDP intensity is not mechanically bounded by one. The second lens is reconciliation, not an unconstrained independent forecast.

Benchmarks: last observation, fixed share with macro growth, recent drift, AR(1) and parsimonious pooled dynamics. PMG imposes common long-run slopes and requires justification. Complex models enter only for a concrete predictive problem. [PMG; Baltagi]

Expanding-origin one/three-year tests come first; five-year tests are exploratory. Fit preprocessing, imputation, selection and calibration inside each origin. Never use realized future GDP in a real-time-labelled forecast. Archive GHED/WEO vintages and publication dates; a latest-vintage master cannot reconstruct historical information sets.

Without vintages, label tests revised-data pseudo-out-of-sample. Report MAE, RMSE, log error, training-scaled MASE and zero-scale flags, plus interval coverage/width by horizon/group. Preserve component covariance in joint simulations. Scenarios vary resources/intensity/shares under explicit assumptions, not causal policy impacts. Aid cuts can lead to substitution, prepayment or service contraction, not mechanically OOP growth. [MASE]

# 8. Workplan and governance

Gate 0: approve questions, welfare criterion, periods, groups and aggregation. Gate 1: freeze data and resolve units, labels, country list and status. Gate 2: replicate historical code and implement dual lenses with closure/near-zero tests. Gate 3: verify survey provenance before linkage. Gate 4: benchmark forecasts with vintages. Gate 5: technical review, disclosure checks and policy clearance.

Fallbacks: without survey provenance, retain descriptive financing and postpone inferential linkage; without vintages, downgrade forecast claims. Proposed roles, to be assigned: research lead approves estimands; steward confirms labels; analyst maintains pipeline; independent reviewer checks methods; policy reviewer checks interpretation. Oversight concerns products and gates, not employee performance.

Use one canonical World Bank GitHub code clone, approved OneDrive/SharePoint for data/outputs, and VS Code. Python provides reference code/tests; preserve Stata as replication benchmark. Avoid two active code copies. AI proposes small patches; humans approve access, research decisions and merges. [Internal GitHub migration guide]

Only approved configurations may handle WBG data. Retrieved guidance does not establish approval of every Claude subscription, GitHub Copilot deployment or Overleaf workspace. Keep restricted data outside agent-visible workspaces and external services. Private GitHub does not authorize confidential data. [WBG approved-tools guidance; migration guide]

Outputs: revised proposal/note, variable contract, contribution database/figures, survey appendix, oversight deck, code/tests and forecast appendix if gates pass. This package is not completed estimation or a remotely deployed repository.

# Appendix A. Exact variable-to-strategy map



# Appendix B. Revision record and open decisions

Retained historical-first scope, dual identities, macro–micro distinction and conditional forecasts. Strengthened estimands, units, aggregation, near-zero reporting, collinearity restrictions, provenance, diagnostics and AI governance. Official GHED retrieval identifies December 2025, not a verified March 2026 release. Ang–Liu (2001) is the verified two-author article. Unverified original references are not silently retained.

Open decisions: consumption unit; full hardship labels/provenance; country exclusions; status; fixed common-currency basis; historical vintages; approved AI/Overleaf configurations. Review is targeted, not systematic. Academic API retrieval failed with HTTP 403; primary and authoritative web sources were used.