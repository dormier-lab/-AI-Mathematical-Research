"""Integer proof for a mixed 13-site front against either standard tail.
Run: python -I -S -B front13.py. No LP software is used for replay.
"""
from pathlib import Path
from itertools import product
import json

if not __debug__:
    raise RuntimeError("Enable assertions")
P=598
S={0,7,14,21}
T={(0,0)}|{(u,v) for u,v in product(range(-3,4),repeat=2) if abs(u)+abs(v)==3}
C={(0,0),(0,1),(0,2),(4,1)}
A=C|{(2,7),(2,8),(4,7),(4,8)}
B=C|{(3,y) for y in range(6,10)}
U=A|B

def front_check():
    assert len(A)==len(B)==8 and len(U)==12
    # For columns 0..12, only the previous, current, and next blocks matter.
    for left,mid,right in product((A,B),repeat=3):
        F={(i,j+13*h) for h,G in [(-1,left),(0,mid),(1,right)] for i,j in G}
        holes=[{y for y in range(13) if not any((x+u,y+v) in F for u,v in T)}
               for x in range(5)]
        assert holes[:3]==[set()]*3
        assert holes[3]==(set() if mid==B else {4,7,8,11})
        assert holes[4]=={0,2,3,12}
    print("Eight local front triples checked; rows 0,1,2 always covered.")

def optimistic(x,y,a,w):
    if x>=w:
        return (a*x+(8-a)*y)%46 in S
    return (x,y%13) in U

def residual(a,w):
    assert a in (1,7) and w>=5
    assert P%46==P%13==0
    assert all(any((r+a*u+(8-a)*v)%46 in S for u,v in T) for r in range(46))
    cells=[]
    for x,y in product(range(w+3),range(P)):
        if any(optimistic(x+u,y+v,a,w) for u,v in T):
            continue
        row=sorted((x+u)*P+(y+v)%P for u,v in T if 0<=x+u<w)
        assert row
        cells.append(row)
    return cells

def check(case):
    a=case["a"]
    w=case["width"]
    scale=case["scale"]
    assert a in (1,7) and type(w)==int and type(scale)==int and scale>0
    rows=residual(a,w)
    weights=case["weights"]
    assert len(weights)==len(rows)
    load=[0]*(w*P)
    for weight,row in zip(weights,rows):
        assert type(weight)==int and weight>=0
        for c in row:
            load[c]+=weight
    assert max(load)<=scale
    total=sum(weights)
    front=8*(P//13)
    free_bulk=4*(w-5)*(P//46)
    target=(4*w+10)*(P//46)
    assert target-front-free_bulk==22
    assert total>(target-front)*scale
    rounded=(total+scale-1)//scale
    print("a",a,"width",w,"targets",len(rows),"load",max(load),"scale",scale,
          "weight",total,"unscaled budget",target-front)
    print("period 598: front",front,"other centers >=",rounded,
          "transition excess >=",rounded-free_bulk,
          "total >=",front+rounded,"benchmark",target)
    return a,w

if __name__=="__main__":
    front_check()
    data=json.loads(Path(__file__).with_name("front13.json").read_text())
    tested=[check(c) for c in data]
    assert set(tested)>={(1,16),(7,16)}

