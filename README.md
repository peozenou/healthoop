# Understanding the Drivers of Out-of-Pocket Health Spending

A reproducible global research project decomposing changes in out-of-pocket (OOP) health expenditure per capita into macroeconomic, household-resource, and health-financing drivers.

## Research objective

Changes in OOP per capita can reflect very different mechanisms: economic growth, changes in household consumption, expansion or contraction of the health-spending envelope, or shifts between pooled financing and direct household payment. This project separates those mechanisms and relates them to household financial hardship and UHC service coverage.

The project has three linked modules:

1. **Historical decomposition:** explain observed changes in OOP per capita across countries and periods.
2. **Macro-micro linkage:** examine how aggregate financing dynamics relate to survey-based financial hardship and service coverage.
3. **Forward-looking monitoring:** develop transparent nowcasts and conditional forecasts using the same accounting structure.

## Analytical framework

The project uses two complementary identities:

### Household-resource lens

```text
OOP per capita = (OOP / consumption) x (consumption / GDP) x (GDP / population)
```

This distinguishes changes in the OOP burden relative to household resources, the household-consumption share of national income, and the income-per-capita scale effect.

### Health-financing lens

```text
OOP per capita = (OOP / CHE) x (CHE / GDP) x (GDP / population)
```

This distinguishes changes in the financing mix, the size of the current health expenditure envelope, and the income-per-capita scale effect.

The preferred method is additive Logarithmic Mean Divisia Index (LMDI) decomposition. Contributions are designed to be exact and residual-free and to sum to the observed change in OOP per capita.

## Software strategy

The repository originated as a **Stata-first** project. Existing `.do` files remain the authoritative migration baseline.

**R is the preferred software going forward.** All new development, maintained production analysis, QA, visualization, modeling, and automated reporting should be implemented in R. Existing Stata workflows will be translated systematically into R and validated against the original results before the R implementation becomes authoritative.

Stata `.dta` inputs will be converted reproducibly to `.csv` for software-neutral exchange. Because CSV does not preserve Stata labels, formats, extended missing values, or storage types, each conversion should include validation and accompanying metadata where needed.

Recommended R tooling includes:

- `haven` for reading Stata files;
- `readr` for CSV import and export;
- `dplyr` and `tidyr` for data transformation;
- `ggplot2` for figures;
- `here` or `rprojroot` for portable paths;
- `renv` for dependency management;
- `testthat` for unit and accounting tests;
- Quarto or R Markdown for reproducible reports.

## Repository structure

```text
.
├── AGENTS.md       # Instructions and guardrails for contributors and coding agents
├── DATA/           # Source, intermediate, and analytical datasets, subject to access rules
├── DO/             # Legacy/reference Stata workflows
├── R/              # Preferred R scripts and reusable functions
├── FIGURES/        # Generated figures
├── OUTPUT/         # Generated tables, QA reports, and analytical outputs
├── MATERIAL/       # Research proposal, note, protocol, and supporting documentation
├── README.md
├── LICENSE
└── .gitignore
```

Not every directory may be present at repository initialization. Create directories only when their role is needed.

## Suggested R workflow

The production pipeline should follow a clear sequence:

1. **Convert and inventory source data**
   - Read each authorized `.dta` file with `haven::read_dta()`.
   - Export a versioned `.csv` with `readr::write_csv()`.
   - Preserve labels and formats in a companion metadata file where relevant.
   - Validate dimensions, keys, missingness, and selected statistics.

2. **Build the analytical spine**
   - Harmonize country codes, years, units, vintages, and observed/projected status.
   - Preserve provenance for every analytical variable.

3. **Run QA and accounting checks**
   - Reconstruct both OOP identities.
   - Calculate reconciliation wedges.
   - Investigate discrepancies in units, denominators, currencies, deflators, or source vintages.

4. **Run historical LMDI decomposition**
   - Produce annual chained contributions.
   - Aggregate to prespecified periods.
   - Generate country, regional, and income-group outputs under documented weighting rules.

5. **Link macro and micro indicators**
   - Apply a prespecified survey-year matching rule.
   - Retain survey metadata and matching distance.
   - Treat baseline models as descriptive or associational.

6. **Evaluate forecasts**
   - Use rolling or expanding windows rather than random cross-validation.
   - Compare candidate models against persistence, constant-share, trend, and AR benchmarks.
   - Report results by horizon, country group, and data quality.

## Reproducibility expectations

- Run code from the repository root using portable paths.
- Record package versions with `renv`.
- Preserve data vintages and source metadata.
- Do not modify raw inputs in place.
- Keep generated outputs separate from source data.
- Use tests for identity reconstruction, LMDI add-up, joins, conversions, and key sample restrictions.
- Document every intentional difference between R and the original Stata workflow.
- Do not commit credentials, restricted microdata, or proprietary datasets without authorization.

Detailed rules are maintained in [AGENTS.md](AGENTS.md).

## Data access and licensing

The code and original repository documentation are released under the license in [LICENSE](LICENSE). Third-party data are **not automatically covered** by that license. Data from WHO GHED, WDI, IMF WEO, World Bank internal systems, household surveys, or other providers remain subject to their respective terms, access controls, and citation requirements.

Users are responsible for obtaining authorized data and complying with applicable confidentiality, licensing, and redistribution restrictions. The repository should not contain restricted microdata, credentials, or proprietary source files unless appropriate controls and permissions are in place.

## Status

This repository is under active development. The immediate priorities are to finalize the analytical protocol, build a versioned data spine, translate and validate the Stata workflow in R, implement accounting and LMDI tests, and produce an initial cross-country proof of concept.

## Citation

A formal citation file and paper citation should be added when the research output, authorship, and release details are finalized. Until then, cite the repository title, version or commit, and access date, together with the original sources used in the analysis.
