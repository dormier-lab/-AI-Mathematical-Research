"""Exact local tables and integer prices for an arbitrary-depth side test.
Run python -I -S -B compact13.py without optimization. See COMPACT13.md.
"""
from collections import Counter
from itertools import product, combinations

if not __debug__:
    raise RuntimeError("Enable assertions")

def norm(v):
    return abs(v[0])+abs(v[1])

def add(v,w):
    return (v[0]+w[0],v[1]+w[1])

def sub(v,w):
    return (v[0]-w[0],v[1]-w[1])

def move(F,z):
    return {add(t,z) for t in F}

def ring(r):
    return {t for t in product(range(-r,r+1),repeat=2) if norm(t)==r}

O=(0,0)
E=ring(1)
T={O}|ring(3)
H=T|ring(2)
Z=ring(2)|ring(4)
I={z:T&move(T,z) for z in Z}

def raw(c,D):
    return move(T,c)&set().union(*(move(T,z) for z in D-{c}))

def local():
    # A non-bent receiver with at most two raw incidences starts a chain.
    assert len(Z)==24 and min(map(len,I.values()))==2
    assert min(len(I[a]|I[b]) for a,b in combinations(Z,2))>2
    for z in Z:
        if len(I[z])>2:
            continue
        mandatory=E-move(T,z)
        if any(a!=b and a!=(-b[0],-b[1]) for a,b in combinations(mandatory,2)):
            continue
        assert any(z==(2*i,2*j) and (i,j) in mandatory for i,j in E)
    print("Non-bent low centers: all 24 witnesses and 276 pairs checked.")

    # Donors to bent receivers have enough inward choices.
    for a in E:
        choices=[]
        for b in E:
            if a==b or a==(-b[0],-b[1]):
                continue
            overlap=move(T,a)&move(T,b)
            assert len(overlap)==6 and len(overlap&ring(2))==3
            choices.append(overlap&ring(2))
        assert len(set.union(*choices))==5
    print("Bent transfers: 3 near choices per perpendicular pair, 5 for both.")

    # Triple middle's two lateral neighbors. The right end is low.
    l=(-1,0); r=(1,0); P={l,O,r}
    allowed={z for z in Z if all(norm(sub(z,u))>1 for u in P)}
    up={z for z in allowed if (0,1) in move(T,z)}
    down={z for z in allowed if (0,-1) in move(T,z)}
    assert len(up)==len(down)==8
    good=[]
    for a,b in product(up,down):
        D=P|{a,b}
        if len(raw(r,D))<=2 and len(raw(l,D))<=3:
            good.append((a,b))
    assert good==[((0,4),(0,-4))]
    D=P|{(0,4),(0,-4)}
    assert raw(O,D)=={(i,j) for i in (-1,1) for j in (-2,2)}
    assert all(len(raw(z,D))==2 for z in [l,r])
    # A proposed fourth-step donor is isolated if both ends are low.
    for z in move(E,(0,4)):
        assert max(len(raw(c,D|{z})) for c in [l,r])>2
    # Two positive-direction donor requests at one site cannot coexist.
    # D's first triple is below (0,4); the other is to its left.
    Q={(-4,4+j) for j in (-1,0,1)}
    assert max(len(raw(c,D|Q)) for c in [l,r])>2
    # Isolated donor with a selected axial-four witness needs raw count >=4.
    axial=(4,0)
    extra={z for z in Z-{axial} if len(I[z]|I[axial])<=3}
    assert len(extra)==6 and len(set.union(*(I[z]-I[axial] for z in extra)))==6
    assert all(len(I[z]-I[axial])==1 for z in extra)
    assert all(E-(move(T,z)|move(T,axial)) for z in extra)
    print("Straight triples: 64 lateral pairs; unique low pair, donor tests passed.")

def tail():
    # An unreflected representative of each orientation; reflected
    # displacement histograms are symmetric as well.
    for a in (1,7):
        line=[(0,j) if a==1 else (j,0) for j in range(4)]
        bar=set(line)
        s={0,7,14,21}
        residue=lambda z:(a*z[0]+(8-a)*z[1])%46
        assert {residue(c) for c in line}==s
        footprint=set.union(*(move(T,c) for c in line))
        assert len(footprint)==len(set(map(residue,footprint)))==46
        for c in line:
            assert all((residue(z) in s)==(z in bar) for z in move(E,c))
        assert max(sum(t in move(T,c) for c in line) for t in footprint)==2
        packets=[raw(c,bar) for c in line]
        assert list(map(len,packets))==[4,2,2,4]
        donation=(2,1) if a==1 else (1,2)
        for src,dst,t in [(0,1,donation),(3,2,sub(line[3],donation))]:
            assert t in packets[src] and t not in packets[dst]
            packets[src].remove(t)
            packets[dst].add(t)
        assert all(len(packet)==3 for packet in packets)
        histogram=Counter(t[0]-c[0] for c,packet in zip(line,packets) for t in packet)
        assert all(histogram[d]==histogram[-d] for d in histogram)
        print("Pure tail a",a,"assigned normal displacement counts",sorted(histogram.items()))

# Target prices: 13 columns, normal depth 0 through 9. Thereafter 52.
Q=[
    [0,0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,0,0,0,0,0,0,0,0,0],
    [0,0,0,0,285,0,0,356,356,0,0,285,0],
    [247,0,247,71,0,0,0,0,0,0,0,0,45],
    [129,91,103,0,156,0,0,0,0,0,0,156,0],
    [0,0,0,18,0,34,0,0,0,0,34,0,18],
    [0,0,0,0,69,52,0,0,0,0,52,69,0],
    [52,43,52,35,52,52,52,52,52,52,52,52,35],
    [35,0,35,52,52,52,52,52,52,52,52,52,52],
]
def price(z):
    x,y=z
    if x<0:return 0
    return Q[x][y%13] if x<10 else 52

def bill(c):
    return sum(map(price,move(T,c)))

def lowprice(c):
    distinct=sum(sorted(map(price,move(H,c)))[:3])
    doubled=min(2*price(add(c,(i+2*j,j+2*i)))+price(add(c,(i-2*j,j-2*i)))
                for i,j in E)
    # Include the reversed multiplicity for the very same chain.
    reverse=min(price(add(c,(i+2*j,j+2*i)))+2*price(add(c,(i-2*j,j-2*i)))
                for i,j in E)
    return min(distinct,doubled,reverse)

def prices():
    assert len(Q)==10 and all(len(row)==13 and min(row)>=0 for row in Q)
    assert max(bill(c) for c in product(range(5,10),range(13)))<=598
    assert max(2*bill(c)-lowprice(c) for c in product(range(10,14),range(13)))<=1196
    shift=sum(map(sum,Q))-52*10*13
    assert shift==-2664
    C={(0,0),(0,1),(0,2),(4,1)}
    A=C|{(2,7),(2,8),(4,7),(4,8)}
    B=C|{(3,y) for y in range(6,10)}
    alpha=shift+sum(598-bill(c) for c in A)
    beta=shift+sum(598-bill(c) for c in B)
    assert (alpha,beta)==(2120,838)
    assert 2*alpha+beta>3*26*65
    penalty=min(598-bill(c) for c in product(range(5),range(13)))
    assert penalty==-320 and alpha+penalty>26*65
    print("Weighted center caps passed; target offset",shift)
    print("Front A",alpha,"B",beta,"2A+B",2*alpha+beta,"versus",3*26*65)
    print("Minimum price of an extra center in the first five rows",penalty)
    print("PASS")

if __name__=="__main__":
    local()
    tail()
    prices()
