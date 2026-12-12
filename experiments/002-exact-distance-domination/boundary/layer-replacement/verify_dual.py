"""Standalone exact check, independent of SciPy and the search model's code."""
from fractions import Fraction
from pathlib import Path
import json
certificate=json.loads(Path(__file__).with_name('dual.json').read_text())
P=46
ball=lambda x,y: abs(x)+abs(y)==3 or (x,y)==(0,0)
def covers(d,j,e,k):
    return any(ball(d-e,j-k+offset) for offset in (-P,0,P))
expected={(1,1,7):15,(1,7,1):17,(2,1,7):Fraction(109,6),(2,7,1):18}
assert {(r['width'],r['normal'],r['tangent']) for r in certificate}==expected.keys() and len(certificate)==4
for r in certificate:
    w,a,b=r['width'],r['normal'],r['tangent']
    weights={(x,y):Fraction(q) for x,y,q in r['weights']}
    assert len(weights)==len(r['weights'])
    allowed=(0,7,14,21)
    for (x,y),q in weights.items():
        assert q>0 and 0<=x<=w+2 and 0<=y<P
        assert not any((a*e+b*k)%P in allowed and covers(x,y,e,k)
                       for e in range(w,x+4) for k in range(P))
    assert all(sum(q for (x,y),q in weights.items() if covers(x,y,e,k))<=1
               for e in range(w) for k in range(P))
    assert (total:=sum(weights.values()))==expected[w,a,b]
    print(f'w={w}, (a,b)=({a},{b}): {len(weights)} positive weights; weight {total}; surplus {total-4*w}')
