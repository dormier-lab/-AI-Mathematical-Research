"""Optional rediscovery of one or more 11-front dual arrays.

The proof uses only front11.b64 and the standard-library front11.py.
This file solves LPs, so it requires NumPy and SciPy/HiGHS. It reads
the stored choice of seeds, not the dual weights as constraints.
Run e.g. python3 -B discover_front11.py 0 or use --all.
Different solver versions may return different optimal duals.
"""
from pathlib import Path
import sys
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import lil_matrix
sys.path.insert(0,str(Path(__file__).resolve().parent))
from front11 import P,W,T,SCALE,rows,unpack,validate,require


def generate(q):
    seed = None if "far" in q else set(map(tuple,q["F"]))
    p = 46 if seed is None else P
    targets=list(rows(q["a"],seed))
    G=lil_matrix((len(targets),W*p),dtype=np.int8)
    for k,(x,y) in enumerate(targets):
        inds=sorted((x+u)*p+(y+v)%p for u,v in T if 0<=x+u<W)
        G[k,inds]=1
    G=G.tocsr()
    sol=linprog(np.ones(W*p),A_ub=-G,b_ub=-np.ones(len(targets)),
                bounds=(0,None),method=q["method"])
    require(sol.success,sol.message)
    w=[max(0,int(np.floor(t*SCALE+1e-8))) for t in -sol.ineqlin.marginals]
    key="far" if seed is None else "weights"
    validate({**q,key:w})
    print("scaled total",sum(w),"stored",sum(q[key]),"identical",w==q[key],
          flush=True)


if __name__=="__main__":
    data=unpack()
    args=sys.argv[1:] or ["0"]
    indices=range(len(data)) if args==["--all"] else map(int,args)
    for i in indices:
        case=data[i]
        print("case",i,"a",case["a"],case["method"],"seed",case.get("F","far"))
        generate(case)

