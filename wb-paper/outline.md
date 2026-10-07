# Outline - Do We Need More Frequent Data to Measure Health Out-of-Pocket Expenditures?
<!-- Variant B, spending-pattern-first, chosen by the author on 2026-10-07. Edit freely. -->

This outline covers Results only. The author chose headline A with a concentration evidence hold; a separate provisional prose proposal is saved in [wb-paper/results-draft.md](results-draft.md). Follow profile.md and all three guides in guides/. The source manuscript remains unchanged.

## Writing order
1. Results - assemble evidence bullets in the selected spending-pattern-first order below. Keep source conflicts visible rather than selecting a preferred value.
2. Results - resolve or explicitly flag disputed magnitudes, denominators, observation windows, and comparison statistics before using them in prose. This writing step does not authorize new analysis or changes to source outputs.
3. Results - headline A and claim-first opening A are chosen. The separate prose proposal retains the Nigeria exception and the unverified concentration claim with its evidence flag. The population-pattern-first opening was not selected.

No other manuscript section is included in this writing pass.

## Sections
### Results [status: ai-draft]
- Job: organize evidence on observed spending patterns before comparing annualization approaches and their measurement implications.
- Carries: evidence-base and measurement-method contribution types; the author's policy-relevance claim informs the interpretation but does not establish a policy impact. Headline A remains the working finding, with the Nigeria exception and concentration evidence hold intact.
- Uses: manuscript Table 4 (table_03.csv), Tables 5-6 (table_05.csv and table_06.csv), Figure 4 (media/image7.png), and Annex Table 6 (table_14.csv, as transcribed in document.md).

#### Paragraph 1: Spending incidence
- Job: contrast positive-spending shares across the panel, single-round, and pooled cross-sectional approaches.
- Evidence: Table 4, spending-incidence rows by country and approach.
- Interpretation: distinguish observing any spending over multiple recall windows from observing spending in one recall window. Do not describe the contrast as a change in underlying spending incidence caused by survey frequency.
- Hold: confirm observation windows, samples, weights, and the meaning of the incidence denominator before comparing magnitudes.

#### Paragraph 2: Frequent versus rare spenders
- Job: describe spending differences between frequent and rare spenders without inferring their causes.
- Evidence: Figure 4 and Annex Table 6; reference the existing spending-category definitions rather than inventing new thresholds.
- Interpretation: distinguish spending frequency from spending amounts; avoid inferring chronic disease, financial hardship, or a share of national spending from this comparison alone.
- Hold: [AUTHOR: reconcile Figure 4, Annex Table 6, and Results prose; confirm units, annualization, averaging, and denominators before using specific magnitudes.]

#### Paragraph 3: Spending composition
- Job: examine which service categories account for spending across countries and spender groups.
- Evidence: Figure 4 and Annex Table 6 for service categories; Table 4 for drug shares by estimation approach.
- Interpretation: keep expenditure levels distinct from expenditure shares and identify the relevant population or spender group.
- Hold: [AUTHOR: reconcile the figure and annex values before quantifying service composition; do not combine differently defined estimates.]

#### Paragraph 4: Annualization comparisons
- Job: compare population-wide estimates first, then spenders-only estimates, using the panel as a benchmark.
- Evidence: Table 4 for country-level estimates; Tables 5-6 for comparisons of independent and pooled cross-sections with the panel benchmark.
- Interpretation: distinguish agreement in population means from agreement in conditional means. Non-rejection is not equivalence, and benchmark disagreement is not proof of error relative to annual truth.
- Adopted counts: 19 analyzed country-rounds; 8/19 significant population-mean comparisons for independent cross-sections; 1/100 population-mean and 11/100 drug-share comparisons for pooled cross-sections. The pooled summary uses 20 draws per country.
- Hold: [AUTHOR: verify inference procedures, error summaries, and spender denominators before definitive numerical interpretation.]

#### Paragraph 5: Measurement implications
- Job: connect the preceding comparisons to the information retained or lost under different survey designs.
- Evidence: only the verified findings in the preceding paragraphs; no new estimate or external citation is introduced here.
- Interpretation: distinguish estimating population expenditure from characterizing recurring spending. Keep implications relevant to policymakers and researchers in developing countries without claiming demonstrated improvements in financial protection or an optimal interview frequency.
- Hold: retain the concentration evidence flag in the chosen headline; round variation alone does not establish seasonality.

## Evidence sources
Paths below are relative to this outline. Exhibit numbers follow the manuscript, not the extraction filenames.
- [Manuscript Results](../MATERIAL/HFCS-Health_OOP_machine-readable/hfcs_machine_readable/document.md#L280).
- [Table 4 extraction](../MATERIAL/HFCS-Health_OOP_machine-readable/hfcs_machine_readable/tables/table_03.csv#L1).
- [Table 5 extraction](../MATERIAL/HFCS-Health_OOP_machine-readable/hfcs_machine_readable/tables/table_05.csv#L1).
- [Table 6 extraction](../MATERIAL/HFCS-Health_OOP_machine-readable/hfcs_machine_readable/tables/table_06.csv#L1).
- [Figure 4](../MATERIAL/HFCS-Health_OOP_machine-readable/hfcs_machine_readable/media/image7.png).
- [Annex Table 6 in the manuscript](../MATERIAL/HFCS-Health_OOP_machine-readable/hfcs_machine_readable/document.md#L608).

## Unresolved checks
- Documentary checks and adopted count corrections are recorded in [wb-paper/reconciliation.md](reconciliation.md). The author selected A on 2026-10-07; empirical tests and source vintages remain unverified.
- Main finding: the author chose tightened variant A on 2026-10-07. Table 3 supports the Nigeria exception; the share of total OOP attributable to frequent spenders remains unverified and explicitly flagged in prose.
- Specific novelty and why now remain unspecified; do not generate them for the author.
- Original round-total and comparison-count discrepancies are resolved for working materials by the author's adoption of internally corroborated counts; the source manuscript retains its original text.
- Error summaries and their calculation definitions require verification; do not interpret reported RMSE or MAPE values as established accuracy measures.
- Values labeled CV in Annex Table 3 numerically match SE/mean. Do not interpret them as household expenditure SD/mean without the estimator definition.
- Figure 4, Annex Table 6, and Results prose disagree on spending magnitudes.
- Identify population versus spender denominators and observation windows throughout.
- Do not attribute round differences solely to seasonality or treat panel-based annualization as verified annual truth.

## Next decision
The provisional prose proposal follows the selected order, headline A, and claim-first opening A. Next, the author can substantively edit the prose or supply evidence to resolve the remaining holds. Prior decisions are recorded in log.md; the bullets remain an editable record of the argument. Choosing the opening does not remove its concentration evidence hold.

## Evidence bullets
Prepared on 2026-10-07 after the author's instruction to proceed. These are proposal-stage evidence and interpretation notes, not a settled headline or manuscript prose. Reported values are transcribed from supplied outputs; transcription checks do not validate the underlying analysis.

### Paragraph 1: Spending incidence
- Evidence: Table 4 reports a higher positive-spending share for the panel than for either cross-sectional approach in every country. For Burkina Faso, the reported shares are 64% (panel), 30% (single-round), and 34% (pooled); for Malawi, they are 44%, 28%, and 24%, respectively. <!-- Source: MATERIAL/HFCS-Health_OOP_machine-readable/hfcs_machine_readable/tables/table_03.csv; % of HH with OOP>0 rows, Burkina and Malawi columns. -->
- Interpretation: repeated observations can record households whose positive spending falls outside a single observed recall window. This is a difference in the measurement window, not evidence that interviewing more often causes households to spend.
- Connection: incidence alone does not distinguish a household spending once from one spending repeatedly; the next paragraph addresses that distinction.
- Hold: [AUTHOR: confirm incidence definitions, recall windows, sample comparability, and weights; do not present these shares as a common full-year incidence measure.]

### Paragraph 2: Frequent versus rare spenders
- Evidence: Figure 4 and Annex Table 6 both show higher average total OOP for frequent than rare spenders in each country. This directional agreement does not reconcile the different magnitudes. <!-- Sources: MATERIAL/HFCS-Health_OOP_machine-readable/hfcs_machine_readable/media/image7.png; tables/table_14.csv, Total OOP rows and Rare Spender/Frequent Spender columns. -->
- Headline check: Table 3 reports frequent-spender population shares of 2.5%, 9.6%, 1.7%, 54.9%, and 4.0% in Burkina Faso, Ethiopia, Malawi, Nigeria, and Uganda, respectively. Its average-OOP rows also show frequent above rare spenders in each country, but with different magnitudes from the other exhibits. Nigeria is an exception to the small-population-group description; do not derive shares of total expenditure from incompatible measures. <!-- Source: MATERIAL/HFCS-Health_OOP_machine-readable/hfcs_machine_readable/tables/table_02.csv; All population (%) and Average of OOP rows. -->
- Interpretation: describe frequency and average spending separately. This comparison does not by itself establish larger spending per episode, the share of total spending attributable to either group, chronic disease, or financial hardship.
- Connection: the service breakdown can describe how the two groups' spending is composed, subject to resolving the source discrepancies.
- Hold: [AUTHOR: reconcile the figure, annex, and Results prose; confirm whether the averages include zero-spending rounds, how they are annualized, and which household/population weights and spender definitions apply.]

### Paragraph 3: Spending composition
- Evidence: Table 4 reports panel drug shares of 85.56% in Burkina Faso, 43.37% in Ethiopia, 28.10% in Malawi, 38.32% in Nigeria, and 63.33% in Uganda. These are reported shares, not expenditure levels or effects of survey design. <!-- Source: MATERIAL/HFCS-Health_OOP_machine-readable/hfcs_machine_readable/tables/table_03.csv, panel OOP drug share row; percentages follow the manuscript's share interpretation. -->
- Evidence: use Figure 4 and Annex Table 6 to compare drug, inpatient, outpatient, and other expenditure for rare and frequent spenders, but do not transfer their magnitudes or category shares into prose until reconciled. <!-- Sources: MATERIAL/HFCS-Health_OOP_machine-readable/hfcs_machine_readable/media/image7.png; tables/table_14.csv, service-category rows. -->
- Interpretation: distinguish a share of aggregate expenditure from an average household share and identify which definition each exhibit uses. Higher drug spending need not mean a higher drug share when total spending also differs.
- Hold: [AUTHOR: confirm the drug-share estimator and denominator; reconcile the service-category figure and annex before quantifying group-specific composition.]

### Paragraph 4: Annualization comparisons
- Evidence, population means: Table 4 reports panel and pooled estimates of 36.05 and 36.49 in Burkina Faso, and 16.15 and 17.18 in Malawi, in annualized per-capita 2017 PPP terms. These paired estimates are descriptive examples, not an equivalence test or verification of annual accuracy. <!-- Source: MATERIAL/HFCS-Health_OOP_machine-readable/hfcs_machine_readable/tables/table_03.csv, panel and pooled Average of OOP per capita rows; Burkina and Malawi columns. Units: manuscript Table 4 note. -->
- Adopted evidence: the author accepted 19 analyzed country-rounds, significant population-mean differences in 8 of 19 independent-cross-section comparisons, and pooled differences in 1 of 100 population-mean comparisons and 11 of 100 drug-share comparisons. The pooled denominator is 20 draws per country across five countries. Country-row sums and the matching annex block corroborate these counts; they do not replicate the tests. <!-- Sources: MATERIAL/HFCS-Health_OOP_machine-readable/hfcs_machine_readable/tables/table_05.csv and table_06.csv, country and Total rows; table_07.csv, starred rounds; table_09.csv, round-specific estimates; table_15.csv, 20-draw block. Human decision: option A on 2026-10-07; original prose discrepancies retained in reconciliation.md. -->
- Evidence, spenders-only means: Tables 5 and 6 report significant differences in all 19 and all 100 comparisons, respectively, consistent with the corresponding prose. Check whether these conditional means refer to comparable spender populations before interpreting their contrast with the population means. <!-- Sources: MATERIAL/HFCS-Health_OOP_machine-readable/hfcs_machine_readable/tables/table_05.csv and table_06.csv, Total rows, OOP per capita (spenders only) columns; document.md, corresponding comparison paragraphs. -->
- Hold: [AUTHOR: verify inference procedures and error summaries, including RMSE/MAPE definitions, units, weighting, and benchmark denominators. Non-rejection does not establish equivalence; statistically significant benchmark differences do not establish error relative to annual truth.]

### Paragraph 5: Measurement implications
- Evidence connection: the preceding incidence and frequency comparisons distinguish observing any positive spending from characterizing recurring spending; the annualization comparisons separately address population-wide and spender-conditional estimates. This is a map of the reported comparisons, not the author's headline finding.
- Interpretation: cross-sectional observations distributed across rounds and repeated household observations answer different questions. The former can support comparisons of population averages over sampled periods; only repeated observations of the same households identify their recurrence across those observed windows. Neither design alone establishes complete annual expenditure here.
- Policy boundary: connect verified differences to what policymakers and researchers can learn about expenditure measurement. Do not claim that higher-frequency measurement has demonstrated improvements in financial protection, identifies an optimal interview schedule, or explains round variation through seasonality.
- Positioning dependency: the author chose headline A, distinguishing Nigeria's population share and retaining the unverified concentration claim with an explicit hold. The separate confirmed claim, "This paper provides new evidence that higher frequency measurement of health out-of-pocket payment matters for policy," remains unchanged. Neither author choice verifies the concentration claim.