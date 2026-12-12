"""Check the supplied relaxation witnesses by exact sums (no solver)."""
from fractions import Fraction
from pathlib import Path
import json
data=json.loads(Path(__file__).with_name('witness.json').read_text())
S={0,7,14,21}
Z={(0,0)} | {(s,t) for s in range(-3,4) for t in range(-3,4) if abs(s)+abs(t)==3}
assert {(r['a'],r['b']) for r in data}=={(1,7),(7,1)} and len(data)==2
for r in data:
    a,b,p,w,q,weights=(r[k] for k in ('a','b','p','w','denominator','weights'))
    assert p==46 and w==3 and isinstance(q,int) and q>0
    assert len(weights)==w and all(len(row)==p and all(isinstance(z,int) and 0<=z<=q for z in row) for row in weights)
    def x(i,j):
        if i<0: return 0
        if i<w: return weights[i][j%p]
        return q*((a*i+b*j)%p in S)
    assert all(any((r+a*s+b*t)%p in S for s,t in Z) for r in range(p))
    min_cov=min(sum(x(i+s,j+t) for s,t in Z) for i in range(w+3) for j in range(p))
    assert min_cov>=q
    total=Fraction(sum(sum(row) for row in weights),q)
    assert total < 4*w+10
    print((a,b), 'width',w,'period',p,'minimum coverage',Fraction(min_cov,q),'total',total,'surplus',total-4*w)
