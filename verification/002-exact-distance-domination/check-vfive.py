"""Audit of the V-five geometry, tariffs and terminal stock caps.
Use python3 -I -S -B check-vfive.py /path/to/strip-potential
No proof code imported. No wall search or terminal DFS in this audit.
"""
from pathlib import Path
from itertools import product
import sys, ast

if not __debug__: raise RuntimeError('Assertions required')
src=Path(sys.argv[1])
prices,=[ast.literal_eval(a.value) for a in ast.parse((src/'tariff14.py').read_text()).body
         if isinstance(a,ast.Assign) and getattr(a.targets[0],'id',None)=='prices']

def footprint(k):
    body={'H':[(i,0) for i in range(4)],'V':[(0,i) for i in range(4)],'S':[(0,0)]}[k]
    return {(x,y) for x,y in product(range(-3,7),repeat=2)
            if any(abs(x-i)+abs(y-j) in (0,3) for i,j in body)}

F={k:footprint(k) for k in 'SHV'}
assert len(F['S'])==13 and len(F['H'])==len(F['V'])==46
assert { (x+7*y)%46 for x,y in F['V'] }==set(range(46))
assert sum(x for x,y in F['V'])==0 and (1+7*13)%46==0
assert max(sum(x+d==0 for x,y in F['S']) for d in range(4))==3

# Test every phase and admissible surgery parameter; the inequalities
# also check the relevant limits at the shallowest possible physical d.
guards=[(31,16,5),(39,24,3),(46,31,2),(55,40,1),(60,45,0)]
tests=0
for w,g,s in guards:
    assert w-g==15 and s<=5
    # The prescribed tail alone covers the full charged rows 4..15.
    slab=[(i+x,(13*i+y)%46) for x,y in F['V'] for i in range(1,19)]
    assert len(set(slab))==len(slab)
    assert set(product(range(4,16),range(46)))<=set(slab)
    for k in range(5,g+7):
        assert w-k>=9 and w+6-k>=15
        assert max(-k-1+x for x,y in F['V'])<3-k
        assert min(1+x for x,y in F['V'])>=3-k
        assert min(6-k+x for shape in F.values() for x,y in shape)>=3-k
        # A V footprint offset (x,y) yielding target (3-k,t) determines
        # the only possible new anchor i=3-k-x, with i>=-k.
        for h in range(46):
            for d in (3-k,4-k,5-k):
                assert {(13*(d-x)+h+y)%46 for x,y in F['V'] if d-x>=-k}==set(range(46))
            tests+=1
print('V geometry and (w,k,h) checks:',tests)

# Reconstruct all window hits from the complete box of potential
# roles and test the conservation over the 46 starts for every anchor.
def role(kind,j,d):
    lo = -6 if kind=='V' else -3
    return prices[kind,d][j-lo] if d<3 and lo<=j<=16 else 0
for kind,d in product(F,range(12)):
    ext=sum(d+i<0 for i,j in F[kind])
    lo=-max(j for i,j in F[kind])
    hi=13-min(j for i,j in F[kind])
    if d<3:
        assert len(prices[kind,d])==hi-lo+1
        assert all(type(v)==int and v>=0 for v in prices[kind,d])
    for y in range(46):
        total=sum(role(kind,y+lift-a,d) for a in range(46) for lift in (-46,0,46))
        assert total==98*ext
for y in range(46):
    assert sum(0<=y+lift-a<14 for a in range(46) for lift in (-46,0,46))==14
print('shifted prices conserve all exterior charges; physical hit count 14')

# Within each depth, reverse the left/right tie-break used by the
# original search. Descend from the most significant remaining bit.
targets=sorted(product(range(9),range(14)),key=lambda t:(t[0],abs(2*t[1]-13),-t[1]))
index={t:1<<(125-i) for i,t in enumerate(targets)}
options=[[] for _ in range(126)]
lookup={}
for k,d,y in product(F,range(12),range(-12,23)):
    hits={(i+d,j+y) for i,j in F[k]}&index.keys()
    if not hits:continue
    M=sum(index[z] for z in hits)
    cost=role(k,y,d)
    assert (-6 if k=='V' else -3)<=y<=16
    lookup[k,d,y]=(M,cost)
    for z in hits:
        options[index[z].bit_length()-1].append((cost,M))
assert len(lookup)==720
for row in options:row.sort()
calls=0
def feasible(holes,r):
    global calls
    calls+=1
    if not holes:return True
    for c,M in options[holes.bit_length()-1]:
        if c>r:break
        remaining=holes&~M
        increment=c+7*(M.bit_count()-(holes^remaining).bit_count())
        if increment<=r and feasible(remaining,r-increment):return True
    return False
all_sites=(1<<126)-1
assert not feasible(all_sites,131)
marked=0
total=0
for placement in [('V',3,3),('V',0,10),('V',0,-4),('V',7,9),('V',7,-3),
                  ('V',4,16),('S',10,5),('S',10,4)]:
    M,c=lookup[placement]
    total+=c+7*(marked&M).bit_count()
    marked|=M
assert marked==all_sites and total==132 and (46*total+97)//98==62
print('tariff placements, calls excluding 131, local optimum:',len(lookup),calls,total)

# Independently recover the weighted caps and budgets, not the
# terminal DFS. Use direct point sets, rather than row masks.
vals=iter(map(int,(src/'vfive_prices.txt').read_text().split()))
for I,w in enumerate((31,31,39,46,55,60)):
    assert (next(vals),next(vals))==(I,w)
    weights=[[next(vals) for _ in range(46)] for _ in range(w+3)]
    assert all(0<=x<=2**20 for row in weights for x in row)
    A=sum(map(sum,weights))
    limits=[0,0,0]
    for k,d,j in product(F,range(w+8),range(46)):
        hits={(d+x,(j+y)%46) for x,y in F[k] if 0<=d+x<w+3}
        bill=sum(weights[x][y] for x,y in hits)
        if k=='V' and d>=w and j==13*d%46:
            assert bill==0 and all(x>=9 for x,y in hits)
        t=(1 if d<12 else 2) if k=='S' else 0
        limits[t]=max(limits[t],bill)
    B,C,D=limits
    room=(w+1)*B+I*C+(5-I)*D-A
    assert room==(163829,208187,321572,393081,459635,424571)[I]
    print('I,w,A,B,C,D,R:',I,w,A,B,C,D,room)
assert next(vals,None) is None
print('PASS')

