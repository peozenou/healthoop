# AGENTS.md

## 1. Project description

This repository supports a global research project on the drivers of out-of-pocket (OOP) health spending. The project asks a simple but policy-critical question: when OOP per capita rises or falls, what mechanisms are actually driving that change?

The central idea is that aggregate OOP per capita can change for very different reasons:
- higher income or household consumption;
- a larger share of national income flowing to household spending;
- a larger health-spending envelope;
- a greater reliance on direct household payment within the health financing mix.

These mechanisms have different policy implications. A rise in OOP may reflect economic growth and improved access, or it may reflect greater financial burden and worse protection. Likewise, a decline in OOP may signal improved pooling or may simply reflect lower service use and unmet need.

The project is explicitly organized around two complementary accounting identities:
- Household-resource decomposition: OOP per capita = (OOP / consumption) x (consumption / GDP) x (GDP / population)
- Health-financing decomposition: OOP per capita = (OOP / current health expenditure) x (CHE / GDP) x (GDP / population)

The empirical strategy is additive LMDI decomposition, which yields exact, residual-free contributions to observed changes in OOP per capita. The historical decomposition is the core contribution; nowcasts and conditional forecasts are secondary extensions built around the same identities.

The project is also intended to bridge aggregate financing data with household financial hardship and UHC coverage indicators. The broader policy objective is to connect macro-level health-financing dynamics to the distributional reality captured in household survey data and WHO-World Bank UHC monitoring.

This project is strongly aligned with the World Bank Health Financing GSG Master Dataset, WHO Global Health Expenditure Database (GHED), IMF World Economic Outlook (WEO), and World Development Indicators (WDI), along with financial-protection and service-coverage measures.

## 2. Folder structure

At the repository root, the project is organized as follows:

- DATA/
  - Country-year and cross-country datasets used for decomposition and panel analysis.
  - Includes master panel data, focused OOP-consumption panels, and country-level delta files.

- DO/
  - Stata do-files used to construct analysis datasets, run decomposition logic, and generate figures.
  - This is the primary script location for empirical work.

- FIGURES/
  - Generated charts and visual diagnostics for OOP, consumption, and country-level patterns.

- MATERIAL/
  - Research proposal and note PDFs that define the conceptual framework, research questions, and analytical design.

- .gitignore
  - Standard ignore file for local environment artifacts.

The project is data-heavy and script-driven: project outputs are generated from raw or cleaned datasets and reproducible scripts rather than from ad hoc spreadsheets.

## 3. Data descriptions

The project relies on a multi-source health-financing panel, with harmonized country-year variables at the center of the analysis.

### 3.1 DATA/master.csv
- The main broad panel dataset.
- Country-year observations with a very large set of macro, health-financing, demographic, and welfare indicators.
- Key variables include country identifiers, region and income group, GDP, household consumption, health spending, and financing structure.
- It is the master analytical spine for country-year comparison and panel work.

### 3.2 DATA/OOP-C-panel.csv
- A focused panel built for OOP-consumption analysis.
- Contains variables linked to the aggregate OOP burden relative to household consumption and GDP.
- Important fields include:
  - wbcode, wbname, year
  - cooppc_lcu: OOP per capita in constant local currency
  - cconspc_lcu: real household consumption per capita
  - oopcons: OOP as a percentage of consumption
  - consumptiongdp: household consumption as a share of GDP
  - oopche: OOP as a share of current health expenditure
  - chegdp: current health expenditure as a share of GDP
  - income, wbregion, fragile, region_lmi

### 3.3 DATA/Delta-OOP-CountryLevel.csv
- Country-level decomposition output file.
- Contains annualized changes and decomposition contributions at the country level.
- Relevant fields include:
  - d_OOP: change in OOP per capita
  - d_CONS: change in household consumption per capita
  - d_GGE, d_PHE, d_OOP etc. as decomposition or accounting wedges
  - sh1_oopsh, sh1_consh, sh1_gdpsh, sh2_phegge, sh2_ggegdp, sh2_gdpsh
- This file is designed to summarize how different components explain OOP changes across countries.

### 3.4 Stata master dataset referenced in DO scripts
The .do files reference a Stata master file such as:
- hfgsg-master-apr-2023.dta
- hfgsg-master-oct-2025.dta
- hfgsg-master-dec-2025.dta

These are used to construct the analytical dataset, including variables such as:
- cooppc_usd, cooppc_lcu
- oopcons1, oopcons2
- consumptiongdp
- consumptnpc_lcu23, consumptnpc_usd23
- cgdpc_lcu23_imf, cgdpc_lcu_ghed
- oopche, chegdp
- wbname, wbregion, income, fragile

The Stata scripts also check for data quality issues and outliers, including explicit treatment of extreme values (for example, an outlier case such as Turkmenistan that is flagged and investigated before use).

## 4. Software preferences

This project is primarily a Stata-first repository. The preferred software workflow is:

- Use Stata .do files in DO/ for data work, transformations, panel construction, and figure generation.
- Keep dataset definitions explicit and reproducible; do not modify raw source data directly.
- Prefer versioned scripts and output files over manual editing.
- Treat CSV files as transparent exchange formats for panel data and decomposition outputs.
- If Python is used for QA or ancillary processing, it should function as a support tool, not as a second source of truth for the analytical definitions.

The repository clearly prioritizes reproducibility, metadata tracking, and transparent accounting checks over ad hoc analysis.

## 5. Research design

The research design is centered on exact decomposition of OOP spending per capita. The project has three linked ambitions:

### 5.1 Historical decomposition
The historical analysis decomposes changes in OOP per capita into drivers from:
- household-resource pressure (OOP / consumption, consumption / GDP, GDP / population)
- health-financing mix (OOP / CHE, CHE / GDP, GDP / population)

The preferred method is additive Logarithmic Mean Divisia Index (LMDI) decomposition.

Why LMDI:
- exact interpretation of contributions;
- residual-free decomposition;
- suitable for policy communication;
- consistent with accounting identities;
- usable for country-year, period, and regional analysis.

### 5.2 Country typology and comparative analysis
The database is used to compare trajectories by:
- income group;
- region;
- fragility status;
- financing regime;
- period (including pandemic and post-pandemic adjustment).

The project is designed to identify patterns such as:
- growth-driven OOP increases;
- health-sector-expansion-driven OOP increases;
- household-resource-driven burden increases;
- financing-mix-driven deterioration.

### 5.3 Microdata linkage and financial protection
The research is not limited to aggregate health-account analysis. It explicitly links aggregate decomposition results to household financial-protection outcomes and UHC service coverage.

This step is critical because:
- aggregate OOP and household hardship are not the same thing;
- low OOP can coexist with unmet need or poor financial protection;
- poor households may bear a disproportionate burden even when national averages look manageable.

The goal is to connect aggregate financing dynamics to microdata-based indicators of:
- impoverishment;
- catastrophic spending;
- large health payments;
- service coverage and access.

### 5.4 Nowcasting and forecasting
Forecasting is intentionally secondary to decomposition, but the same accounting structure is used to generate transparent nowcasts and conditional forecasts when expenditure data are delayed.

Two pathways are relevant:
- household-resource pathway: forecast OOP / consumption and consumption per capita;
- health-financing pathway: forecast OOP / CHE and CHE / GDP.

These forecasts should be compared against simple benchmarks and evaluated with standard forecast metrics, especially when real-time data releases are lagged.

## 6. Rules

These rules should govern all work in this repository:

- Preserve the distinction between raw data and derived outputs.
- Treat the decomposition identities as exact accounting constraints; do not allow residuals or ad hoc adjustments to hide inconsistencies.
- Keep all variable definitions stable and explicit. Do not silently rename or redefine critical indicators.
- Preserve source metadata, data vintages, and provenance. Versioning matters because GHED, WDI, and WEO inputs are revised over time.
- Flag missingness, revisions, and outliers before publishing results. If a country-year is anomalous, document the reason and the treatment.
- Do not interpret decomposition results as causal estimates by default. They are descriptive attributions, not causal identification.
- Link aggregate findings back to household welfare and UHC concepts when discussing policy meaning.
- Use the project’s data structures and Stata workflows as the authoritative baseline for analysis.
- Keep outputs reproducible and auditable. Scripts, dataset construction, and figures should be traceable.
- Use AI-assistance only to speed metadata reconciliation, QA, code review, and documentation; human review remains responsible for interpretation and final validation.
- The project should prioritize clear policy interpretation over purely mechanical aggregate trends.

In short: this project is a transparent, reproducible decomposition of OOP health spending that explains not just whether OOP changed, but why. The repository should be treated as a policy-analysis and methods package rather than a generic data dump.
