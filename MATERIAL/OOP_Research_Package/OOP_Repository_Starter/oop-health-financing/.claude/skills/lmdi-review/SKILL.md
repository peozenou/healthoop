---
name: lmdi-review
description: Review or implement OOP LMDI accounting and aggregation changes.
---
# lmdi-review
Read src/decomposition.py and the protocol. Verify positive endpoints, logmean equality limit, factor-1000 conversion, closure, baseline normalization and separate lenses. Run python -m pytest -q. Review changing weights/composition explicitly. Reject epsilon substitution and near-zero net-change shares.
