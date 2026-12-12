"""Find half-plane replacements; solver output is only a witness candidate."""
import argparse, json
from concurrent.futures import ProcessPoolExecutor
import numpy as np
from scipy.optimize import Bounds, LinearConstraint, milp
from scipy.sparse import lil_matrix
S={0,7,14,21}
T={(0,0)} | {(u,v) for u in range(-3,4) for v in range(-3,4) if abs(u)+abs(v)==3}
def solve(task):
    a,b,w,p,seconds=task
    pop=lambda d,j:(a*d+b*j)%46 in S
    covers=[]
    for d in range(w+3):
        for j in range(p):
            if any(d+u>=w and pop(d+u,j+v) for u,v in T): continue
            covers.append({(d+u)*p+(j+v)%p for u,v in T if 0<=d+u<w})
    A=lil_matrix((len(covers)+1,w*p),dtype=np.int8)
    for i,c in enumerate(covers):
        for q in c:A[i,q]=1
    A[-1,:]=1
    base=4*w*(p//46)
    wanted=base+10*(p//46)-1
    result=milp(np.ones(w*p),integrality=np.ones(w*p),bounds=Bounds(0,1),
                constraints=LinearConstraint(A.tocsr(),[1]*len(covers)+[-np.inf],[np.inf]*len(covers)+[wanted]),
                options={'time_limit':seconds,'threads':1})
    sol=[[d,j] for d in range(w) for j in range(p) if result.x is not None and result.x[d*p+j]>.5]
    return dict(a=a,b=b,w=w,p=p,wall_limit_s=seconds,status=result.status,nextra=len(sol)-base if sol else None,selected=sol,message=result.message)
if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--widths',nargs='+',type=int,default=[1,2,3,4,5,6,8])
    ap.add_argument('--period',type=int,default=46)
    ap.add_argument('--seconds',type=int,default=12)
    ap.add_argument('--jobs',type=int,default=2)
    args=ap.parse_args()
    if args.period%46 or args.period<46:ap.error('period must be positive multiple of 46')
    tasks=[(a,b,w,args.period,args.seconds) for w in args.widths for a,b in [(1,7),(7,1)]]
    with ProcessPoolExecutor(args.jobs) as ex:
        for r in ex.map(solve,tasks):
            print(json.dumps(r),flush=True)
