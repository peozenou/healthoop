"""Positive-endpoint LMDI reference implementation; no imputation."""
import math

def logmean(a, b):
    if not (math.isfinite(a) and math.isfinite(b) and a > 0 and b > 0):
        raise ValueError("LMDI requires finite positive endpoints; review zeros separately")
    if a == b:
        return a
    z = math.log(a / b)
    return b * math.expm1(z) / z

def lmdi(x0, x1):
    if len(x0) != len(x1) or not x0:
        raise ValueError("Matching nonempty factors required")
    if any(not math.isfinite(x) or x <= 0 for x in (*x0, *x1)):
        raise ValueError("Finite positive factors required")
    q0, q1 = math.prod(x0), math.prod(x1)
    lm = logmean(q1, q0)
    parts = [lm * math.log(b / a) for a, b in zip(x0, x1)]
    residual = sum(parts) - (q1 - q0)
    if abs(residual) > 1e-8 * max(1, abs(q0), abs(q1)):
        raise ArithmeticError("Closure failed")
    return {"q0": q0, "q1": q1, "contributions": parts,
            "log_contributions": [math.log(b / a) for a,b in zip(x0,x1)],
            "baseline_percent": [100 * p / q0 for p in parts],
            "residual": residual}

def financing_factors(oop_million, che_million, gdp_million, pop_thousand, deflator):
    vals = [oop_million, che_million, gdp_million, pop_thousand, deflator]
    if any(not math.isfinite(v) or v <= 0 for v in vals):
        raise ValueError("Positive finite inputs required")
    return [oop_million / che_million, che_million / gdp_million,
            1000 * gdp_million / pop_thousand / (deflator / 100)]
