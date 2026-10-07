# OOP health financing research
Status: revised protocol and starter implementation, not completed estimation.
Read docs/setup-guide.md, docs/research-design.md and docs/decisions.md first.
Keep data and generated outputs outside this clone in approved storage.

## Commands
Create a Python virtual environment, install requirements.txt, then:
```bash
python -m pytest -q
python run.py --data /approved/path/hfgsg-master.xlsx --out /approved/path/oop-output --audit-only
```
Production decomposition requires an approved country list and explicit approval:
```bash
python run.py --data /approved/path/hfgsg-master.xlsx --out /approved/path/oop-output --countries /approved/path/countries.txt --decompose
```
The country list contains one approved wbcode per line. No inferred exclusions.
The financing lens is implemented. The resource lens, survey linkage, regression,
forecasting and figures remain gated implementation tasks. Do not claim these ran.
