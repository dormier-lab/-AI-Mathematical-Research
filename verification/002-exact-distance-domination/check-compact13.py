"""Audit of the local redistribution and tariff in compact13.py.
Read only the literal 10x13 table. No proof routine is imported.
"""
from collections import Counter
import ast
import sys
from itertools import product,combinations

if not __debug__:
    raise RuntimeError("Enable assertions")
with open(sys.argv[1]) as f:
    code=ast.parse(f.read())
q,=[ast.literal_eval(t.value) for t in code.body if isinstance(t,ast.Assign)
    and len(t.targets)==1 and getattr(t.targets[0],'id',None)=='Q']
assert len(q)==10 and all(len(r)==13 and all(type(v)==int and v>=0 for v in r) for r in q)

zero=(0,0)
def d(z,w=zero):
    return abs(z[0]-w[0])+abs(z[1]-w[1])

def plus(a,b):
    return a[0]+b[0],a[1]+b[1]

def times(k,a):
    return k*a[0],k*a[1]

def disk(z,steps):
    k=max(steps)
    x,y=z
    return {(i,j) for i in range(x-k,x+k+1) for j in range(y-k,y+k+1)
             if d((i,j),z) in steps}

def visible(z,centers):
    return any(d(z,c) in (0,3) for c in centers)

def raw(z,centers):
    return {t for t in disk(z,{0,3}) if visible(t,centers-{z})}

N=disk(zero,{1})
W=disk(zero,{2,4})
def bent(z):
    return any(a[0]==0 for a in z) and any(a[1]==0 for a in z)

# Inspect all sets of forced neighbor centers after admitting at most
# two raw labels. Two simultaneous norm-2/4 witnesses never fit.
assert all(len(raw(zero,{zero,c,e}))>2 for c,e in combinations(W,2))
eligible=0
for v in [set()]+[{u} for u in W]:
    if len(raw(zero,{zero}|v))>2: continue
    for flags in product([False,True],repeat=4):
        nbrs={p for p,flag in zip(sorted(N),flags) if flag}
        if not all(visible(t,nbrs|v) for t in N): continue
        if not bent(nbrs):
            eligible+=1
            dirs=[e for e in nbrs if times(2,e) in v]
            assert len(dirs)==1
            e=dirs[0]
            line={zero,e,times(2,e)}
            if times(-1,e) in nbrs: line.add(times(-1,e))
            assert nbrs<=line
            for z in set.union(*(disk(u,{1}) for u in line))-line-N:
                assert len(raw(zero,line|{z}))>2 or bent((line|{z})&N)
print('eligible non-bent chains:',eligible)
# Bent case: test choices against any raw labels (always on other
# radii). Inward-to-receiver sets for opposite receivers do not meet.
for v in N:
    others=[b for b in N if b!=v and b!=times(-1,v)]
    options=[]
    for b in others:
        common=raw(v,{v,b})
        assert len(common)==6
        options.append({t for t in common if d(t)==2})
    assert sorted(map(len,options))==[3,3] and len(set.union(*options))==5
    assert not (disk(v,{0,3}) & disk(zero,{2}) & disk(times(2,v),{2}))
print('bent donor choices and opposite-request separation: pass')

l=(-1,0);r=(1,0);bar={l,zero,r}
def lateral(u):
    return {t for t in disk(u,{3}) if all(d(c,t)>1 for c in bar)}
cases=[]
for a,b in product(lateral((0,1)),lateral((0,-1))):
    centers=bar|{a,b}
    if len(raw(r,centers))<=2 and len(raw(l,centers))<=3: cases.append((a,b))
assert cases==[((0,4),(0,-4))]
donor=(0,4)
centers=bar|set(cases[0])
assert all(raw(c,centers)=={(0,-2),(0,2)} for c in (l,r))
assert raw(zero,centers)=={(1,-2),(-1,-2),(1,2),(-1,2)}
assert {(1,2),(-1,2)}<=raw(donor,centers)
for t in disk(donor,{1}):
    assert max(len(raw(c,centers|{t})) for c in (l,r))>2
for sign in (-1,1):
    second={(4*sign,y) for y in (3,4,5)}
    assert max(len(raw(c,centers|second)) for c in (l,r))>2
# Directly take one witness for each of the isolated donor's three
# unserved neighbors; do not constrain their locations by bar edges.
ax=(0,-4)
choices=[disk(t,{3}) for t in N if not visible(t,{ax})]
assert len(choices)==3
credits=Counter(len(raw(zero,{zero,ax}|set(ww))) for ww in product(*choices))
assert min(credits)>=4
print('isolated axial donor: witness triples/minimum',sum(credits.values()),min(credits))

def price(t):
    x,y=t
    return 0 if x<0 else q[x][y%13] if x<10 else 52
def bill(z):
    return sum(map(price,disk(z,{0,3})))
def cap(z):
    labels=disk(z,{0,2,3})
    three=min(sum(map(price,S)) for S in combinations(labels,3))
    repeated=[]
    for u in N:
        other=[v for v in N if v[0]*u[0]+v[1]*u[1]==0]
        c=plus(z,u)
        for v in other:
            x,y=plus(c,times(2,v)),plus(c,times(-2,v))
            repeated.append(2*price(x)+price(y))
    return 2*bill(z)-min([three]+repeated)
assert max(bill(z) for z in product(range(5,10),range(13)))<=598
assert max(cap(z) for z in product(range(10,15),range(13)))<=1196
common={(0,j) for j in range(3)}|{(4,1)}
A=common|set(product([2,4],[7,8]))
B=common|{(3,j) for j in range(6,10)}
offset=sum(sum(r) for r in q)-52*130
gains=[offset+sum(598-bill(z) for z in C) for C in (A,B)]
penalty=min(598-bill(z) for z in product(range(5),range(13)))
assert (gains,penalty)==([2120,838],-320)
print('gains and worst extra:',gains,penalty)

assert {z:bill(z) for z in A|B if bill(z)}=={(3,7):641,(3,8):641}
assert 2*gains[0]+gains[1]==5078>5070 and gains[0]+penalty>1690

# Check the actual flux on a deep cut x=-1 | x=0 on the length-46
# cylinder, including both coefficient signs. Arbitrary phase shifts
# follow by y translation. Recover the bars from ordinary connectivity.
for a,sx,sy in product((1,7),(-1,1),(-1,1)):
    def center(z):
        return (a*sx*z[0]+(8-a)*sy*z[1])%46 in {0,7,14,21}
    def serving(z):
        return {u for u in disk(z,{0,3}) if center(u)}
    def connected(z):
        comp={z}
        while True:
            enlarged=comp|{u for t in comp for u in disk(t,{1}) if center(u)}
            assert len(enlarged)<=4
            if enlarged==comp:
                return sorted(comp)
            comp=enlarged
    coverage=Counter()
    assigned=Counter()
    flux=[0,0]
    for depth in range(-3,3):
        layer={(depth,y) for y in range(46) if center((depth,y))}
        assert len(layer)==4
        for z in layer:
            line=connected(z)
            horizontal=line[-1][0]!=line[0][0]
            dr=(1,0) if horizontal else (0,1)
            assert line==[plus(line[0],times(i,dr)) for i in range(4)]
            packets=[]
            for pt in line:
                hits={t:serving(t) for t in disk(pt,{0,3})}
                assert all(1<=len(cs)<=2 and cs<=set(line) for cs in hits.values())
                packets.append({(pt,t) for t,cs in hits.items() if len(cs)==2})
            before=set.union(*packets)
            v=(1,2) if horizontal else (2,1)
            for i,j,sgn in [(0,1,1),(3,2,-1)]:
                item=(line[i],plus(line[i],times(sgn,v)))
                packets[i].remove(item)
                packets[j].add(item)
            assert len(before)==12 and before==set.union(*packets)
            for i,pkt in enumerate(packets):
                assert len(pkt)==len({t for u,t in pkt})==3
                assert all(d(t,line[i]) in (0,2,3) for u,t in pkt)
            for kind,labels in enumerate([disk(z,{0,3}),{t for _,t in packets[line.index(z)]}]):
                for t in labels:
                    (coverage,assigned)[kind][depth,t[0]-depth]+=1
                    flux[kind]+=int(depth<0)-int(t[0]<0)
    for ledger in coverage,assigned:
        for x,y in ledger:
            assert ledger[x,y]==ledger[x,-y]==ledger[0,y]
    assert flux==[0,0]
    print('coefficients',a*sx,(8-a)*sy,'net coverage and recipient-to-label flux',flux)
print('PASS')

