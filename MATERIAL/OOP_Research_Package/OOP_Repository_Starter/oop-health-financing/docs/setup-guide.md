# Handheld setup: OOP research in GitHub, VS Code, Claude and Copilot

## 0. Choose the safe architecture first
This is a proposed setup, not an account action already performed.
Use a World Bank GitHub organization for the canonical code repository. Keep raw data and generated outputs in approved OneDrive/SharePoint storage outside the clone. Internal migration guidance says confidential data should not be stored in GitHub. Private visibility does not change that rule. Confirm the exact Claude, GitHub Copilot and Overleaf configurations with ITS/DECDI before using internal content. The approved-tools list is not proof that every subscription/configuration is approved.

VS Code is the intended IDE here, not Visual Studio. The package uses Python as the reference implementation and preserves existing Stata work as a replication benchmark. Do not maintain two active copies of the code. A local clone is the working copy; GitHub holds its version history.

## 1. Prepare your computer
Use the World Bank Software Center/approved installation route for Git, VS Code and Python. Internal bootcamp materials describe GitHub Desktop and VS Code setup. Obtain access to the World Bank GitHub organization and confirm repository-creation permissions. Sign in to GitHub through the approved account flow. Never paste tokens into a research prompt.

Unzip OOP_Repository_Starter.zip into a local code folder outside your data folder. Open the oop-health-financing folder in VS Code using File > Open Folder. Read README.md, AGENTS.md and docs/decisions.md. Do not open the raw dataset in an agent session before access approval.

## 2. Create the remote repository
On GitHub choose New repository, select the approved World Bank organization, name it oop-health-financing, and choose the approved visibility. Because this starter already has files, do not initialize the remote with README, license or .gitignore. Create the empty repository and copy its remote address. GitHub documents this empty-repository approach for existing code.

In VS Code open Terminal > New Terminal, inside the starter folder:
```bash
git init
git branch -M main
git status --short
```
Before staging, inspect every file. The kit contains no raw workbook. The .gitignore blocks common data/output formats, with a reviewed metadata CSV exception. It does not prevent AI tools from reading local files and is not a security boundary.

```bash
git add .
git diff --cached --stat
git diff --cached
```
If raw data, credentials or unapproved internal content appears, stop and unstage it. Do not push. Otherwise:
```bash
git commit -m "Initialize reviewed OOP research starter"
git remote add origin PASTE_APPROVED_REMOTE_ADDRESS_HERE
git push -u origin main
```
Replace the placeholder with the address copied from GitHub. Authentication may use the organization's approved browser/credential flow. Do not disable security controls to solve a sign-in error. Refresh the repository page and confirm only reviewed code/metadata is present.

Alternative GUI: after git init, GitHub Desktop can add the existing local repository. Use the approved organization when publishing. Do not create a second copy of the project.

## 3. Create the Python environment
In the VS Code terminal:
```bash
python -m venv .venv
```
Windows PowerShell:
```powershell
.\.venv\Scripts\Activate.ps1
```
macOS/Linux:
```bash
source .venv/bin/activate
```
If activation is blocked by managed policy, do not bypass it. Use the environment's Python executable directly or ask ITS. Select the .venv interpreter in VS Code. Then:
```bash
python -m pip install -r requirements.txt
python -m pytest -q
```
The five tests are algebraic fixtures, not simulated research data. The requirements use bounded version ranges, not a complete lock. After confirming the environment, record versions and produce a reviewed lock before production replication. Do not claim cross-platform replication until it is performed.

## 4. First data run: audit only
Put the workbook and output directory outside the clone in approved storage. Use real absolute paths:
```bash
python run.py --data "ABSOLUTE_PATH_TO_HFGSG_WORKBOOK" --out "ABSOLUTE_PATH_TO_APPROVED_OUTPUT_FOLDER" --audit-only
```
Read audit.json. It records the hash, dimensions, key duplicates and core coverage. No country exclusions or source status are inferred. Compare the hash with docs/source-manifest.md and resolve any changed release.

Production financing decomposition needs a steward-approved countries.txt with one wbcode per line:
```bash
python run.py --data "ABSOLUTE_PATH_TO_HFGSG_WORKBOOK" --out "ABSOLUTE_PATH_TO_APPROVED_OUTPUT_FOLDER" --countries "ABSOLUTE_PATH_TO_COUNTRIES_TXT" --decompose
```
This produces financing-annual.csv outside the clone. It implements the positive-endpoint financing lens only. The household-resource lens, survey linkage, regressions, forecasting and figures are not implemented. Consumption units, survey provenance, status and country exclusions remain decision gates.

## 5. Onboard AI assistants
Use only approved installations/accounts. Claude Code project memory is CLAUDE.md; shared project rules are AGENTS.md. Copilot project instructions are .github/copilot-instructions.md. Current VS Code supports project skills under .claude/skills, which Claude also uses. Confirm loaded files in the active harness; discovery does not guarantee invocation.

In Claude, inspect /context for memory files. In VS Code use Chat: Open Customizations and the Skills tab. If your installed version differs, use the supported location shown by its official documentation. Do not duplicate skill copies with divergent instructions.

Prepared skills:
- data-contract-audit: units, labels, source status and provenance.
- lmdi-review: identities, closure, zero handling and aggregation.
- survey-linkage-review: survey comparability and association models.
- forecast-origin-audit: chronology, vintages and calibration.
- policy-claims-review: evidence and interpretation boundaries.

Start with a code-only task:
> Read AGENTS.md, docs/decisions.md and docs/code-status.md. Explain the current pipeline and its unimplemented modules. Do not access external data, edit files, install packages or use the network. Identify the next bounded task and its acceptance tests.

Then a bounded patch:
> Use lmdi-review. Add a test for baseline-percent closure. Change only tests/test_decomposition.py. Explain the patch and run the tests. Do not change estimands or push.

Claude can propose a patch; Copilot can independently review the diff, or vice versa. Neither is a substitute for human review. Do not let both edit the same files simultaneously. Memory files and instructions are context, not enforced access controls.

## 6. First research issues and review rhythm
Create issues using the prepared template:
1. Confirm source vintage, country list and actual/estimate/projection status.
2. Resolve consumption_lcu_ghed unit and missing/truncated labels.
3. Reproduce February 2026 Stata output and reconcile aggregation.
4. Implement household-resource lens with closure tests after unit approval.
5. Retrieve hardship survey provenance and comparable rounds.
6. Implement separate association models and inference diagnostics.
7. Evaluate forecasts only after historical/survey gates close.

For each task create a branch:
```bash
git switch -c task/metadata-audit
```
Review changes, run tests, commit and push the branch. Open a pull request and use the prepared checklist. A human approves merge. Configure branch protection/required review where your plan and organization permit; do not assume it is enabled.

At each oversight session review docs/session-checklist.md. Record approved research decisions with evidence, approver and date in docs/decisions.md. End sessions by updating docs/session-handoff.md with completed work, blockers and the next bounded task. Do not store secrets or raw household data in memory files.

## 7. Word and Overleaf
Word and LaTeX contain the same substantive protocol. The Overleaf ZIP has main.tex and a README and compiles with pdfLaTeX. Upload only after confirming workspace approval for the document classification. It contains no raw data. Do not place the master workbook in Overleaf. Keep a single authoritative text revision and synchronize Word/LaTeX deliberately.

## 8. Common problems
- Permission denied: confirm World Bank organization membership/repository permissions; do not switch to an unapproved personal repository.
- Module not found: select the correct .venv interpreter and install reviewed requirements.
- Data/output path inside clone: move them to approved external storage; run.py deliberately rejects these paths.
- Duplicate keys or invalid inputs: stop, inspect source metadata and document a reversible decision.
- Skills not loaded: inspect active harness/version and supported locations; manually invoke the skill where supported.
- Unexpected data staged: unstage before committing; if already pushed, stop and follow the organization's incident/remediation process rather than assuming deletion erases history.

## Sources
Internal: D00-03-Migrating an Existing Project to GitHub; D00-05-Set Up VS Code on Your Computer; D01-02-Onboarding AI Agents: Memory Files; Setup Claude Code on VSCode; Information Protection - WBG Approved Tools.
Official external documentation retrieved October 7, 2026:
- GitHub: Creating a new repository.
- Microsoft VS Code: Use custom instructions; Use Agent Skills.
- Anthropic Claude Code: How Claude remembers your project; Extend Claude with skills.
The setup choices above are recommendations, not a statement that your account or device is already configured.

Official source addresses for reference:
https://docs.github.com/en/repositories/creating-and-managing-repositories/creating-a-new-repository
https://code.visualstudio.com/docs/agent-customization/custom-instructions
https://code.visualstudio.com/docs/agent-customization/agent-skills
https://code.claude.com/docs/en/memory
https://code.claude.com/docs/en/skills
