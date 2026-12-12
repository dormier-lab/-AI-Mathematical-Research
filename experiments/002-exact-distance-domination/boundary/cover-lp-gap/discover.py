"""Generate rational witnesses for the elementary covering LP relaxation."""
import json
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import lil_matrix
S={0,7,14,21}
T={(0,0)} | {(u,v) for u in range(-3,4) for v in range(-3,4) if abs(u)+abs(v)==3}
P,W=46,3
out=[]
for a,b in ((1,7),(7,1)):
    rows=[]
    for d in range(W+3):
        for j in range(P):
            if any(d+u>=W and (a*(d+u)+b*(j+v))%46 in S for u,v in T):
                continue
            rows.append({(d+u)*P+(j+v)%P for u,v in T if 0<=d+u<W})
    mat=lil_matrix((len(rows),W*P),dtype=np.int8)
    for i,adj in enumerate(rows):
        for k in adj: mat[i,k]=1
    r=linprog(np.ones(W*P), A_ub=-mat.tocsr(), b_ub=-np.ones(len(rows)), bounds=(0,1), method='highs')
    assert r.success
    q=256
    X=[max(0,min(q,int(x))) for x in np.ceil(r.x*q-1e-8)]
    while (i:=next((i for i,row in enumerate(rows) if sum(X[k] for k in row)<q),None)) is not None:
        k=min(rows[i]); X[k]+=q-sum(X[k] for k in rows[i])
    assert sum(X)<22*q
    out.append(dict(a=a,b=b,p=P,w=W,denominator=q,weights=[X[d*P:(d+1)*P] for d in range(W)]))
print(json.dumps(out,indent=2))
