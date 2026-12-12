"""Optional discovery script. Scientific Python is not needed for replay."""
from front13 import P, residual
from pathlib import Path
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import lil_matrix
import json
import sys

def discover(a,w):
    rows=residual(a,w)
    G=lil_matrix((len(rows),P*w),dtype=np.int8)
    for k,row in enumerate(rows):
        G[k,row]=1
    G=G.tocsr()
    r=linprog(np.ones(P*w),A_ub=-G,b_ub=-np.ones(len(rows)),bounds=(0,None),method="highs")
    assert r.success
    scale=100000
    weights=[max(0,int(np.floor(u*scale+1e-8))) for u in -r.ineqlin.marginals]
    assert max(G.T @ np.asarray(weights,dtype=np.int64))<=scale
    print(a,w,len(rows),sum(weights),scale,flush=True)
    return dict(a=a,width=w,scale=scale,weights=weights)

if __name__=="__main__":
    data=[discover(a,16) for a in (1,7)]
    Path(__file__).with_name("front13.json").write_text(json.dumps(data,separators=(",",":"))+"\n")

