"""Read external HFGSG workbook; audit and optionally decompose financing lens."""
import argparse, csv, hashlib, json, math
from pathlib import Path
import openpyxl
from src.decomposition import financing_factors, lmdi

p=argparse.ArgumentParser()
p.add_argument("--data",required=True);p.add_argument("--out",required=True)
p.add_argument("--countries");p.add_argument("--audit-only",action="store_true")
p.add_argument("--decompose",action="store_true")
a=p.parse_args()
if a.audit_only and a.decompose: raise SystemExit("Choose audit-only or decompose, not both")
root=Path(__file__).resolve().parent
out=Path(a.out).resolve();data=Path(a.data).resolve()
if out == root or root in out.parents or data == root or root in data.parents:
    raise SystemExit("Data and outputs must be outside the code clone")
if a.decompose and not a.countries:
    raise SystemExit("An approved country list is required")
out.mkdir(parents=True,exist_ok=True)
w=openpyxl.load_workbook(data,read_only=True,data_only=True)
it=w["Data"].values;head=next(it)
keys=["wbcode","year","oop_lcu","che_lcu","ngdp_lcu_ghed","pop_ghed","gdp_deflator_ghed"]
idx={k:head.index(k) for k in keys};seen=set();dups=0;rows=[];coverage={k:0 for k in keys}
for row in it:
    d={k:row[i] for k,i in idx.items()};key=(d["wbcode"],d["year"])
    dups+=key in seen;seen.add(key)
    for k in keys: coverage[k]+=d[k] is not None
    if d["year"] is not None and 2000 <= d["year"] <= 2023: rows.append(d)
report={"sha256":hashlib.sha256(data.read_bytes()).hexdigest(),"rows":len(seen),
        "columns":len(head),"duplicate_keys":dups,"coverage":coverage,
        "status":"audit only; no inferred country exclusions or source status"}
(out/"audit.json").write_text(json.dumps(report,indent=2))
if dups: raise SystemExit("Duplicate keys require review")
if a.decompose:
    allowed=set(Path(a.countries).read_text().splitlines());last={};result=[];excluded=0
    for d in sorted(rows,key=lambda d:(d["wbcode"],d["year"])):
        if d["wbcode"] not in allowed: continue
        try: f=financing_factors(*(float(d[k]) for k in keys[2:]))
        except (ValueError,TypeError): excluded+=1;last.pop(d["wbcode"],None);continue
        prev=last.get(d["wbcode"])
        if prev and d["year"]==prev[0]+1:
            z=lmdi(prev[1],f)
            result.append([d["wbcode"],d["year"],z["q0"],z["q1"],*z["contributions"],*z["log_contributions"],z["residual"]])
        last[d["wbcode"]]=(d["year"],f)
    with (out/"financing-annual.csv").open("w",newline="") as fh:
        wr=csv.writer(fh);wr.writerow(["wbcode","year","q0","q1","mix_level","intensity_level","resource_level","mix_log","intensity_log","resource_log","residual"]);wr.writerows(result)
    report.update({"status":"financing decomposition; not publication cleared","annual_pairs":len(result),"invalid_or_missing_rows":excluded})
    (out/"audit.json").write_text(json.dumps(report,indent=2))
print(json.dumps(report,indent=2))
