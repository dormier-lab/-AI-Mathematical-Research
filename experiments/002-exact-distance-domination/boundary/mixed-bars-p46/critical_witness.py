"""Attainment checks for the H7 and V9 prices at period 46."""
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

seven=[('V',1,30),('H',0,7),('H',0,14),('S',0,39),('S',0,1),('S',0,2)]
seven.extend(('S',0,21+j) for j in range(4))
nine=[('V',1,13),('V',1,19),('V',1,33),('V',2,26),('S',2,8),('S',2,9)]
nine.extend(('S',0,j) for j in range(7))
check('H',7,4,13,0,seven)
check('V',9,3,13,3,nine)
print('PASS')
