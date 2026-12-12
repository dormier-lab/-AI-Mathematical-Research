"""Verify the finite integer dual for both tails, without an LP solver."""
import json
from pathlib import Path
P=46
T={(0,0)} | {(u,v) for u in range(-3,4) for v in range(-3,4) if abs(u)+abs(v)==3}
D=json.loads(Path(__file__).with_name('one_dual.json').read_text())
assert set(D)=={'V','H'}
H=json.loads(Path(__file__).with_name('two_dual.json').read_text())
assert set(H)=={'H'}
D.update(H)
for o,w,b,slope in [('V',37,1,13),('H',41,3,-7)]:
    f=D[o]
    n=w+(3 if o=='V' else 6)
    assert len(f)==n
    assert all(len(row)==P and all(type(z)==int and z>=0 for z in row) for row in f)
    def cost(kind,x,y):
        sites=set()
        for h in range(1 if kind=='S' else 4):
            i=x+h*(kind=='H')
            j=y+h*(kind=='V')
            sites.update((i+a,(j+c)%P) for a,c in T if 0<=i+a<n)
        return sum(f[i][j] for i,j in sites)
    assert all(cost(o,x,slope*x)==0 for x in range(w,n+3))
    total=sum(map(sum,f))
    B=max(cost(kind,x,y) for kind in 'VH' for x in range(n+3) for y in range(P))
    S=max(cost('S',x,y) for x in range(n+3) for y in range(P))
    margin=total-(w+b)*B-2*S
    assert margin>0
    print(o,'width',w,'weight',total,'max bar',B,'max single',S,
          'placements',3*(n+3)*P,'margin',margin)
print('PASS')
