"""Optional numerical discovery of one_dual.json. Not used for verification."""
import json
from pathlib import Path
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import lil_matrix

P = 46
T = {(0,0)} | {(u,v) for u in range(-3,4) for v in range(-3,4) if abs(u)+abs(v)==3}
F = {o:{(i+j*(o=='H'),k+j*(o=='V')) for i,k in T for j in range(1 if o=='S' else 4)} for o in 'VHS'}

def bar(o,d,y):
    return {(d+i,(y+k)%P) for i,k in F[o]}

def discover(tail,w):
    end=w+(3 if tail=='V' else 6)
    targets={(x,y) for x in range(end) for y in range(P)}
    for d in range(w,end+3):
        targets-=bar(tail,d,d*(13 if tail=='V' else -7))
    rows=sorted(targets)
    at={r:i for i,r in enumerate(rows)}
    # maximize sum f - singleton_penalty:
    # each bar <= 1; each singleton <= singleton_penalty.
    weights=np.ones(len(rows)+1)
    weights[-1]=-1
    restrictions=[]
    for o in 'VHS':
        for d in range(end+3):
            for j in range(P):
                Q=bar(o,d,j)&targets
                if Q: restrictions.append((o=='S',[at[u] for u in Q]))
    A=lil_matrix((len(restrictions),len(weights)),dtype=np.int8)
    rhs=np.ones(len(restrictions))
    for k,(single,cells) in enumerate(restrictions):
        for i in cells:A[k,i]=1
        if single:A[k,-1]=-1;rhs[k]=0
    lp=linprog(-weights,A_ub=A.tocsr(),b_ub=rhs,bounds=(0,None),method='highs')
    assert lp.success
    scale=2**20
    f=[[0]*P for _ in range(end)]
    for (x,y),z in zip(rows,lp.x):
        f[x][y]=max(0,int(np.floor(scale*z)))
    norm=max(sum(f[x][y] for x,y in bar(o,d,j) if 0<=x<end) for o in 'VH' for d in range(end+3) for j in range(P))
    pen=max(sum(f[x][y] for x,y in bar('S',d,j) if 0<=x<end) for d in range(end+3) for j in range(P))
    print(tail,w,'LP estimate',-lp.fun,'integer margin',sum(map(sum,f))-pen-norm*(w+(2 if tail=='V' else 3)),flush=True)
    return f

out={o:discover(o,w) for o,w in [('V',37),('H',28)]}
Path(__file__).with_name('one_dual.json').write_text(json.dumps(out,separators=(',',':')).replace('],[','],\n[')+'\n')
