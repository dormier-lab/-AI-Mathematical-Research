"""Finite local verifier for the positive interface-cost argument.
Run: python -I -S -B wall.py
"""
from itertools import product
from functools import lru_cache

if not __debug__:
    raise RuntimeError("Enable assertions")
T={(i,j) for i,j in product(range(-3,4),repeat=2) if abs(i)+abs(j) in (0,3)}
B={0:{(0,k) for k in range(4)},1:{(k,0) for k in range(4)}}
F={a:{(i+u,j+v) for i,j in B[a] for u,v in T} for a in B}

def move(X,i,j):
    return {(x+i,y+j) for x,y in X}

def axis4():
    # A singleton with a selected axial-four witness cannot have h<=3.
    O=T & move(T,4,0)
    N={(1,0),(-1,0),(0,1),(0,-1)}
    by_extra={}
    for i,j in product(range(-4,5),repeat=2):
        if abs(i)+abs(j) not in (2,4) or (i,j)==(4,0):
            continue
        X=move(T,i,j)
        if len(O|(T&X))<=3:
            delta=frozenset((T&X)-O)
            assert len(delta)==1 and delta not in by_extra
            assert ((X|move(T,4,0))&N)!=N
            by_extra[delta]=(i,j)
    assert len(by_extra)==6
    print("axial-four singleton: six distinct single extra overlaps; none suffice")

def contacts(a,j,r,c):
    # The central tile is F[a]. Its horizontal section at height j
    # runs from min(row) to max(row), with two adjacent contacts.
    C=F[a]
    row=sorted(x for x,y in C if y==j)
    assert row==list(range(row[0],row[-1]+1))
    L=(row[0]-1,j); R=(row[-1]+1,j)
    E={(x+u,y+v) for x,y in C for u,v in product(range(-c,c+1),repeat=2)
       if abs(u)+abs(v)<=c and abs(y+v-j)<=r}
    U=E-C
    assert L in U and R in U
    bit={z:1<<i for i,z in enumerate(sorted(U))}
    candidates={}
    # A translated tile meeting the patch covers some z in U.
    # This enumerates both orientations through every such z.
    for x,y in sorted(U):
        for b in (0,1):
            for u,v in sorted(F[b]):
                key=(x-u,y-v,b)
                if key not in candidates:
                    H=move(F[b],x-u,y-v)&E
                    candidates[key]=0 if H&C else sum(bit[z] for z in H)
    choices={z:sorted({h for h in candidates.values() if h&bit[z]}) for z in bit}
    left=[k for k,h in candidates.items() if h&bit[L]]
    right=[k for k,h in candidates.items() if h&bit[R]]
    # A tile cannot cover both contacts: its row is an interval
    # and it would intersect the central tile at height j.
    assert not (set(left)&set(right))
    @lru_cache(None)
    def feasible(mask):
        if not mask:
            return True
        best=None
        for z,b in bit.items():
            if b&mask:
                options=[h for h in choices[z] if h&mask==h]
                if not options:
                    return False
                if best is None or len(options)<len(best):
                    best=options
        return any(feasible(mask^h) for h in best)
    full=(1<<len(U))-1
    answer=set()
    for A,D in product(left,right):
        u,v=candidates[A],candidates[D]
        if not u&v and feasible(full^u^v):
            answer.add((A,D))
    assert answer
    if r==4:
        assert all(A[2]==D[2]==a for A,D in answer)
    else:
        expected=set()
        for sign in (-1,1):
            def canonical(z):
                alpha,beta=((1,7) if a==0 else (7,1))
                anchors={(z[0]-x,z[1]-y,a) for x,y in F[a]
                         if (alpha*(z[0]-x)+sign*beta*(z[1]-y))%46==0}
                assert len(anchors)==1
                K=next(iter(anchors))
                assert 0<abs(K[0])<23
                return K
            expected.add((canonical(L),canonical(R)))
        assert len(expected)==2 and answer==expected
    return len(answer),feasible.cache_info().misses

def main():
    axis4()
    for r,c in [(4,9),(6,3)]:
        for a in (0,1):
            rows=sorted({y for x,y in F[a]})
            ans=[contacts(a,j,r,c) for j in rows]
            print("r",r,"c",c,"type","HV"[1-a],"pair counts",[x for x,y in ans],
                  "subproblems",sum(y for x,y in ans))
    for a in (0,1):
        assert len(F[a])==46
        assert 2*sum(x for x,y in F[a])==23*sum(x for x,y in B[a])
    print("Contact, moment, and singleton checks passed.")

if __name__=="__main__":
    main()

