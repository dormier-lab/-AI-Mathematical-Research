"""Discover nonnegative target weights, then regenerate rational candidates."""
import json
from fractions import Fraction
from search import S,T
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import lil_matrix
out=[]
for w in (1,2):
 for a,b in [(1,7),(7,1)]:
    p=46
    targets=[(d,j) for d in range(w+3) for j in range(p) if not any(d+u>=w and (a*(d+u)+b*(j+v))%46 in S for u,v in T)]
    A=lil_matrix((len(targets),w*p),dtype=np.int8)
    for i,(d,j) in enumerate(targets):
       for u,v in T:
          if 0<=d+u<w:A[i,(d+u)*p+(j+v)%p]=1
    r=linprog(np.full(len(targets),-1.),A_ub=A.T.tocsr(),b_ub=np.ones(w*p),bounds=(0,None),method='highs')
    assert r.success
    ws=[(d,j,str(Fraction(float(y)).limit_denominator(10000))) for (d,j),y in zip(targets,r.x) if y>1e-8]
    out.append(dict(width=w,normal=a,tangent=b,weights=ws))
print(json.dumps(out,indent=2))
