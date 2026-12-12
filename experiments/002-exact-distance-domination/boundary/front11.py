"""Exact replay of the 11-period outer-subcover obstruction.
Run python3 -B -S front11.py with front11.b64 in the same directory.
Optional --assignments prints the witness choice for every small profile.
No LP solver or nonstandard package is needed.
"""
from base64 import b64decode
from collections import Counter
from hashlib import sha256
from itertools import product
from pathlib import Path
import json
import sys
import zlib

P = 506
W = 17
SCALE = 10000
THRESHOLD = {1:8586286, 7:8596286}
T = [(0,0)]+[(u,v) for u,v in product(range(-3,4),repeat=2)
             if abs(u)+abs(v)==3]
S = {0,7,14,21}
MASK = (1<<11)-1
END = sum(1<<(11*x+10) for x in range(5))
ROT = [[((m<<s)|(m>>(11-s)))&MASK for s in range(11)] for m in range(1<<11)]


def require(ok,*args):
    if not ok:
        raise ValueError(args)


def unpack():
    data = Path(__file__).with_name("front11.b64").read_bytes()
    raw = zlib.decompress(b64decode(b''.join(data.split()),validate=True))
    return json.loads(raw)


def rows(a,seed=None):
    """Residual target order for decoding each witness array."""
    def known(x,y):
        if x>=W:
            return (a*x+(8-a)*y)%46 in S
        return seed is not None and (x,y%11) in seed

    p = P if seed is not None else 46
    for x,y in product(range(0 if seed is not None else 8,W+3),range(p)):
        if not any(known(x+u,y+v) for u,v in T):
            yield x,y


def table(values):
    """All subset charges for the eleven residues of a fixed depth."""
    price = [0]*(1<<11)
    for m in range(1,1<<11):
        lead = m&-m
        price[m] = values[lead.bit_length()-1]+price[m^lead]
    return price


def validate(case):
    a = case["a"]
    require(a in THRESHOLD and case["scale"]==SCALE)
    small = "far" not in case
    p = P if small else 46
    seed = set(map(tuple,case["F"])) if small else None
    if small:
        require(case["w"]==W and all(0<=x<5 and 0<=y<11 for x,y in seed))
    targets = list(rows(a,seed))
    weights = case["weights"] if small else case["far"]
    require(len(weights)==len(targets))
    load = [[0]*p for _ in range(W)]
    sums = [[0]*11 for _ in range(8)]
    for (x,y),b in zip(targets,weights):
        require(type(b) is int and b>=0)
        if x<8:
            sums[x][y%11]+=b
        for u,v in T:
            if 0<=x+u<W:
                load[x+u][(y+v)%p]+=b
    require(max(map(max,load))<=SCALE)
    # The first two layers are always covered by the actual subcover.
    # No positive charge is allowed there, regardless of the seed.
    require(not any(sums[0]+sums[1]))
    if not small:
        return 9*46*SCALE+11*sum(weights)
    return sum(weights), [table(vals) for vals in sums[2:]]


def canonical(q):
    """Smallest 55-bit code under a common translation in the five rows."""
    r = q
    for _ in range(10):
        r = ((r&~END)<<1)|((r&END)>>10)
        if r<q:
            return False
    return True


def profiles(raw):
    """All inclusion-minimal covers of depths 0 and 1 of size at most 8."""
    top = []
    rest = []
    for x,y in product(range(5),range(11)):
        z = sum(1<<(11*(x+u)+(y+v)%11) for u,v in T if x+u>=0)
        top.append(z&((1<<22)-1))
        rest.append(z>>22)
    require(max(m.bit_count() for m in top)==5)
    options = [[i for i in range(55) if top[i]>>j&1] for j in range(22)]

    def rec(missing,multiple,blocked,chosen,code,extra):
        if not missing:
            if any(not (top[i]&~multiple) for i in chosen):
                return
            raw[len(chosen)]+=1
            if canonical(code):
                yield code,[(extra>>(11*i))&MASK for i in range(6)]
            return
        if missing.bit_count()>5*(8-len(chosen)):
            return
        j = (missing&-missing).bit_length()-1
        for i in options[j]:
            if blocked>>i&1:
                continue
            blocked |= 1<<i
            yield from rec(missing&~top[i],multiple|(top[i]&~missing),
                           blocked,chosen+[i],code|(1<<i),extra|rest[i])

    yield from rec((1<<22)-1,0,0,[],0,0)


def witness(k,rotations,certs,goal):
    for i,(total,(t2,t3,t4,t5,t6,t7)) in enumerate(certs):
        budget = 46*k*SCALE+total
        if budget<goal:
            continue
        for j,(b,c,d,e,f,g) in enumerate(rotations):
            value = budget-t2[b]-t3[c]-t4[d]-t5[e]-t6[f]-t7[g]
            if value>=goal:
                return i,j,value
    raise ValueError("uncovered profile",k,rotations[0])


def main():
    emit = sys.argv[1:]==["--assignments"]
    require(emit or len(sys.argv)==1)
    certs = {a:[] for a in THRESHOLD}
    deep = {}
    for case in unpack():
        a = case["a"]
        result = validate(case)
        if "far" in case:
            require(a not in deep)
            deep[a]=result
        else:
            certs[a].append(result)
    for a in THRESHOLD:
        require(deep[a]>=THRESHOLD[a])
        print("orientation",a,"small duals",len(certs[a]),
              "deep scaled bound",deep[a],"scale",SCALE)
    raw = Counter()
    reduced = Counter()
    least = dict(deep)
    chosen = {a:Counter() for a in THRESHOLD}
    digest = sha256()
    for code,goal_masks in profiles(raw):
        k=code.bit_count()
        reduced[k]+=1
        rotations = list(zip(*(ROT[m] for m in goal_masks)))
        for a,limit in THRESHOLD.items():
            i,j,value=witness(k,rotations,certs[a],limit)
            least[a]=min(least[a],value)
            chosen[a][i]+=1
            line=f"{code} {a} {i} {j} {value}\n"
            digest.update(line.encode("ascii"))
            if emit:
                print(line,end="")
    print("minimal profiles",sorted(raw.items()))
    print("up to translation",sorted(reduced.items()),"total",sum(reduced.values()))
    require(raw==Counter({5:11,6:2024,7:60841,8:448778}))
    require(reduced==Counter({5:1,6:184,7:5531,8:40798}))
    print("assignment SHA256",digest.hexdigest())
    for a,limit in THRESHOLD.items():
        require(least[a]>=limit>858*SCALE)
        print("orientation",a,"used",len(chosen[a]),"minimum scaled bound",
              least[a],"benchmark",858*SCALE)
    print("PASS")


if __name__=="__main__":
    main()

