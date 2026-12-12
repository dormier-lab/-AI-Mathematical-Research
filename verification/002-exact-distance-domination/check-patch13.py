"""Stand-alone cross-check for PATCH13.md. Input: path to patch13.py."""
import ast,sys
from itertools import product,combinations
from functools import lru_cache

if not __debug__: raise RuntimeError("Enable assertions")
with open(sys.argv[1]) as inp:
    Q,=[ast.literal_eval(s.value) for s in ast.parse(inp.read()).body
        if isinstance(s,ast.Assign) and getattr(s.targets[0],'id',None)=='Q']
assert len(Q)==10 and all(len(row)==13 and min(row)>=0 for row in Q)
def dist(z,t):
    return abs(z[0]-t[0])+abs(z[1]-t[1])
def serves(z,t):
    return dist(z,t) in (0,3)
def price(t):
    x,y=t
    return 0 if x<0 else Q[x][y%13] if x<10 else 6
@lru_cache(None)
def cost(z):
    x,y=z
    box=list(product(range(x-3,x+4),range(y-3,y+4)))
    debt=138-2*sum(price(t) for t in box if serves(z,t))
    if x<10: return debt
    tags=[t for t in box if dist(z,t) in (0,2,3)]
    three=min(sum(map(price,pkt)) for pkt in combinations(tags,3))
    rep=[]
    for i,j in product((-1,1),repeat=2):
        rep.append(2*price((x+i,y+2*j))+price((x+i,y-2*j)))
        rep.append(2*price((x+2*i,y+j))+price((x-2*i,y+j)))
    return debt+min([three]+rep)
assert min(map(cost,product(range(5,15),range(13))))>=0
off=2*(sum(map(sum,Q))-6*130)
C={(0,0),(0,1),(0,2),(4,1)}
A=C|set(product([2,4],[7,8]))
B=C|set(product([3],range(6,10)))
initial=[off+sum(map(cost,front)) for front in (A,B)]
assert (off,initial)==(-732,[360,60])
holes=frozenset((d,j) for d,row in enumerate([
    [-1,0,2,3],[-2,0,1,2,4],[-2,-1,1,3,4],[-2,-1,0,2,3,4]],4) for j in row)
assert len(holes)==20
# Check the union of BOTH types in every block simultaneously.
forced={(x,y+13*k) for x,y in A|B for k in (-1,0,1)}
assert not any(serves(z,t) for z,t in product(forced,holes))
sites={z:frozenset(t for t in holes if serves(z,t))
       for z in product(range(5,11),range(-5,8))}
sites={z:H for z,H in sites.items() if H}
assert len(sites)==65
assert len({(y+13*k)%598 for y in range(-5,8) for k in range(46)})==598
print('offset/front contributions, holes, possible centers:',off,initial,len(holes),len(sites))

# Different decomposition: choose a leftmost remaining target,
# breaking ties in decreasing depth, and return a
# minimizing set, not just its cost.
options={t:[z for z,H in sites.items() if t in H] for t in holes}
@lru_cache(None)
def best(H):
    if not H: return (0,())
    t=min(H,key=lambda v:(v[1],-v[0]))
    def take(z):
        d,cover=best(H-sites[z])
        return (cost(z)+d,(z,)+cover)
    return min(map(take,options[t]))
value,witness=best(holes)
assert value==sum(cost(z) for z in set(witness))==150
assert holes==frozenset.union(*(sites[z] for z in witness))
print('alternative states, minimum, local witness:',best.cache_info().currsize,value,witness)
assert [x+value for x in initial]==[510,210]
print('PASS')

