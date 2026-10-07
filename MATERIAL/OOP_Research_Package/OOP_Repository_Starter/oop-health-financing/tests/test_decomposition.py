"""Algebraic fixtures, not simulated research data."""
import math
import pytest
from src.decomposition import lmdi, logmean, financing_factors

def test_equal():
    assert logmean(2,2)==2
    assert lmdi([.3,.06,1000],[.3,.06,1000])["contributions"]==[0,0,0]
def test_closure():
    r=lmdi([.3,.06,1000],[.25,.07,1100])
    assert math.isclose(sum(r["contributions"]),r["q1"]-r["q0"],abs_tol=1e-10)
def test_units():
    f=financing_factors(2,10,100,5,100)
    assert math.isclose(math.prod(f),400)
def test_zero_rejected():
    with pytest.raises(ValueError): lmdi([0,1],[1,1])
def test_negative_rejected():
    with pytest.raises(ValueError): logmean(-1,1)
