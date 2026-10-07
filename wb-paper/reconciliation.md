# Results Evidence Reconciliation

Date: 2026-10-07. Scope: conflicts affecting the selected Results outline. No source document, figure, table, or analytical data has been changed.

## Meaning of resolution
Documentary resolution identifies a value consistently supported within the supplied manuscript. It is not independent replication of the estimates, a validation of the hypothesis tests, or proof that a table is the latest result. On 2026-10-07, the author chose option A, adopting the four internally corroborated count corrections for this draft while retaining the remaining holds.

## Findings
| Issue | Documentary evidence | Conclusion for author decision |
|---|---|---|
| Analyzed rounds: prose says 20 | Table 4 and Table 5 give country counts 4, 5, 3, 4, 3; Annex Table 1 marks the same analyzed rounds; Annex Table 3 lists the same round-specific estimates. Their sum is 19. | Adopted: 19 analyzed country-rounds for this draft. This does not describe every round collected in the full surveys. |
| Independent-cross-section population-mean differences: prose says 7 of 19 | Table 5 total is 8; country counts 1, 0, 3, 2, 2 sum to 8. The CSV transcribes the same table. | Adopted: 8 of 19 as the internally consistent Table 5 count; underlying tests remain unverified. |
| Pooled-cross-section population-mean differences: prose says 3 of 100 | Table 6 total is 1; country counts 1, 0, 0, 0, 0 sum to 1. Annex Table 7 repeats 1 for its 20-draw-per-country block. | Adopted: 1 of 100 for that block, not for every simulation size. |
| Pooled-cross-section drug-share differences: prose says 9 | Table 6 total is 11; country counts 0, 0, 1, 6, 4 sum to 11. Annex Table 7 repeats 11 for the matching block. | Adopted: 11 of 100 for that block; do not conflate it with spenders-only drug-share comparisons. |
| Simulation denominators are ambiguous | Annex Table 7 has 20, 100, 500, and 1,000 draws per country, corresponding to 100, 500, 2,500, and 5,000 comparisons across the five countries. Table 6 matches the first block. | State which block is being reported. Table 6 is not a summary of 1,000 total comparisons or of all simulation settings combined. |
| Figure 4, Annex Table 6, and prose spending magnitudes disagree | Figure and annex agree on frequent-spender total OOP exceeding rare-spender total OOP within each country, but their numerical magnitudes differ. The prose's quoted range is not reconciled by either. | Directional description only, pending confirmation of figure/table vintage, units, averaging, annualization, weighting, and spender definitions. No numerical substitution recommended. |
| Error summaries differ and lack adequate definitions | Main tables, prose, and annex summaries report differing RMSE/MAE/MAPE values. The manuscript calls the panel a benchmark; it is not an observed full-year total. | Do not select one version as validated accuracy. Calculation inputs, aggregation rules, scaling, and benchmark denominators are required. |
| Table 4/Annex Table 3 CV interpretation | All 29 numeric estimate rows in Annex Table 3 match SE/mean within 0.006 of the displayed CV. For Burkina's panel estimate, 1.73 / 36.05 is approximately 0.048, displayed as 0.05. | Numerical evidence supports interpreting the column as relative SE, subject to confirming the estimator definition. Do not describe these values as household expenditure dispersion or silently relabel the source table. |

All counts above are copied from the supplied tables or explicitly summed from their country rows; no estimated p-values are recomputed.

## Grounding
- [Manuscript methods and Results](../MATERIAL/HFCS-Health_OOP_machine-readable/hfcs_machine_readable/document.md#L242).
- [Table 4 extraction](../MATERIAL/HFCS-Health_OOP_machine-readable/hfcs_machine_readable/tables/table_03.csv#L1).
- [Table 5 extraction](../MATERIAL/HFCS-Health_OOP_machine-readable/hfcs_machine_readable/tables/table_05.csv#L1).
- [Table 6 extraction](../MATERIAL/HFCS-Health_OOP_machine-readable/hfcs_machine_readable/tables/table_06.csv#L1).
- [Annex Table 1 extraction](../MATERIAL/HFCS-Health_OOP_machine-readable/hfcs_machine_readable/tables/table_07.csv#L1).
- [Annex Table 3 extraction](../MATERIAL/HFCS-Health_OOP_machine-readable/hfcs_machine_readable/tables/table_09.csv#L1).
- [Figure 4](../MATERIAL/HFCS-Health_OOP_machine-readable/hfcs_machine_readable/media/image7.png).
- [Annex Table 6 extraction](../MATERIAL/HFCS-Health_OOP_machine-readable/hfcs_machine_readable/tables/table_14.csv#L1).
- [Annex Table 7 extraction](../MATERIAL/HFCS-Health_OOP_machine-readable/hfcs_machine_readable/tables/table_15.csv#L1).
- Export provenance: the README and metadata identify these representations as exports of the same Word draft, modified on 2025-01-31. JSON, Markdown, and CSV agreement is therefore transcription corroboration, not independent empirical corroboration.
- The existing presentation production record identifies a separate conference-PDF source and says values were not re-estimated. It is not a replication source and has not been substituted for the manuscript tables.

## Remaining decisions and inputs
1. The author has accepted the four internally consistent count corrections for this manuscript vintage. Use them in working Results materials, but revisit them if newer verified outputs supersede this draft.
2. Supply the output or calculation definitions behind error metrics and the CV label before quantitative interpretation of them.
3. Confirm which spending-category figure or table is current and how its means are defined. Until then, keep only the concordant direction and flag magnitudes.
4. Confirm population versus spender denominators, recall windows, and whether drug shares are ratios of aggregate spending or averages of household shares.
5. Keep seasonality, annual accuracy, and policy-impact claims bounded by the available descriptive evidence. The author has now supplied headline positioning; its evidence-qualified wording remains a human choice.

## Headline evidence check
- Author seed supplied on 2026-10-07: frequent spenders spend more on average and represent a small population group accounting for a much larger share of OOP.
- [Table 3 extraction](../MATERIAL/HFCS-Health_OOP_machine-readable/hfcs_machine_readable/tables/table_02.csv#L1) reports frequent-spender population shares of 2.5%, 9.6%, 1.7%, 54.9%, and 4.0% in Burkina Faso, Ethiopia, Malawi, Nigeria, and Uganda. Nigeria cannot be described as a small population group under these reported figures.
- Average-OOP rows in Table 3 support the frequent-above-rare direction in all countries, but their magnitudes differ from Figure 4 and Annex Table 6. This adds a source-vintage/definition discrepancy rather than resolving it.
- Frequent spenders' contribution to total OOP is not verified by these comparisons alone. Do not combine population shares with incompatible group means or infer expenditure per episode. An explicit compatible spending-share result or calculation definition is required.
- The author chose tightening A on 2026-10-07: retain the concentration focus with the unverified share claim held and the Nigeria exception explicit. The evidence-bounded alternative was not selected. The Results proposal therefore carries an adjacent author flag; this choice is not empirical verification of the spending share.

## Status
Documentary checks passed; the author selected A on 2026-10-07. Adopted counts are reflected in the working outline and profile. The source manuscript, tables, figures, and analytical data remain unchanged. Other analytical and definitional holds remain active.

## Validation
- Structured CSV parsing used explicit headers to handle blank and duplicated export labels; no source writes performed.
- Country counts in Table 5 sum to 19 rounds; Annex Table 1 has 19 starred rounds; Annex Table 3 has 19 round-specific estimates.
- Country-row significance sums are 8 (Table 5 population means), 1 (Table 6 population means), and 11 (Table 6 drug shares), matching their totals.
- Annex Table 7's 20-draw block agrees with Table 6's totals. Each simulation block's comparison denominator equals draws per country multiplied by five countries.
- All 29 numeric Annex Table 3 estimates have reported CV within 0.006 of SE/mean, a tolerance allowing displayed two-decimal rounding. This is a numerical consistency check, not recovery of the code's actual variable definition.
- Underlying significance tests, error calculations, survey weights, and figure data have not been independently reproduced. The author's decision settles the four count discrepancies for this draft's working materials only; it does not independently validate the empirical analysis.