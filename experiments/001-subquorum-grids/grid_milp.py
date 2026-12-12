"""Counterexample-feasibility pilot. SciPy 1.17.0 / HiGHS.
Run with: OPENBLAS_NUM_THREADS=1 python experiments/001-subquorum-grids/grid_milp.py
Columns are rows, cols, known F, status, negative incumbent, negative bound, seconds.
A timeout or floating-point solver status is not a proof certificate.
"""
import scipy
from scipy.optimize import milp,Bounds,LinearConstraint
from scipy.sparse import lil_matrix
import numpy as np
from collections import Counter
import time
def f(m,n):return max(((m+1)//2)*((2*n+2)//3)+(m//2)*(n//3),((n+1)//2)*((2*m+2)//3)+(n//2)*(m//3))
def run(m,n,sec):
 N=m*n
 E=[(i*n+j,i*n+j+1) for i in range(m) for j in range(n-1)]+[(i*n+j,(i+1)*n+j) for i in range(m-1) for j in range(n)]
 adj=[[] for _ in range(N)];occ=[[v] for v in range(N)]
 for p,(u,v) in enumerate(E,N):adj[u].append(v);adj[v].append(u);occ[u].append(p);occ[v].append(p)
 L=N+len(E)
 rects=[(a,b,c,d) for a in range(m) for b in range(a+1,m+1) for c in range(n) for d in range(c+1,n+1) if min(b-a,d-c)<=11 and ((b-a)*(d-c)<=16 or (a==0 and b==m) or(c==0 and d==n))]
 A=lil_matrix((3*N+len(rects)+3,L),dtype=float)
 U=np.zeros(A.shape[0])
 for v in range(N):
  A[v,occ[v]]=1;U[v]=1
  d=len(adj[v])
  cnt=Counter(p for u in adj[v] for p in occ[u])
  for p,x in cnt.items():A[N+v,p]=x;A[2*N+v,p]=x
  A[N+v,v]+=d-1;U[N+v]=d
  for p in occ[v][1:]:A[2*N+v,p]+=1
  U[2*N+v]=4
 for i,(a,b,c,d) in enumerate(rects,3*N):
  S={u*n+v for u in range(a,b) for v in range(c,d)}
  ids=list(S)+[p for p,(u,v) in enumerate(E,N) if u in S and v in S]
  A[i,ids]=1;U[i]=f(b-a,d-c)
 A[-3,:]=-1;U[-3]=-f(m,n)-1
 for p,(u,v) in enumerate(E,N):A[-2 if v-u==1 else -1,p]=-1
 U[-2:]=-1
 t=time.monotonic()
 r=milp(-np.ones(L),integrality=np.ones(L),bounds=Bounds(np.zeros(L),np.ones(L)),constraints=LinearConstraint(A.tocsr(),-np.inf,U),options={'time_limit':sec,'mip_rel_gap':0})
 assert r.x is None or all(A.tocsr()@np.rint(r.x)<=U)
 print(m,n,f(m,n),r.status,r.fun,getattr(r,'mip_dual_bound',None),round(time.monotonic()-t,3),flush=True)
if __name__ == '__main__':
 print(scipy.__version__,flush=True)
 for m,n,sec in [(12,12,60),(12,13,30),(13,13,30)]:run(m,n,sec)
