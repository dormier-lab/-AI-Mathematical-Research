"""An 11-period sharp local bill, not a half-plane solution."""
from collections import Counter

p=11
stencil={(0,0)} | {(u,v) for u in range(-3,4) for v in range(-3,4)
                   if abs(u)+abs(v)==3}
P=[[(2,2),(3,2),(4,2)]] + [[(x,y)] for x,y in
                           [(0,7),(0,8),(3,6),(3,9),(6,7),(6,8)]]
price=[152,0,0,0,0,0,32,25,10,9,16,16,16,16]
centers={v for g in P for v in g}
assert len(centers)==sum(map(len,P))
def ordinary(x,y):
    return {(x+u,(y+v)%p) for u,v in [(1,0),(-1,0),(0,1),(0,-1)]}
def footprint(x,y):
    return {(x+u,(y+v)%p) for u,v in stencil}
for cell in P[0]:
    assert not (ordinary(*cell) & (centers-set(P[0])))
mc=Counter()
mg=Counter()
for g in P:
    union=set()
    for v in g:
        mc.update(footprint(*v))
        union|=footprint(*v)
    mg.update(union)
assert all(mg[x,y] for x in range(7) for y in range(p))
holes=[(7,y) for y in range(p) if not mg[7,y]]
assert holes==[(7,y) for y in [0,1,3,4,7,8]]
bill=0
for g in P:
    s=len(g)
    d,y=g[0]
    h=sum(x<0 or mc[x,t]>=2 for v in g for x,t in footprint(*v))
    B=sum(x<0 for v in g for x,t in footprint(*v))
    reserve=1 if s==3 else 1+(d<=2)+(d==0)
    weight=sum(price[x] for x,t in set.union(*(footprint(*v) for v in g))
               if x>=0)
    r=184*s+40*(B+reserve)-weight
    retained=(h if s==3 else max(h-2,min(h,7)) if d==0 and
              ordinary(d,y)&centers else max(h-2,min(h-1,6)))
    u=max(0,retained-3*s-reserve)
    print(g,'r',r,'h',h,'bonus',40*u)
    bill+=r+40*u
duplicates=sum(price[x]*(k-1) for (x,y),k in mg.items() if x>=0)
bill+=duplicates
assert bill==569
print('period',p,'duplicates',duplicates,'bill',bill,'first holes',holes)
