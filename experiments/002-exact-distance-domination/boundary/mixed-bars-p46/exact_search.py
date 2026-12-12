"""Optional solver search for the normal-tail one-singleton witness.
Here w denotes the first retained ANCHOR depth, not the repair width.
"""
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import lil_matrix

P = 46
T = {(0,0)} | {(u,v) for u in range(-3,4) for v in range(-3,4) if abs(u)+abs(v)==3}
F = {o:{(i+j*(o=='H'),k+j*(o=='V')) for i,k in T for j in range(1 if o=='S' else 4)} for o in 'VHS'}

def bar(o,d,y):
    return {(d+i,(y+k)%P) for i,k in F[o]}

from scipy.optimize import milp,Bounds,LinearConstraint
def centers(o,d,j):
 return {(d+h*(o=='H'),(j+h*(o=='V'))%P)for h in range(1 if o=='S' else 4)}
for w in range(0,14):
 end=w+6
 want={(x,y)for x in range(end)for y in range(P)}
 frozen=set()
 for d in range(w,w+13):
  want-=bar('H',d,-7*d); frozen|=centers('H',d,-7*d)
 ids={q:i for i,q in enumerate(sorted(want))}
 offers=[]
 for o in 'VHS':
  for d in range(end+3):
   for j in range(P):
    ctr=centers(o,d,j);pts=bar(o,d,j)&want
    if ctr&frozen or not pts:continue
    offers.append((o,d,j,ctr,pts))
 A=lil_matrix((len(want)+(end+6)*P+2,len(offers)),dtype=np.int8);rhs=np.ones(A.shape[0]);rhs[:len(want)]=-1
 for k,(o,d,j,ctr,pts) in enumerate(offers):
  for q in pts:A[ids[q],k]=-1
  for x,y in ctr:A[len(want)+x*P+y,k]=1
  A[-1 if o=='S' else -2,k]=1
 A=A.tocsc();obj=np.array([.25 if o=='S' else 1 for o,*_ in offers]);rhs[-2]=w+4
 for r in [1,2]:
  rhs[-1]=r
  lp=linprog(obj,A_ub=A,b_ub=rhs,method='highs')
  print('width',w,'single',r,'LP',lp.fun-w if lp.success else 'infeasible',flush=True)
  if not lp.success:continue
  sol=milp(obj, integrality=1,bounds=Bounds(0,1),constraints=LinearConstraint(A,-np.inf,rhs),options=dict(time_limit=8))
  print('milp',w,r,sol.fun,sol.message,flush=True)
  if sol.x is not None:
   print('WITNESS',[(o,d,j)for (o,d,j,_,_),x in zip(offers,sol.x) if x>0.5],flush=True)
   if r==1:quit()
