"""Lightweight independent checks for CYCLE and CRITICAL.
Only input: the terminal integer table; no original proof code imported.
Does not rerun the full searches. Use:
python3 -I -S -B check-critical.py /path/to/strip-potential
"""
from itertools import product
from pathlib import Path
import sys
if not __debug__: raise RuntimeError('Assertions required')
P=46
Y=range(P)
def body(o):
    return {'H':[(i,0) for i in range(4)],'V':[(0,i) for i in range(4)],'S':[(0,0)]}[o]
def offsets(o):
    return {(x,y) for x,y in product(range(-3,7),repeat=2)
            if any(abs(x-i)+abs(y-j) in (0,3) for i,j in body(o))}
F={o:offsets(o) for o in 'VHS'}
def sites(o,d,j):
    return {(d+x,(j+y)%P) for x,y in F[o]}
assert [len(f) for f in F.values()]==[46,46,13]
assert [max(y for x,y in f) for f in F.values()]==[6,3,3]
assert all(len({y for x,y in f})<=10 for f in F.values())

# Form the residuals and lifted last columns before reducing mod 46.
z=[27,3,0]+[7]*6
assert sum(z)==72
for o in F:
    residual=[]
    for d in range(12):
        kept={(d+x,y) for x,y in F[o] if d+x<9}
        r=7*len(kept)+4*(o=='S')-sum(z[x] for x,y in kept if x>=0)
        assert r>=0
        residual.append(r)
        last=max(y for x,y in kept)
        for j in Y:
            assert len({(x,(j+y)%P) for x,y in kept})==len(kept)
            assert max(y+j for x,y in kept)%P==(j+last)%P
    print(o,'cycle residuals:',*residual)
assert 7*9*P-sum(z)*P==-414
assert 168+414+1==583

# The bar offsets modulo the slope give the unique bar hitting each
# target in the completed tail. Test both surgery ranges at minimal d.
edge={o:max(sum(x==-d for x,y in f) for d in range(4)) for o,f in F.items()}
assert P-9*edge['S']>max(edge.values())
print('max edge hits:',edge)
prices=iter(map(int,(Path(sys.argv[1])/'critical_prices.txt').read_text().split()))
for o,a,L,w,g,r,b in [('H',-7,6,38,28,7,2),('V',13,3,34,24,9,0)]:
    assert { (y-a*x)%P for x,y in F[o] }==set(Y)
    assert sum(x for x,y in body(o))==6*(o=='H')
    assert sum(x for x,y in F[o])==69*(o=='H')
    assert w-g==10
    s=4*b+r-6*(o=='H')
    W=46*b+13*r-69*(o=='H')
    front=(583-4*r+6)//7
    assert s==9 and 2*W==23*s+3*r and W-front==(34 if o=='H' else 38)
    fixed=[p for d in range(1,19) for p in sites(o,d,a*d)]
    assert len(set(fixed))==len(fixed)
    assert set(product(range(L+1,16),Y))<=set(fixed)
    tests=0
    for k in range(L+2,g+7):
        assert w-k>=4 and L-k<=-2
        assert min(L+3-k+x for f in F.values() for x,y in f)>=L-k
        assert max(-k-1+x for x,y in F[o])<L-k
        for h in Y:
            assert {(a*(L-k-x)+h+y)%P for x,y in F[o] if L-k-x>=-k}==set(Y)
            tests+=1
        for sc in range(r+1):
            for bars in range(k+3):
                assert (sc//4+bars>=k+1)==any(4*q<=sc and bars>=k+1-q for q in range(3))
    print(o,'s, W, front, wall, (k,h) tests:',s,W,front,W-front,tests)
    assert (next(prices),next(prices))==(r,w)
    e=w+L
    f=[[next(prices) for _ in Y] for x in range(e)]
    assert all(0<=v<=2**20 for row in f for v in row)
    def value(x,y,h):
        return f[x][(y+h)%P] if 0<=x<e else 0
    caps=[0,0]
    for u,d,j in product(F,range(e+4),Y):
        bill=sum(value(x,y,0) for x,y in sites(u,d,j))
        t=int(u=='S')
        caps[t]=max(caps[t],bill)
        if d<21: assert max(x for x,y in sites(u,d,j))<=26
        if d>=21: assert min(x for x,y in sites(u,d,j))>=18
    B,C=caps
    A=sum(map(sum,f))
    R=(w+b)*B+r*C-A
    assert R==(425060 if o=='H' else 537678)
    for h in Y:
        for d in range(w,e+4):
            shifted=sites(o,d,a*d-h)
            assert all(x>=18 and value(x,y,h)==0 for x,y in shifted)
    print(o,'A, B, C, R; zero-price shifts:',A,B,C,R,P)
assert next(prices,None) is None

# Second price table: verify all rotations of the V9 obstruction.
bars=[(0,0),(7,45),(4,6),(11,5),(8,12),(1,13),(5,19),(0,22),(9,25),(3,27),(7,33),(0,34),(3,39)]
groups=[('V',d,y) for d,y in bars]+[('H',9,41),('S',2,8),('S',2,9)]
def charges(groups,h):
    seen=set()
    debit=[0]*P
    waste=0
    for u,d,j in groups:
        Q=sites(u,d,j-h)
        loss=caps[u=='S']-sum(value(x,y,h) for x,y in Q)
        assert loss>=0
        debit[(j-h+max(y for x,y in F[u]))%P]+=loss
        for x,y in Q:
            if x<0 or (x,y) in seen: waste+=1
            if (x,y) in seen: debit[y]+=value(x,y,h)
        seen.update(Q)
    assert sum(debit)==sum(caps[u=='S'] for u,d,j in groups)-sum(value(x,y,h) for x,y in seen)
    return debit,waste,seen
def admissible(debit):
    return all(P*sum(debit[:k])<=R*k for k in range(1,P+1))
def cut(debit):
    return max(Y,key=lambda k:P*sum(debit[:k])-k*R)
q,W,U=charges(groups,0)
assert set(product(range(9),Y))<=U and (10,37) not in U
assert len({(d+x,(j+y)%P) for u,d,j in groups for x,y in body(u)})==58
assert W==112 and sum(q)==520664 and admissible(q) and R-sum(q)==17014
for h in Y:
    zq,waste,seen=charges(groups[::-1],h)
    assert zq==q[h:]+q[:h] and W==waste and seen=={(x,(y-h)%P) for x,y in U}
    t=cut(zq)
    assert admissible(zq[t:]+zq[:t])
    # Include coincident occurrences as additional tests of monotonicity.
    two,_,_=charges(groups+groups,h)
    assert two==charges((groups+groups)[::-1],h)[0]
    assert all(a<=b for a,b in zip(zq,two))
options=[]
for u,d,j in product(F,range(14),Y):
    if (10,37) not in sites(u,d,j): continue
    Q,W2,_=charges([(u,d,j)]+groups,0)
    options.append((sum(Q)-sum(q),W2-W,u,d,j))
assert len(options)==105 and min(options)==(148301,8,'S',11,39)
assert min(t for t in options if t[1]+W<=117)==(210102,5,'S',11,35)
print('obstruction: shifts, full candidates, least additional cost:',P,len(options),min(options)[0])
print('PASS')

