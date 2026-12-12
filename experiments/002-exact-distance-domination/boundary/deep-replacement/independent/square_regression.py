"""Finite two-layer and one-layer assembly regression; not the proof."""
from frontier import BULK,OFF,WITNESS
for w in (1,2):
    K=w+6
    for n in (2*K,2*K+1,31,46,47,63):
        sizes=[]
        for t in range(46):
            D=set()
            for x in range(n):
                for y in range(n):
                    dx,dy=min(x,n-1-x),min(y,n-1-y)
                    if min(dx,dy)>=w:
                        selected=(x+7*y-t)%46 in BULK
                    elif max(dx,dy)<K:
                        selected=True
                    elif x<w:
                        selected=(y-33*t)%46 in WITNESS[w,1][x]
                    elif y<w:
                        selected=(x-t)%46 in WITNESS[w,7][y]
                    elif n-1-x<w:
                        selected=(n-1-y+33*(t+21-8*(n-1)))%46 in WITNESS[w,1][n-1-x]
                    else:
                        selected=(n-1-x+t+21-8*(n-1))%46 in WITNESS[w,7][n-1-y]
                    if selected:
                        D.add((x,y))
            assert all(any((x+u,y+v) in D for u,v in OFF) for x in range(n) for y in range(n)),(w,n,t)
            assert all(((x,y) in D)==((x+7*y-t)%46 in BULK)
                       for x in range(w,n-w) for y in range(w,n-w)),(w,n,t)
            sizes.append(len(D))
        print(w,n,len(sizes),min(sizes),max(sizes))
