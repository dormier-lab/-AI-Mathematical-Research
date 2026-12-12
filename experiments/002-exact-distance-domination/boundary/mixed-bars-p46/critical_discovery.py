"""Optional numerical discovery of critical_prices.txt. Not used for verification."""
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


def discover(tail,w,I=3,n=3):
    end=w+(3 if tail=='V' else 6)
    targets={(x,y) for x in range(end) for y in range(P)}
    for d in range(w,end+3):targets-=bar(tail,d,d*(13 if tail=='V' else -7))
    rows=sorted(targets)
    at={r:i for i,r in enumerate(rows)}
    weights=np.ones(len(rows)+1)
    weights[-1]=-n
    restrictions=[]
    for o in 'VHS':
        for d in range(end+3):
            for j in range(P):
                Q=bar(o,d,j)&targets
                if Q: restrictions.append((o=='S',d>=12,[at[u] for u in Q]))
    A=lil_matrix((len(restrictions),len(weights)),dtype=np.int8)
    rhs=np.ones(len(restrictions))
    for k,(single,deep,cells) in enumerate(restrictions):
        for i in cells:A[k,i]=1
        if single:A[k,-1]=-1;rhs[k]=0
    lp=linprog(-weights,A_ub=A.tocsr(),b_ub=rhs,bounds=(0,None),method='highs-ipm')
    assert lp.success
    scale=2**20
    f=[[0]*P for _ in range(end)]
    for (x,y),z in zip(rows,lp.x):
        f[x][y]=max(0,int(np.floor(scale*z)))
    norm=max(sum(f[x][y] for x,y in bar(o,d,j) if 0<=x<end) for o in 'VH' for d in range(end+3) for j in range(P))
    pen=[max(sum(f[x][y] for x,y in bar('S',d,j) if 0<=x<end) for d in ds for j in range(P)) for ds in [range(end+3)]]
    print(tail,w,I,'LP',-lp.fun,'norm',norm,'pens',pen,'margin',sum(map(sum,f))-norm*(w+(2 if tail=="H" else 0))-pen[0]*n,flush=True)
    return f
with Path(__file__).with_name('critical_prices.txt').open('w') as stream:
    for tail,w,r in [('H',38,7),('V',34,9)]:
        print(r,w,file=stream)
        for row in discover(tail,w,r,r):
            print(*row,file=stream)
