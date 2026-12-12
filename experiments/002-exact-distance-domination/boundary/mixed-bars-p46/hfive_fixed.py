"""Attainment checks for both three-exception all-depth prices at period 46."""
P=46
T=[(i,j) for i in range(-3,4) for j in range(-3,4) if abs(i)+abs(j)==3]
assert len(T)==12

def check(o,r,w,answer,first_anchor,extras):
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


# Read independent integer prices, no LP solver. The previous terminal
# used I=2 to give width 53 and I=3 to give width 65.
from pathlib import Path
lines=iter(Path(__file__).with_name('hthree_prices.txt').read_text().splitlines())
prices={}
for k in range(4):
    i,w=map(int,next(lines).split())
    assert (i,w)==(k,[25,25,53,65][k])
    f=[list(map(int,next(lines).split())) for _ in range(w+6)]
    assert all(len(row)==P and min(row)>=0 for row in f)
    prices[k]=f
assert not list(lines)
for I,w,k in [(0,25,0),(1,25,1),(2,53,2),(3,53,2),(4,53,2),(5,65,3)]:
    f=prices[k]
    def cost(o,x,y):
        sites=set()
        for h in range(1 if o=='S' else 4):
            i=x+h*(o=='H')
            j=y+h*(o=='V')
            sites.update((i+a,(j+c)%P) for a,c in T+[(0,0)] if 0<=i+a<w+6)
        return sum(f[i][j] for i,j in sites)
    assert all(cost('H',x,-7*x)==0 for x in range(w,w+9))
    A=sum(map(sum,f))
    B=max(cost(o,x,y) for o in 'VH' for x in range(w+9) for y in range(P))
    C=max(cost('S',x,y) for x in range(12) for y in range(P))
    D=max(cost('S',x,y) for x in range(12,w+9) for y in range(P))
    R=(w+2)*B+I*C+(5-I)*D-A
    assert R<0
    print('I',I,'width',w,'sum',A,'caps',B,C,D,'room',R)
check('H',5,6,11,3,[('V',0,21),('V',1,13),('V',1,30),('H',0,0),('H',0,7),
                   ('H',1,39),('S',0,39),('S',3,32),('S',4,32),('S',5,32),('S',0,1)])
print('PASS')
