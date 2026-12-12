"""Optional witness discovery replay; verification is in boundary.py.
Tested with Python 3.12.16 and SciPy 1.17.0, using the bundled HiGHS.
If a solver version returns different optimal side templates, retain
the fixed witness tables in boundary.py for certificate reproduction.
"""
from itertools import product
R=[(x,y) for x,y in product(range(-3,4),repeat=2) if abs(x)+abs(y) in (0,3)]
S={0,7,14,21}
L=[set(),{2,9,10,16,23},{11,12,19},{12,33}]
B=[{13,15,22,23,32,39},{32,37,39},set(),{28}]
def mirrors(A,s): return A if s==1 else [{(21-r)%46 for r in C} for C in A]

from functools import lru_cache
def patch(h,sy,p,detail=0):
    # quadrant oriented sx=+1 sy. Duplicates counted in baseline.
    A=L; C=mirrors(B,sy)
    def base(x,y):
        r=(x+7*sy*y+p)%46
        return int(r in S)+int(x<len(A) and r in A[x])+int(y<len(C) and r in C[y])
    def allowed(x,y):return x>=0 and y>=0 and max(x,y)>=h and base(x,y)>0
    targets=[]
    for x,y in product(range(h+3),repeat=2):
        if not any(allowed(x+dx,y+dy) for dx,dy in R):targets.append((x,y))
    opts={}
    for i,(x,y) in enumerate(targets):
        for dx,dy in R:
            u,v=x+dx,y+dy
            if min(u,v)>=0 and max(u,v)<h:opts[u,v]=opts.get((u,v),0)|(1<<i)
    child=[[a for a in opts if opts[a]&(1<<i)] for i in range(len(targets))]
    @lru_cache(None)
    def dfs(mask):
        if mask==0:return ()
        i=min((i for i in range(len(targets)) if mask&(1<<i)),key=lambda i:len(child[i]))
        best=None
        seen=set()
        for a in child[i]:
            sub=mask&~opts[a]
            if sub in seen:continue
            seen.add(sub)
            z=dfs(sub)
            if z is not None and (best is None or len(z)+1<len(best)):best=(a,)+z
        return best
    sol=dfs((1<<len(targets))-1)
    if sol is None:return 999
    baseline=sum(base(x,y) for x,y in product(range(h),repeat=2))
    if detail:print(h,sy,p,baseline,len(sol),sol)
    return "%09x" % sum(1<<(6*x+y) for x,y in sol)

for sy in [1,-1]:print(" ".join(patch(6,sy,p) for p in range(46)))
from scipy.optimize import milp,LinearConstraint, Bounds
import numpy as np
from itertools import product
from time import perf_counter
R=[(x,y) for x,y in product(range(-3,4),repeat=2) if abs(x)+abs(y) in (0,3)]
S={0,7,14,21}
def opt(width=6):
    pool={}; constraints=[]
    def unit(T,i,r):
        return pool.setdefault((T,i,r),len(pool))
    def extra(T,d,r,s):
        if d>=width:return ()
        return (unit(T,d,r if s==1 else (21-r)%46),)
    def condition(x,y,r,sx,sy):
        res=set()
        for u,v in R:
            i,j=x+u,y+v
            if (i<0 and sx!=0) or (j<0 and sy!=0):continue
            R0=(r+u*(sx or 1)+7*v*(sy or 1))%46
            if R0 in S:return None
            if sx:res.update(extra('L',i,R0,sx))
            if sy:res.update(extra('B',j,R0,sy))
        return res
    for d,r in product(range(3),range(46)):
        for edge in [condition(d,0,r,1,0),condition(0,d,r,0,1)]:
            if edge is None:continue
            constraints.append(({v:1 for v in edge},1,np.inf))
    for T,d,r in product(['L','B'],range(width),range(46)):
        if r not in S:unit(T,d,r)
    nedge=len(pool)
    for T in ['L','B']:
        constraints.append(({v:1 for g,v in pool.items() if g[0]==T},10,10))
    for sy,x,y,r in product([1,-1],range(3),range(3),range(46)):
        co=condition(x,y,r,1,sy)
        if co is None:continue
        row={v:1 for v in co}
        row[unit('sl',len(pool),0)]=1
        constraints.append((row,1,np.inf))
    print(width,nedge,len(pool))
    A=np.zeros((len(constraints),len(pool)));lb=[];ub=[]
    for i,(row,l,u) in enumerate(constraints):
        for v,w in row.items():A[i,v]=w
        lb.append(l);ub.append(u)
    obj=np.array([0 if g[0] in ('L','B') else 1 for g in pool])
    res=milp(obj, integrality=1,bounds=Bounds(0,1),constraints=LinearConstraint(A,lb=lb,ub=ub),options={'time_limit':30})
    print(res.message,res.fun,res.mip_dual_bound)
    if res.x is not None:
        sel=[g for g,v in pool.items() if res.x[v]>.5 and g[0]!='sl']
        print(sorted(sel),flush=True)
        for tab,nm in ((L,"L"),(B,"B")):
            assert sorted((nm,i,r) for i,col in enumerate(tab) for r in col)==sorted(g for g in sel if g[0]==nm)
opt(4)

