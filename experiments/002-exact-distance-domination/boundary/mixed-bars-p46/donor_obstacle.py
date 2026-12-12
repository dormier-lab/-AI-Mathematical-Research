"""A sharp periodic five-row obstruction, not a bulk or half-plane cover."""
from collections import Counter
from itertools import combinations

p=15
stencil={(0,0)} | {(u,v) for u in range(-3,4) for v in range(-3,4)
                   if abs(u)+abs(v)==3}
P=[[(2,j) for j in range(3,7)],[(0,j) for j in range(11,14)]] + [
   [(x,y)] for x,y in [(4,12),(6,9),(6,12),(6,0)]]
price=[152,0,0,0,0,0,32,25,10,9,16,16,16,16]
centers={v for g in P for v in g}
assert len(centers)==sum(map(len,P))
def ordinary(x,y):
    return {(x+u,(y+v)%p) for u,v in [(1,0),(-1,0),(0,1),(0,-1)]}
def footprint(x,y):
    return {(x+u,(y+v)%p) for u,v in stencil}
for g in P[:2]:
    for cell in g:
        assert not (ordinary(*cell) & (centers-set(g)))
mc=Counter()
mg=Counter()
for g in P:
    union=set()
    for v in g:
        mc.update(footprint(*v))
        union|=footprint(*v)
    mg.update(union)
assert all(mg[x,y] for x in range(5) for y in range(p))
holes=[(5,y) for y in range(p) if not mg[5,y]]
assert holes==[(5,y) for y in [0,1,8,9,12]]

def retained(x,y):
    F=footprint(x,y)
    mandatory={z for z in F if z[0]<0 or mc[z]>1}
    def raw(cells):
        return len(mandatory | (F & set().union(*(footprint(*c) for c in cells))))
    h=len(mandatory)
    values=[h]
    diag=[(x+i,y+j) for i in (-1,1) for j in (-1,1) if x+i>=0]
    values.extend(max(6,raw([v]))-1 for v in diag)
    values.extend(max(8,raw(pair))-2 for pair in combinations(diag,2))
    if not (ordinary(x,y) & centers):
        requests={}
        for i,j in [(1,0),(-1,0),(0,1),(0,-1)]:
            triple=[(x+4*i+j*k,y+4*j+i*k) for k in (-1,0,1)]
            if min(a for a,b in triple)>=0:
                requests[i,j]=triple
                values.append(raw(triple)-1)
        for (i,j),triple in requests.items():
            if (-i,-j) in requests:
                values.append(max(8,raw(triple+requests[-i,-j]))-2)
    return max(h-2,min(h-1,6),min(values))

bill=0
for g in P:
    s=len(g)
    d,y=g[0]
    h=sum(x<0 or mc[x,t]>=2 for v in g for x,t in footprint(*v))
    hits=Counter(z for v in g for z in footprint(*v))
    B=sum(k for (x,y),k in hits.items() if x<0)
    reserve=(sum(1 for (x,y),k in hits.items() if x<0 and k==1) if s==4
             else 10 if s==3 else 1)
    weight=sum(price[x] for x,t in hits if x>=0)
    r=184*s+40*(B+reserve)-weight
    L=h if s>1 else retained(d,y)
    u=max(0,L-3*s-reserve)
    print(g,'r',r,'h',h,'L',L,'bonus',40*u)
    bill+=r+40*u
duplicates=sum(price[x]*(k-1) for (x,y),k in mg.items() if x>=0)
bill+=duplicates
assert bill==858
print('period',p,'duplicates',duplicates,'bill',bill,'first holes',holes)
