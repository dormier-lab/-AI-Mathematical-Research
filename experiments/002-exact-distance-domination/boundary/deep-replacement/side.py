"""Exact min-plus transducer for side replacements with an unchanged bulk.
No dependencies outside Python 3's standard library. Run without -O.
Usage: python -I -S -B side.py 3 4 5 6
"""
import sys

S = {0, 7, 14, 21}
T = [(0, 0)] + [(u, v) for u in range(-3,4) for v in range(-3,4)
                if abs(u)+abs(v) == 3]
WITNESS = {
    # Entries are j mod 46, by depth 0,1,2. NOT residues of ad+bj.
    1: [{0,1,2,3}, {13,14,15,16,19,20,21,22,33,34,35,36},
        {8,9,26,27,28,29}],
    7: [{0,13,14,15,21,22,23,39}, {0,6,7,14,25,30,31,32,33,39},
        {0,6,7,39}]
}

def check_upper(a):
    b = 8-a
    def in_cover(d,j):
        if d < 0:
            return False
        return j%46 in WITNESS[a][d] if d < 3 else (a*d+b*j)%46 in S
    assert sum(map(len,WITNESS[a])) == 22
    # From depth 6 on only the undisturbed bulk matters.
    assert all(any(in_cover(d+u,j+v) for u,v in T)
               for d in range(6) for j in range(46))
    assert all(any((r+a*u+b*v)%46 in S for u,v in T) for r in range(46))
    print("upper: a =",a,"width 3 added surplus = 22 - 12 = 10")

def events(a,w):
    b = 8-a
    length = 46*w
    hit = [0]*length
    end = [0]*length
    for j in range(46):
        for d in range(w+3):
            if any(d+u >= w and (a*(d+u)+b*(j+v))%46 in S for u,v in T):
                continue
            bit = 1 << (j*(w+3)+d)
            idx = [(j+v)*w+d+u for u,v in T if 0 <= d+u < w]
            assert idx and max(idx)-min(idx) < length
            for i in idx:
                hit[i%length] |= bit
            # Find the last witness BEFORE reducing modulo the period.
            end[max(idx)%length] |= bit
    events_list = list(zip(hit,end))
    initial = 0
    for h,e in events_list:
        initial = (initial | h) & ~e
    return events_list, initial

def period(dp,events_list):
    for h,e in events_list:
        nxt = {}
        for m,cost in dp.items():
            n = (m|h) & ~e
            if cost+1 < nxt.get(n,10**9):
                nxt[n] = cost+1
            if (m&e) == e:
                n = m & ~e
                if cost < nxt.get(n,10**9):
                    nxt[n] = cost
        dp = nxt
    return dp

def check_lower(a,w):
    es,initial = events(a,w)
    dp = {initial:0}
    total = 0
    for k in range(1,6):
        nxt = period(dp,es)
        step = min(nxt.values())
        total += step
        nxt = {m:n-step for m,n in nxt.items()}
        print("lower:",a,w,"pass",k,"cost",total,"step",step,
              "states",len(nxt),"full vector stable",nxt == dp,flush=True)
        if dp == nxt:
            assert step == 4*w+10
            return
        dp = nxt
    raise AssertionError("no one-period fixed profile found")

if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions")
    for a in (1,7):
        check_upper(a)
    for w in (list(map(int,sys.argv[1:])) or [3,4,5,6]):
        assert 3 <= w <= 6
        for a in (1,7):
            check_lower(a,w)

