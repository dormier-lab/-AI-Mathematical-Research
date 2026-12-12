"""An exact finite obstruction inside a free 12-by-46 window.
All coverage and certificate arithmetic is integer. Python 3, no solver.
"""
from pathlib import Path
import json
from itertools import product

if not __debug__:
    raise RuntimeError("Enable assertions")
S={0,7,14,21}
T={(0,0)}|{(u,v) for u,v in product(range(-3,4),repeat=2) if abs(u)+abs(v)==3}
# Tangential residues modulo 46, by normal depth 0 through 11.
ROWS=[
    [0,7,15,21,25,29,39],[0,7,9,11,18,32,39],[0,7,15,24,26,32,39],
    [0,17,19,32,39],[25,32,39],[11,18,25,32],[4,11,18,25],
    [4,11,18,43],[4,11,36,43],[4,29,36,43],[22,29,36,43],[15,22,29,36]]
PINS={(0,7),(0,15),(1,7),(1,9),(1,11),(1,18),(2,15),(3,17),
      (5,11),(5,18),(6,11),(7,11),(8,11)}
HOLE=(0,35)
WITNESSES=sorted((u,35+v) for u,v in T if u>=0)
# Actual integer coordinates, no wrapping in the lower-bound calculation.
lift=lambda y:(y-12)%46+12
BOX=set(product(range(12),range(12,58)))
INTERIOR=set(product(range(15),range(15,55)))
PIN={(x,lift(y)) for x,y in PINS}

def tail(x,y):
    return x>=12 and (7*x+y)%46 in S

def incident(t):
    x,y=t
    return {(x+u,y+v) for u,v in T if x+u>=0}

def residual(W):
    forced=PIN|{W}
    assert W in WITNESSES and W not in PIN and forced<=BOX
    result={}
    for t in sorted(INTERIOR):
        A=incident(t)
        if A&forced or any(tail(x,y) for x,y in A):
            continue
        row={(x,y) for x,y in A if x<12}
        assert row and row<=BOX
        result[t]=row
    return result

def verify():
    D={(x,y) for x,row in enumerate(ROWS) for y in row}
    assert len(D)==57 and len(PINS)==13 and PINS<=D
    assert len(T)==13 and len(WITNESSES)==8
    assert incident(HOLE)==set(WITNESSES)
    assert all(any((r+7*u+v)%46 in S for u,v in T) for r in range(46))
    def holes(A):
        return {(x,y) for x,y in product(range(15),range(46))
                if not any((i,j%46) in A or tail(i,j) for i,j in incident((x,y)))}
    assert holes(D)=={HOLE}
    print("Centers 57; unique uncovered target",HOLE)
    print("Forced witness alternatives",WITNESSES)
    cert=json.loads(Path(__file__).with_name("duals.json").read_text())
    scale=cert["scale"]
    assert type(scale)==int and scale>0
    assert len(cert["cases"])==8
    minimum=None
    for W,item in zip(WITNESSES,cert["cases"]):
        assert tuple(item["witness"])==W
        assert not holes(D|{W})
        demands=residual(W)
        coeff=item["weights"]
        assert len(coeff)==len(demands)
        assert all(type(z)==int and z>=0 for z in coeff)
        load={c:0 for c in BOX}
        for z,cover in zip(coeff,demands.values()):
            for c in cover:
                load[c]+=z
        L=max(load.values());total=sum(coeff)
        assert L<=scale and total>43*scale
        minimum=total if minimum is None else min(minimum,total)
        print(W,"residual demands",len(coeff),"max load",L,"weight",total,
              "budget",43*scale)
    print("Minimum weight",minimum,"at scale",scale)
    print("Each forced branch: at least 13 + 1 + 44 = 58 centers; 58 suffice.")

if __name__=="__main__":
    verify()

