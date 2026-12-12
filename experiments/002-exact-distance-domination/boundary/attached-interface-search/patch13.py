"""An exact block-cost strengthening of COMPACT13.md. Needs compact13.py.
Run python -I -S -B patch13.py; no external packages.
"""
from functools import lru_cache
from importlib.util import spec_from_file_location, module_from_spec
from itertools import product
from pathlib import Path

if not __debug__:
    raise RuntimeError("Enable assertions")
spec=spec_from_file_location("compact13", Path(__file__).with_name("compact13.py"))
base=module_from_spec(spec)
spec.loader.exec_module(base)
T=base.T
H=base.H

Q=[
    [0,0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,37,0,0,42,42,0,0,35,0],
    [13,0,17,3,0,0,0,0,0,0,0,0,0],
    [4,0,8,0,15,0,0,0,0,0,0,15,0],
    [0,0,0,0,0,3,0,0,0,0,3,0,0],
    [0,0,0,4,6,6,0,3,3,0,6,6,2],
    [5,0,4,6,6,6,6,6,6,6,6,6,6],
    [6,0,6,6,6,6,6,6,6,6,6,6,6],
]
C={(0,0),(0,1),(0,2),(4,1)}
A=C|{(2,7),(2,8),(4,7),(4,8)}
B=C|{(3,y) for y in range(6,10)}

def f(x,y):
    if x<0:return 0
    return Q[x][y%13] if x<10 else 6

def cost(c):
    x,y=c
    value=138-2*sum(f(x+i,y+j) for i,j in T)
    if x>=10:
        L=sum(sorted(f(x+i,y+j) for i,j in H)[:3])
        for i,j in base.E:
            a=f(x+i+2*j,y+j+2*i)
            b=f(x+i-2*j,y+j-2*i)
            L=min(L,2*a+b,a+2*b)
        value+=L
    return value

def patch():
    base.local()
    base.tail()
    assert len(Q)==10 and all(len(row)==13 and min(row)>=0 for row in Q)
    assert min(cost(c) for c in product(range(5,14),range(13)))>=0
    offset=2*(sum(map(sum,Q))-6*10*13)
    a=offset+sum(map(cost,A))
    b=offset+sum(map(cost,B))
    assert (offset,a,b)==(-732,360,60)
    print("twice target offset",offset,"front terms A",a,"B",b)
    def residual(F):
        return [(x,y) for x,y in product(range(4,8),range(-2,5))
                if not any((x+i,(y+j)%13) in F for i,j in T)]
    goals=residual(A)
    assert goals==residual(B) and len(goals)==20
    # A and B have identical coverage here; also check all three-block choices.
    for left,mid,right in product((A,B),repeat=3):
        F={(i,j+13*h) for h,G in [(-1,left),(0,mid),(1,right)] for i,j in G}
        assert all(not any((x+i,y+j) in F for i,j in T) for x,y in goals)
    print("targets by depth",[[y for i,y in goals if i==x] for x in range(4,8)])
    moves=sorted({(x+i,y+j) for x,y in goals for i,j in T if x+i>=5})
    assert all(5<=x<=10 and -5<=y<=7 for x,y in moves)
    masks={c:sum(1<<j for j,t in enumerate(goals) if base.sub(t,c) in T) for c in moves}
    choices=[[c for c in moves if masks[c]&(1<<i)] for i in range(len(goals))]
    prices={c:cost(c) for c in moves}
    @lru_cache(None)
    def solve(s):
        if not s:return 0
        first=(s&-s).bit_length()-1
        return min(prices[c]+solve(s&~masks[c]) for c in choices[first])
    best=solve((1<<len(goals))-1)
    assert best>=150
    print("candidate centers",len(moves),"states including empty",solve.cache_info().currsize,"minimum",best)
    print("A",a+best,"B",b+best,"test 3A+2B",3*a+2*b+5*best,"benchmark",5*6*65)
    assert 3*a+2*b+5*best>=5*6*65
    print("PASS")

if __name__=="__main__":
    patch()
