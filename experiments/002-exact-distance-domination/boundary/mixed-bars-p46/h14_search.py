"""Optional solver search for the normal-tail mixed-bar witness."""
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
 return {(d+h*(o=='H'),(j+h*(o=='V'))%P)for h in range(4)}
for w in range(1,21):
 end=w+6
 want={(x,y)for x in range(end)for y in range(P)}
 frozen=set()
 for d in range(w,w+13):
  want-=bar('H',d,-7*d); frozen|=centers('H',d,-7*d)
 ids={q:i for i,q in enumerate(sorted(want))}
 offers=[]
 for o in 'VH':
  for d in range(end+3):
   for j in range(P):
    ctr=centers(o,d,j);pts=bar(o,d,j)&want
    if ctr&frozen or not pts:continue
    offers.append((o,d,j,ctr,pts))
 A=lil_matrix((len(want)+(end+6)*P,len(offers)),dtype=np.int8);rhs=np.ones(A.shape[0]);rhs[:len(want)]=-1
 for k,(o,d,j,ctr,pts) in enumerate(offers):
  for q in pts:A[ids[q],k]=-1
  for x,y in ctr:A[len(want)+x*P+y,k]=1
 A=A.tocsc();obj=np.ones(len(offers))
 lp=linprog(obj,A_ub=A,b_ub=rhs,method='highs')
 print('width',w,'LP',lp.fun-w,flush=True)
 if lp.fun>w+5.001:continue
 sol=milp(obj, integrality=1,bounds=Bounds(0,1),constraints=LinearConstraint(A,-np.inf,rhs),options=dict(time_limit=8))
 print(w,sol.fun,sol.mip_dual_bound,flush=True)
 if sol.x is not None and sol.fun<w+5.1:
  print('WITNESS',[(o,d,j)for (o,d,j,_,_),x in zip(offers,sol.x) if x>0.5],flush=True);break
