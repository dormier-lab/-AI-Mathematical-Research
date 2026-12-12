"""Check the block-local support used by the independent review note."""
from pathlib import Path
import json
P = 46
S = {0, 7, 14, 21}
offsets = [(u, v) for u in range(-3,4) for v in range(-3,4) if abs(u)+abs(v) in (0,3)]
for a,b,n,bounds in [(1,7,32,(7,38)),(7,1,29,(6,42))]:
    missed=[(d,j) for d in range(3) for j in range(P)
            if not any(d+u>=0 and (a*(d+u)+b*(j+v))%P in S for u,v in offsets)]
    remainders=[j for d,j in missed]
    assert len(missed)==n and (min(remainders),max(remainders))==bounds
    assert 3<=min(remainders) and max(remainders)<=P-4
    print((a,b), len(missed), bounds)
rows=json.loads(Path(__file__).with_name('dual.json').read_text())
r=next(r for r in rows if (r['width'],r['normal'],r['tangent'])==(2,1,7))
support=[(j-28)%P for d,j,q in r['weights']]
assert (min(support),max(support))==(3,42)
print('Two-layer (1,7), shift 28:', min(support), max(support))
