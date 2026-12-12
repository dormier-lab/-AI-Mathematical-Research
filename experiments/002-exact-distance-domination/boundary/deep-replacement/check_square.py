"""Integration regression only: reconstruct four side witnesses in finite squares."""
from side import S,T,WITNESS
def finite(n,t):
    D=set()
    for x in range(n):
        for y in range(n):
            i, j=min(x,n-1-x),min(y,n-1-y)
            if min(i,j)>=3:
                selected=(x+7*y-t)%46 in S
            elif max(i,j)<=8:
                selected=True
            elif x<3:
                selected=(y-33*t)%46 in WITNESS[1][x]
            elif y<3:
                selected=(x-t)%46 in WITNESS[7][y]
            elif n-1-x<3:
                selected=(n-1-y+33*(t+21-8*(n-1)))%46 in WITNESS[1][n-1-x]
            else:
                selected=(n-1-x+t+21-8*(n-1))%46 in WITNESS[7][n-1-y]
            if selected:
                D.add((x,y))
    assert all(any((x+u,y+v) in D for u,v in T) for x in range(n) for y in range(n)),(n,t)
    assert all(((x,y) in D)==((x+7*y-t)%46 in S)
               for x in range(3,n-3) for y in range(3,n-3)),(n,t)
    return len(D)
for n in (18,19,46,47,63,92,93):
    results=[finite(n,t) for t in range(46)]
    print(n,len(results),min(results),max(results))
