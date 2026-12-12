"""Direct integer checks. No external files or solvers required.
Run: python -I -S -B flux.py
"""
from collections import Counter
from itertools import product

if not __debug__:
    raise RuntimeError("Enable assertions")
R=range(46)
T={(u,v) for u,v in product(range(-3,4),repeat=2) if abs(u)+abs(v) in (0,3)}
B={"V":{(0,j) for j in range(4)}, "H":{(j,0) for j in range(4)}}
F={a:{(i+u,j+v) for i,j in B[a] for u,v in T} for a in B}
parameters={"V":(1,7,0,3),"H":(7,1,6,6)}
tests={"V":[((3,10,17,24),12,6,2),((3,17,24),9,4,2)],
       "H":[((42,),6,2,1),((36,42),11,3,2)]}

def checks(a):
    alpha,beta,center_flux,mx=parameters[a]
    def label(x,y):
        return (alpha*x+beta*y)%46
    assert len(T)==13 and len(F[a])==46
    assert F[a]=={(i+u,j+v) for i,j in B[a]
                  for u,v in product(range(-3,4),repeat=2) if abs(u)+abs(v)<=3}
    assert sum(i for i,j in B[a])==center_flux
    assert {label(i,j) for i,j in F[a]}==set(R)
    U={label(i,j):i for i,j in F[a]}
    assert max(U.values())==mx
    print(a,"U =",[U[r] for r in R])
    print(a,"maximizers =",[r for r in R if U[r]==mx])
    J=[max(U[r]-U[(r+d)%46] for r in R) for d in R]
    assert J[0]==0 and min(J[1:])==1
    print(a,"J =",J)
    means=[sum(U[r] for r in R if r%2==e) for e in (0,1)]
    assert means==([0,0] if a=="V" else [46,23])
    opp=[max(U[r]-means[(r+t)%2]//23 for r in R) for t in (0,1)]
    assert opp==([3,3] if a=="V" else [4,5])
    print(a,"opposite-hand normalized costs =",opp)
    wrong=F["H" if a=="V" else "V"]
    for A,total,bound,single in tests[a]:
        assert sum(U[r] for r in A)==total
        for shape,expected in [(wrong,bound),(T,single)]:
            hist=Counter(label(i,j) for i,j in shape)
            assert max(sum(hist[(r-z)%46] for r in A) for z in R)==expected
        print(a,"residues",A,"sum U",total,"max wrong",bound,"max single",single)
    # A finite check of the clamp: include anchors -mx,...,9.
    # A point at x in 0,...,6 cannot use an anchor farther right.
    def anchor(x,t):
        return next(y for y in R if label(x,y)==t)
    def sites(x,t,clamp=False):
        y=anchor(x,t)
        if clamp:
            x=max(0,x)
        return {(x+i,(y+j)%46) for i,j in B[a]}
    def hits(D,x,y):
        return any((x+i,(y+j)%46) in D for i,j in T)
    D=set()
    for x in range(-mx,10):
        add=sites(x,0,True)
        assert not D&add
        D.update(add)
    assert all(hits(D,x,y) for x,y in product(range(7),R))
    print(a,"clamp K/q =",4*mx-center_flux)
    # For jumps d=t_R-t_L all relevant seam centers lie in [-15,15].
    # Outside the tested slab the half-infinite lattices alone suffice.
    overlaps=[]
    for d,h in enumerate(J):
        L=set().union(*(sites(i,0) for i in range(-18,0)))
        G=set().union(*(sites(i,d) for i in range(-h,19)))
        assert all(hits(L|G,x,y) for x,y in product(range(-10,11),R))
        expected=0
        for k in range(-3,4):
            if d==(7*k)%46:
                expected=(4-abs(k))*(h if a=="V" else max(0,h+k))
        assert len(L&G)==expected
        if expected:
            overlaps.append((d,expected,4*h-expected))
    print(a,"overlapping seams (d, shared, K/q) =",overlaps)

for a in ("V","H"):
    checks(a)
print("All residue, clamp and jump checks passed.")

