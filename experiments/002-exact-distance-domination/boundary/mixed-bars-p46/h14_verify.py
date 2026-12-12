"""Sharp H-tail bound for mixed four-bars, p=46. No solver required."""
import json
from pathlib import Path
p=46
T={(0,0)} | {(u,v) for u in range(-3,4) for v in range(-3,4) if abs(u)+abs(v)==3}
assert len(T)==13
def centers(o,d,j):
    return {(d+h*(o=='H'),(j+h*(o=='V'))%p) for h in range(4)}
def footprint(o,d,j):
    A={(x+i,(y+k)%p) for x,y in centers(o,d,j) for i,k in T}
    assert len(A)==46
    return A

# Last missing standard H bar. Recenter to (0,0); charge depths >= -22.
g=22
def bits(o,d,j):
    return sum(1<<(p*(x+g)+y) for x,y in footprint(o,d,j) if x>=-g)
deep=0
for i in range(1,19):
    B=bits('H',i,-7*i)
    assert not deep&B
    deep|=B
assert not bits('H',0,0)&deep
# All sites at relative depths -22 through 6, except those already hit.
initial=((1<<(p*(g+7)))-1)&~deep
choices=[[] for _ in range(initial.bit_length())]
placements=0
for o in 'VH':
    for d in range(-g-6,10):
        for j in range(p):
            if o=='H' and d>=0 and j==(-7*d)%p:continue
            B=bits(o,d,j)
            hits=B&initial
            if not hits:continue
            placements+=1
            while hits:
                i=hits.bit_length()-1
                choices[i].append(B)
                hits^=1<<i
nodes=branches=0
def search(holes,seen,room):
    global nodes,branches
    nodes+=1
    if not holes:return True
    for B in choices[holes.bit_length()-1]:
        branches+=1
        rem=room-(B&seen).bit_count()
        if rem>=0 and search(holes&~B,seen|B,rem):return True
    return False
assert not search(initial,deep,32)
print('H gap 22 budget 32 targets',initial.bit_count(),'placements',placements,
      'nodes',nodes,'branches',branches,'NO COVER')

# Fixed-tail integer price check.
f=json.loads(Path(__file__).with_name('h14_dual.json').read_text())['H']
assert len(f)==38
assert all(len(row)==p and all(type(z)==int and z>=0 for z in row) for row in f)
def cost(o,d,j):
    return sum(f[x][y] for x,y in footprint(o,d,j) if 0<=x<38)
assert all(cost('H',d,-7*d)==0 for d in range(32,41))
A=sum(map(sum,f))
B=max(cost(o,d,j) for o in 'VH' for d in range(41) for j in range(p))
assert A>36*B
print('H width 32 weight',A,'max bar',B,'placements',2*41*p,'margin',A-36*B)

# Upper bound. No filled diamonds here: recompute directly from centers.
extra=[('V',0,37),('V',1,12),('H',0,6),('H',0,21),('H',0,27),('H',1,0)]
D=set()
for b in extra+[('H',d,-7*d) for d in range(1,11)]:
    C=centers(*b)
    assert not D&C
    D|=C
assert all((x,y) in D or any((x+i,(y+k)%p) in D for i,k in T if abs(i)+abs(k)==3)
           for x in range(8) for y in range(p))
assert all(((x,y) in D)==((7*x+y)%p in (0,7,14,21)) for x in range(5,11) for y in range(p))
K=sum(x<5 for x,y in D)
assert K-4*5==14
print('H witness width 5 K',K,'excess',K-4*5,'first 8 rows verified')
print('PASS')
