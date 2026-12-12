"""Independent replay for split_stability.py. The only imported data
are its two literal integer weight tables, read without executing the source.

Usage: python -I -S -B check-split.py path/to/split_stability.py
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
good=set()
for k in range(4):
    for W in combinations(Z,k):
        H=h(set(W)|{O})
        if H[O]>3: continue
        assert k<3
        # Independently try every choice of ordinary selected neighbors.
        for r in range(3):
            for N in combinations(E,r):
                if r==2 and sum(x for x,y in N)**2+sum(y for x,y in N)**2!=0:
                    continue
                if any((2*x,2*y) in W for x,y in N):continue
                if any(not (move(e,K)&set(W)) for e in E-set(N)):continue
                assert H[O]==3 and k==2 and min(H[p] for p in W)>=4
                A=move(W[0],K)&K
                B=move(W[1],K)&K
                assert len(A&B)==1 and all(x*y!=0 for x,y in A|B)
                good.add(canonical(W))
assert good=={canonical({(-3,-1),(-2,0)}),canonical({(-3,-1),(-1,3)})}
print("Non-bent low-center orbits:", sorted(good))

def light_bar(P,H):
    return sum(H[p] for p in P)<=9 and min(H[P[0]],H[P[2]])==2

P=((0,-1),O,(0,1))
hits=[]
for x,y in product(move((-1,0),ring(3)),move((1,0),ring(3))):
    if any((move(p,E)|{p})&{x,y} for p in P): continue
    H=h(set(P)|{x,y})
    if light_bar(P,H): hits.append((x,y))
assert hits==[((-4,0),(4,0))]
print("Light three-bar witnesses:",hits)

P=((4,-1),(4,0),(4,1))
A=set(P)|{O,(8,0)}
for y in E:
    H=h(A|{y})
    assert min(H[P[0]],H[P[2]])>2
for t in (-4,4):
    H=h(A|{(x,t) for x in (-1,0,1)})
    assert sum(H[p] for p in P)>9
for r in [1,2]:
    if r==2:
        Q=tuple((-x,y) for x,y in P)
        A=A|set(Q)|{(-8,0)}
    neighbors=[(0,-1),(0,1)]+([(-1,0)] if r==1 else [])
    hist=Counter()
    for witnesses in product(*(move(p,ring(3)) for p in neighbors)):
        H=h(A|set(witnesses))
        if light_bar(P,H) and (r==1 or light_bar(Q,H)):
            hist[H[O]]+=1
    assert min(hist)>=(5 if r==1 else 8)
    print("Combined donor test:",r,"request(s), histogram",sorted(hist.items()))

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
    return V[min(i,j)] if min(i,j)<12 else 524
for m,n in product(range(24,35),repeat=2):
    vals=[[weight(min(i,m-1-i),min(j,n-1-j)) for j in range(n)] for i in range(m)]
    assert sum(map(sum,vals))==524*m*n+3462*(m+n)+1588
    for s,t in cases:
        site=shapes[s,t]
        a=m-(s-1)*(1-t); b=n-(s-1)*t
        for i,j in product(range(a),range(b)):
            # An exterior site gives -1310 *its raw incidence multiplicity*.
            lhs=sum(vals[i+x][j+y] if 0<=i+x<m and 0<=j+y<n else -1310*r
                    for (x,y),r in site.items())
            gap=6026*s+1310*(s!=4)-lhs
            assert gap>=0,(m,n,s,t,i,j,gap)
            slack[s,t]=min(slack.get((s,t),gap),gap)
            placements[s,t]+=1
print("Rectangle counts",sorted(placements.items()),"total",sum(placements.values()))
print("Minimum slacks",sorted(slack.items()))
print("PASS")

