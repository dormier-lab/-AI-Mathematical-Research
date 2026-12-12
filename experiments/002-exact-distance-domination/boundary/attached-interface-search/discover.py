"""Optional discovery only. Exact replay needs no SciPy."""
from pin import WITNESSES, BOX, residual
from pathlib import Path
import json
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import lil_matrix

scale=10000
cases=[]
for W in WITNESSES:
    rows=residual(W)
    idx={v:i for i,v in enumerate(sorted(BOX))}
    matrix=lil_matrix((len(idx),len(rows)),dtype=np.int8)
    for j,cover in enumerate(rows.values()):
        for c in cover:matrix[idx[c],j]=1
    res=linprog(-np.ones(len(rows)),A_ub=matrix.tocsr(),b_ub=np.ones(len(idx)),bounds=(0,None),method="highs")
    assert res.success
    y=[max(0,int(np.floor(t*scale+1e-8))) for t in res.x]
    assert sum(y)>43*scale and np.max(matrix.tocsr()@y)<=scale
    cases.append(dict(witness=list(W),weights=y))
Path(__file__).with_name("duals.json").write_text(json.dumps(dict(scale=scale,cases=cases),separators=(",",":"))+"\n")

