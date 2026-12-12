from contextlib import redirect_stdout
from io import StringIO
from pathlib import Path
from runpy import run_path
with redirect_stdout(StringIO()):
    inp = run_path(str(Path(__file__).with_name("boundary.py")))
S,L,B = (inp[k] for k in ("S","L","B"))
M = {s: [int(z,16) for z in v.split()] for s,v in inp["masks"].items()}
for m,n in [(18,18), (18,19), (19,18), (19,22), (26,31), (46,47)]:
    weights=[]
    U={(x,y) for x in range(m) for y in range(n)}
    for t in range(46):
        D=set()
        for x,y in U:
            r=(x+7*y-t)%46
            c=(21-r)%46
            if (r in S or x<4 and r in L[x] or m-1-x<4 and c in L[m-1-x]
                or y<4 and r in B[y] or n-1-y<4 and c in B[n-1-y]):
                D.add((x,y))
        for ox,dx in [(0,1),(m-1,-1)]:
            for oy,dy in [(0,1),(n-1,-1)]:
                p=(ox+7*oy-t)%46
                if dx==-1: p=(21-p)%46
                mask=M[dx*dy][p]
                for i in range(6):
                    for j in range(6):
                        z=(ox+dx*i,oy+dy*j)
                        if (mask>>(6*i+j))&1: D.add(z)
                        else: D.discard(z)
        C=set(D)
        for x,y in D:
            for u in range(-3,4):
                for v in {3-abs(u),abs(u)-3}:
                    C.add((x+u,y+v))
        assert U<=C,(m,n,t,U-C)
        weights.append(len(D))
    assert min(weights)<=(2*m*n+10*(m+n)-3)//23
    print(m,n,min(weights),(2*m*n+10*(m+n)-3)//23)
