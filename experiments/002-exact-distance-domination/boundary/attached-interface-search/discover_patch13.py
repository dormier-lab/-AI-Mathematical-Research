"""Optional discovery of the twenty-target patch prices via HiGHS."""
from itertools import product
from scipy.optimize import linprog
from scipy.sparse import lil_matrix
import numpy as np
P=13;W=22
T={(0,0)}|{(u,v) for u,v in product(range(-3,4),repeat=2) if abs(u)+abs(v)==3}
X={(u,v) for u,v in T if u*v==0}
H=T|{(u,v) for u,v in product(range(-2,3),repeat=2) if abs(u)+abs(v)==2}
C={(0,0),(0,1),(0,2),(4,1)}
A=C|{(2,7),(2,8),(4,7),(4,8)}
B=C|{(3,y) for y in range(6,10)}
U=A|B
def dag(maxdep,left=-5,right=7,front=A):
    TG=[(i,j) for i in range(4,maxdep+1) for j in range(left+3,right-2) if not any((i+u,(j+v)%13) in front for u,v in T)]
    assert TG
    moves=sorted({(i+u,j+v) for i,j in TG for u,v in T if i+u>=5})
    sets=[sum(1<<k for k,(i,j) in enumerate(TG) if (x-i,y-j) in T) for x,y in moves]
    opts=[[k for k,m in enumerate(sets) if m&(1<<i)] for i in range(len(TG))]
    ans={}
    def f(U):
        if U==0 or U in ans:return
        i=(U&-U).bit_length()-1
        es=[]
        for k in opts[i]:
            sub=U&~sets[k]
            es.append((sub,moves[k]))
            f(sub)
        ans[U]=es
    f((1<<len(TG))-1)
    print(maxdep,len(TG),len(ans),sum(map(len,ans.values())),flush=True)
    return ans

def test(F=A,pre=5,w=W,mixture=0,prod=False,front=8):
    def residual(F):
        return np.array([1-sum((x+u,(y+v)%13) in F for u,v in T) for x,y in product(range(w),range(P))],dtype=float)
    missing=(1-mixture)*residual(F)+mixture*residual(B)
    n=P*w+22*P*(w+3)
    c=np.r_[-missing,np.zeros(n-P*w)]
    E=[]
    bins=n;n+=P*(w+3);c=np.r_[c,np.zeros(P*(w+3))]
    states={0:n};n+=1
    E.append(([(n-1,1)],0))
    for st,edges in dag(prod).items():
        states[st]=n
        for sub,(x,y) in edges:
            E.append(([(n,1),(states[sub],-1),(bins+x*P+y%P,-1)],0))
        n+=1
    c=np.r_[c,np.zeros(n-len(c)-1),-1]

    for x,y in product(range(pre,w+3),range(P)):
        lhs=[(P*(x+u)+(y+v)%P,1) for u,v in T if 0<=x+u<w]
        lhs.append((bins+x*P+y,1))
        if x<10:E.append((lhs,23-2*sum(x+u>=w for u,v in T)));continue
        i=P*w+22*(P*x+y)
        E.append((lhs+[(i,-1.5)]+[(i+j,.5) for j in range(1,22)], 23-2*sum(x+u>=w for u,v in T)))
        for s,t in [(1,0),(-1,0),(0,1),(0,-1)]:
            for j in [-2,2]:
                d=list(lhs)
                b=23-2*sum(x+u>=w for u,v in T)
                for f,c0 in [(j,1),(-j,0.5)]:
                    a=x+s+f*t;b0=(y+t+f*s)%P
                    if 0<=a<w:d.append((P*a+b0,-c0))
                    elif a>=w:b+=2*c0
                E.append((d,b))
        for j,(u,v) in enumerate(sorted(H),1):
            if x+u<0:E.append(([(i,1),(i+j,-1)],0));continue
            if x+u>=w:E.append(([(i,1),(i+j,-1)],2));continue
            E.append(([(i,1),(i+j,-1),(P*(x+u)+(y+v)%P,-1)],0))
    M=lil_matrix((len(E),n))
    for k,(row,b) in enumerate(E):
        for j,q in row:M[k,j]+=q
    h=linprog(c,A_ub=M.tocsr(),b_ub=np.asarray([z for l,z in E]), bounds=(0,250),method='highs')
    if not h.success:print('FAILED',h.message);return
    q=h.x[:P*w]
    gain=lambda t:round(residual(t)@q-2*P*w+23*front,5).item()
    print('A' if F==A else 'B',pre,mixture,gain(A)+h.x[-1],gain(B)+h.x[-1],float(-h.fun-2*P*w+23*front),flush=True)
    return q.reshape((w,P))

if __name__=="__main__":
    q=test(A,5,10,0.4,7)
    print(np.rint(q*3).astype(int).tolist())
