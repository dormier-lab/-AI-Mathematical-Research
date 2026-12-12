"""Independent check of boundary_reserve.py supplements to split_stability.py. The only imported data
are its two literal integer weight tables, read without executing the source.

Usage: python -I -S -B check-reserve.py path/to/boundary_reserve.py
"""
import ast
import sys
from collections import Counter
from itertools import combinations, product
from pathlib import Path

if not __debug__: raise SystemExit("Run without -O.")
table = {x.targets[0].id:ast.literal_eval(x.value)
         for x in ast.parse(Path(sys.argv[1]).read_text()).body
         if isinstance(x,ast.Assign) and isinstance(x.targets[0],ast.Name)
         and x.targets[0].id in {'F','CORNER'}}
C,V = table['CORNER'], table['F']
assert len(C)==len(V)==12 and all(len(row)==12 for row in C)
assert all(v>=0 for row in C for v in row) and min(V)>=0

# Construct Manhattan rings by walking in the four quadrants.
def ring(r):
    return {(sx*i,sy*(r-i)) for i in range(r+1)
            for sx in (-1,1) for sy in (-1,1)}

def move(z,B):
    return {(z[0]+x,z[1]+y) for x,y in B}

def h(A):
    multiplicity=Counter(q for p in A for q in move(p,K))
    return {p:sum(multiplicity[q]>=2 for q in move(p,K)) for p in A}

def canonical(A):
    return min(tuple(sorted((sx*p[t],sy*p[1-t]) for p in A))
               for sx,sy in product((-1,1),repeat=2) for t in (0,1))

O=(0,0)
K=ring(3)|{O}
E=ring(1)
Z=ring(2)|ring(4)

def raw(p,A):
    return {x for x in move(p,K) if (move(x,K)&(A-{p}))}

for d in (1,2):
    possible={x for x in Z if x[1]>=-d}
    outside={x for x in K if x[1]<-d}
    survivors=set()
    # Check every permitted one-step extension from a two-step chain.
    for e in E:
        for back in (False,True):
            P={O,e,(2*e[0],2*e[1])}
            if back:P.add((-e[0],-e[1]))
            if any(y<-d for x,y in P):continue
            for q in set.union(*(move(p,E) for p in P))-P:
                if q[1]<-d or q==(-e[0],-e[1]):continue
                if q in E and e[0]*q[0]+e[1]*q[1]==0:continue
                assert len(raw(O,P|{q})|outside)>=5
    for k in range(4):
        for W0 in combinations(possible,k):
            W=set(W0)
            hits=raw(O,W|{O})
            if len(hits|outside)>4: continue
            assert k<3
            # Reconstruct possible neighbor sets instead of the forced-set test.
            for N in [set(),*({e} for e in E),{(0,-1),(0,1)},{(-1,0),(1,0)}]:
                if any((2*x,2*y) in W for x,y in N):continue
                if any(not (move(e,K)&W) for e in E-N):continue
                assert d==2 and k==2 and len(hits)==3 and len(hits|outside)==4
                assert all(x*y!=0 for x,y in hits)
                q,z=W0
                assert len(K&move(q,K)&move(z,K))==1
                for a,b in [(q,z),(z,q)]:
                    a_hits=raw(a,W|{O})
                    assert len(a_hits)>=4
                    if len(a_hits)==4:
                        # Test an axial overlap *in their coordinate box*, not
                        # just an axial overlap of arbitrary location.
                        assert any((x-a[0])*(y-a[1])==0 and
                            (x-a[0])*(x-b[0])<=0 and (y-a[1])*(y-b[1])<=0
                            for x,y in move(a,K)&move(b,K))
                survivors.add(W0)
    assert len(survivors)==(0 if d==1 else 10)
    print("Non-bent depth",d,"without two-step chain:",len(survivors),"surviving pairs")

P=((4,-1),(4,0),(4,1))
A=set(P)|{O,(8,0)}
hist=Counter()
for W in product(*(move(p,ring(3)) for p in [(0,-1),(0,1),(-1,0)])):
    H=h(A|set(W))
    if min(H[P[0]],H[P[2]])>2 or sum(H[x] for x in P)>9:continue
    for ax in [(3,0),(0,3),(-3,0),(0,-3)]:
        hist[len(raw(O,A|set(W))|{ax})]+=1
assert min(hist)>=6
print("Single-request donor with axial loss:",sorted(hist.items()))
diags={(i,j) for i in (-1,1) for j in (-1,1)}
lo=min(len(raw(O,{O,p,q})) for p,q in combinations(diags,2))
assert lo>=8
print("Two diagonal neighbors:",lo)

P={(-1,0),O,(1,0)}
def reserve3(a,c):
    return max( (10,7,4)[c] if c<=2 else 1, (8,3)[a] if a<=1 else 1 )
# Real corners: center a+1 sites from the left and c sites from the lower
# side. At a>=3, c>=4, all relevant radius-four data are unchanged.
for a,c in product(range(4),range(5)):
    if reserve3(a,c)<=1:continue
    def inside(p):return 0<=p[0]+a+1<24 and 0<=p[1]+c<24
    Y=[p for p in [(0,1),(0,-1)] if inside(p)]
    choices=[{z for z in move(p,ring(3)) if inside(z) and
              not ((move(z,E)|{z})&P)} for p in Y]
    def total(W):
        A=P|set(W)
        return sum(len(raw(p,A)|{q for q in move(p,K) if not inside(q)}) for p in P)
    low=min(total(W) for W in product(*choices))
    assert low>=9+reserve3(a,c)
    print("Three-bar (end, normal-to-bar) depths",a,c,"minimum",low,"required",9+reserve3(a,c))

# Rectangles are *actual*, not capped local depth labels. For a dimension
# beyond 34 at most one extreme depth can be below 15. Use dimension 34
# with the same small depth, or take the first depth 15 if both are
# inactive. The other depth is then >=15, since group length <=4.
placements=Counter()
slack={}
cases=[(1,0),(3,0),(3,1),(4,0),(4,1)]
shapes={}
for s,t in cases:
    P=[((1-t)*k,t*k) for k in range(s)]
    T=Counter(q for p in P for q in move(p,K))
    assert len(T)=={1:13,3:37,4:46}[s]
    shapes[s,t]=T

def weight(i,j):
    if max(i,j)<12:return C[i][j]
    return V[min(i,j)] if min(i,j)<12 else 512
for m,n in product(range(24,35),repeat=2):
    vals=[[weight(min(i,m-1-i),min(j,n-1-j)) for j in range(n)] for i in range(m)]
    assert sum(map(sum,vals))==512*m*n+4352*(m+n)-3128
    for s,t in cases:
        site=shapes[s,t]
        a=m-(s-1)*(1-t); b=n-(s-1)*t
        for i,j in product(range(a),range(b)):
            # An exterior site gives -1280 *its raw incidence multiplicity*.
            lhs=sum(vals[i+x][j+y] if 0<=i+x<m and 0<=j+y<n else -1280*r
                    for (x,y),r in site.items())
            if s==1:
                g=1+(min(i,m-1-i,j,n-1-j)<=2)
            elif s==3:
                d0=min(i,a-1-i);d1=min(j,b-1-j)
                g=reserve3(d0,d1) if t==0 else reserve3(d1,d0)
            else:
                g=sum(r==1 and not (0<=i+x<m and 0<=j+y<n)
                      for (x,y),r in site.items())
            gap=5888*s+1280*g-lhs
            assert gap>=0,(m,n,s,t,i,j,gap)
            slack[s,t]=min(slack.get((s,t),gap),gap)
            placements[s,t]+=1
print("Rectangle counts",sorted(placements.items()),"total",sum(placements.values()))
print("Minimum slacks",sorted(slack.items()))
print("PASS")

