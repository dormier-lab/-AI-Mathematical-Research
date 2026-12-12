from itertools import product
J=[[-2,-1,1],[-2,-1,0,2],[-3,0,3],[-2,2],[-1,1],[0]]
for z in range(6):
    for t,k in product(range(-3,3),range(-3,4)):
        if abs(t-z)+abs(k) in (0,3):
            assert any(abs(t+1)+abs(k-h) in (0,3) for h in J[z])
for w in range(3,14):
    for n in range(2*w+11,2*w+18):
        for x,y in product(range(n),repeat=2):
            ds=[x,n-1-x,y,n-1-y]
            if not (w<=min(ds)<=w+5): continue
            hits=[d for d in ds if d<=w+5]
            assert n==2*w+11 or len(hits)<=2
            assert sum(len(J[d-w]) for d in hits)<=8
print('All 6 templates and 77 square boundary regression cases passed.')

