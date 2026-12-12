"""Exploratory counterexample search, not a proof or a solver certificate."""
from itertools import product
import json
import numpy as np
from scipy.optimize import Bounds, LinearConstraint, milp
from scipy.sparse import lil_matrix

def solve(w,h,ex,ey):
    W,H=w+ex,h+ey
    V=list(product(range(W),range(H)))
    pos={xy:i for i,xy in enumerate(V)}
    n=len(V)
    E=[(i,pos[q]) for i,(x,y) in enumerate(V)
       for q in [(x+1,y),(x,y+1)] if q in pos]
    a=[[] for _ in V]; b=[[] for _ in V]
    for e,(i,j) in enumerate(E):
        a[i].append(j); a[j].append(i); b[i].append(2*n+e); b[j].append(2*n+e)
    rows=[]
    for i in range(n):
        rows.append(({i:1,n+i:1},0,1))
        rows.append(({n+i:-1,**{j:1 for j in b[i]}},0,0))
        de={col:1 for j in a[i] for col in (j,j+n)}
        rows.append(({**de,i:3},-np.inf,4)) # T implies deg<=1
        rows.append(({**de,n+i:1},-np.inf,4)) # P implies deg<=3
        rows.append(({**de,n+i:-3},0,np.inf)) # P implies deg>=3
    d=2*n+len(E)
    mat=lil_matrix((len(rows),d))
    for k,(coeff,_,_) in enumerate(rows):
        for j,c in coeff.items(): mat[k,j]=c
    lo=[c for _,c,_ in rows]; hi=[c for _,_,c in rows]
    obj=np.zeros(d)
    for i,(x,y) in enumerate(V):
        if x<w and y<h: obj[i],obj[n+i]=-2,-1
    r=milp(obj, integrality=np.ones(d), bounds=Bounds(np.zeros(d),np.ones(d)),
           constraints=LinearConstraint(mat.tocsr(),lo,hi),
           options={'time_limit':5})
    if r.x is None:
        print(w,h,ex,ey,"unknown",r.status,flush=True);return
    ix=np.rint(r.x).astype(int); t={V[i] for i in range(n) if ix[i]}; s={V[i] for i in range(n) if ix[n+i]}
    matched=[(V[i],V[j]) for e,(i,j) in enumerate(E) if ix[2*n+e]]
    assert not t&s and sorted(p for e in matched for p in e)==sorted(s)
    for x,y in t|s:
        degree=sum((x+u,y+v) in t|s for u,v in [(1,0),(-1,0),(0,1),(0,-1)])
        assert degree==3 if (x,y) in s else degree<=1
    score=sum(2*int((x,y) in t)+int((x,y) in s)-1 for x,y in product(range(w),range(h)))
    if score>0:
        print('COUNTEREXAMPLE',json.dumps([w,h,ex,ey,sorted(t),sorted(s),matched,score]),flush=True)
    else:
        print(w,h,ex,ey,score,"optimal" if r.status==0 else "incumbent only",flush=True)
for w,h in [(2,2),(2,4),(2,6),(4,4),(4,6),(6,6),(6,8)]:
    for ex,ey in [(1,1),(0,1)]:
        solve(w,h,ex,ey)
