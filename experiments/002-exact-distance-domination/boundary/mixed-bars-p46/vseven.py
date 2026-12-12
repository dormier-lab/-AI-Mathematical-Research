"""Seven-exception V wall test on the 46-cylinder. Python 3, assertions required."""
P=46
T={(0,0)} | {(u,v) for u in range(-3,4) for v in range(-3,4) if abs(u)+abs(v)==3}
F={o:{(x+j*(o=='H'),y+j*(o=='V')) for x,y in T for j in range(1 if o=='S' else 4)} for o in 'VHS'}
assert [len(F[o]) for o in 'VHS']==[46,46,13]

def check(tail,g,budget,allow_single):
    # Recenter the deepest missing standard anchor at (0,0).
    # All charges restricted to x>=-g; all covering obligations here
    # are in -g<=x<=L. Bits use actual x and periodic y only.
    L=max(i for i,j in F[tail])
    slope=13 if tail=='V' else -7
    def footprint(o,d,j):
        return sum(1 << (P*(d+a+g)+(j+b)%P) for a,b in F[o] if d+a>=-g)
    full=(1<<(P*(g+L+1)))-1
    deep=0
    for i in range(1,L+13):
        B=footprint(tail,i,slope*i)
        assert not deep&B
        deep|=B
    assert not footprint(tail,0,0)&deep
    initial=full&~deep
    choices=[[] for _ in range(full.bit_length())]
    placements=0
    # Forbid the shifted-V regroupings and the four-singleton regrouping.
    flags={('V',0,1):1,('V',0,45):2,('S',0,0):4,('S',0,3):8,('S',0,1):16,('S',0,2):32} if allow_single else {}
    for o in ('VHS' if allow_single else 'VH'):
        for d in range(-g-6,L+4):
            for j in range(P):
                if o==tail and d>=0 and j==slope*d%P:continue
                B=footprint(o,d,j)
                hits=B&initial
                if not hits:continue
                placements+=1
                item=(B,int(o=='S'),flags.get((o,d,j),0))
                while hits:
                    i=hits.bit_length()-1
                    choices[i].append(item)
                    hits^=1<<i
    nodes=branches=0
    def search(holes,seen,room,singles,flag):
        nonlocal nodes,branches
        nodes+=1
        if not holes:return True
        for B,s,mark in choices[holes.bit_length()-1]:
            branches+=1
            if s>singles:continue
            bits=flag|mark
            if bits&5==5 or bits&10==10 or bits&60==60:continue
            rem=room-(B&seen).bit_count()
            if rem>=0 and search(holes&~B,seen|B,rem,singles-s,bits):return True
        return False
    assert not search(initial,deep,budget,int(allow_single),0)
    print(tail,'g',g,'budget',budget,'single',int(allow_single),
          'targets',initial.bit_count(),'placements',placements,
          'nodes',nodes,'branches',branches,'NO COVER')

check('V',16,9,7)

from pathlib import Path
lines=iter(Path(__file__).with_name('vfive_prices.txt').read_text().splitlines())
for index in (0,1):
    assert list(map(int,next(lines).split()))==[index,31]
    w=[list(map(int,next(lines).split())) for _ in range(34)]
assert all(len(row)==P and min(row)>=0 for row in w)
def cost(o,x,y):
    return sum(w[x+i][(y+j)%P] for i,j in F[o] if 0<=x+i<34)
assert all(cost('V',x,13*x)==0 for x in range(31,37))
A=sum(map(sum,w))
B=max(cost(o,x,y) for o in 'VH' for x in range(37) for y in range(P))
C=max(cost('S',x,y) for x in range(37) for y in range(P))
R=31*B+7*C-A
assert R<0
print('V w=31','sum',A,'bar',B,'single',C,'room',R)

T=[(i,j) for i in range(-3,4) for j in range(-3,4) if abs(i)+abs(j)==3]
assert len(T)==12

def verify(o,r,w,answer,first_anchor,extras):
    a,b=(1,7) if o=='V' else (7,1)
    slope=13 if o=='V' else -7
    assert (a+b*slope)%P==0
    assert all(any((k+a*i+b*j)%P in (0,7,14,21) for i,j in [(0,0)]+T) for k in range(P))
    assert sum(group=='S' for group,_,_ in extras)==r
    assert first_anchor+3<=w or (o=='V' and first_anchor<=w)
    D=set()
    def insert(group,x,y):
        for h in range(1 if group=='S' else 4):
            q=(x+h*(group=='H'),(y+h*(group=='V'))%P)
            assert q[0]>=0 and q not in D
            D.add(q)
    for group,x,y in extras:insert(group,x,y)
    assert all(x<w for x,y in D)
    for d in range(first_anchor,w+6):
        insert(o,d,slope*d)
    # No later anchor reaches any depth below w+6. Every possible witness
    # for depths 0,...,w+2 lies below w+6.
    for x in range(w,w+6):
        for y in range(P):
            assert ((x,y) in D)==((a*x+b*y)%P in (0,7,14,21))
    for x in range(w+3):
        for y in range(P):
            assert (x,y) in D or any((x+i,(y+j)%P) in D for i,j in T)
    K=sum(x<w for x,y in D)
    assert K-4*w==answer
    print(o,'exceptions',r,'width',w,'K',K,'excess',answer,'checked targets',(w+3)*P)

six=[('V',1,13),('V',1,19),('V',1,33),('V',2,26),('S',2,8),('S',2,9)]
six.extend(('S',0,j) for j in range(4))
verify('V',6,3,10,3,six)
verify('V',7,3,11,3,six+[('S',0,4)])
print('PASS')
