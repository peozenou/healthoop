---
name: data-contract-audit
description: Audit HFGSG variables, units and provenance before any extraction or model change.
---
# data-contract-audit
Read metadata/variable-strategy-map.csv and docs/decisions.md. Inspect headers and full labels without modifying raw data. Verify scales, source vintages, country keys and status. Flag truncated labels and the util_outp_ihme conflict. Produce a gap list with evidence; never infer missing units or approve the country list.
