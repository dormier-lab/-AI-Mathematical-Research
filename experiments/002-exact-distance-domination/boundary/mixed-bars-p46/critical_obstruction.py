"""One front-only V9 branch, not an actual sub-ten repair."""
from pathlib import Path
from collections import Counter
P=46
T={(0,0)}|{(u,v) for u in range(-3,4) for v in range(-3,4) if abs(u)+abs(v)==3}
F={o:{(u+h*(o=='H'),v+h*(o=='V')) for h in range(1 if o=='S' else 4) for u,v in T}
   for o in 'VHS'}
assert [len(F[o]) for o in 'VHS']==[46,46,13]
def sites(o,d,j):
    return {(d+u,(j+v)%P) for u,v in F[o]}
def centers(o,d,j):
    return {(d+h*(o=='H'),(j+h*(o=='V'))%P) for h in range(1 if o=='S' else 4)}
lines=iter(Path(__file__).with_name('critical_prices.txt').read_text().splitlines())
for r,w,e in [(7,38,44),(9,34,37)]:
    assert list(map(int,next(lines).split()))==[r,w]
    a=[list(map(int,next(lines).split())) for _ in range(e)]
assert not list(lines) and all(min(row)>=0 and len(row)==P for row in a)
def weight(M):
    return sum(a[x][y] for x,y in M if 0<=x<37)
B=max(weight(sites(o,d,j)) for o in 'VH' for d in range(40) for j in range(P))
C=max(weight(sites('S',d,j)) for d in range(40) for j in range(P))
R=34*B+9*C-sum(map(sum,a))
assert (B,C,R)==(1048569,319708,537678)
groups=[('V',0,0),('V',7,45),('V',4,6),('V',11,5),('S',2,8),('S',2,9),
        ('V',8,12),('V',1,13),('V',5,19),('V',0,22),('V',9,25),
        ('V',3,27),('V',7,33),('V',0,34),('V',3,39),('H',9,41)]
assert len(set.union(*(centers(*q) for q in groups)))==4*14+2
M=Counter(u for q in groups for u in sites(*q))
assert all(M[x,y] for x in range(9) for y in range(P))
W=sum(k-(x>=0) for (x,y),k in M.items())
charges=[0]*P
for o,d,j in groups:
    cost=(C if o=='S' else B)-weight(sites(o,d,j))
    assert cost>=0
    charges[(j+(6 if o=='V' else 3))%P]+=cost
for (x,y),k in M.items():
    if x>=0:charges[y]+=(k-1)*a[x][y]
assert all(P*sum(charges[:k])<=R*k for k in range(1,P+1))
slack=R-sum(charges)
assert W==112 and slack==17014
print('front only','targets',9*P,'bars',14,'singletons',2,'W',W,'price',sum(charges),'remaining',slack)
x,y=10,37
assert M[x,y]==0
candidates=[(o,x-u,(y-v)%P) for o in 'VHS' for u,v in F[o]]
assert len(set(candidates))==105
moves=[]
for q in candidates:
    Q=sites(*q)
    extra=(C if q[0]=='S' else B)-weight(Q-M.keys())
    waste=sum(int(i<0 or M[i,j]>0) for i,j in Q)
    moves.append((extra,waste,q))
best=min(moves)
assert best==(148301,8,('S',11,39)) and best[0]>slack
safe=min(m for m in moves if W+m[1]<=117)
assert safe==(210102,5,('S',11,35))
print('target',(x,y),'choices',len(candidates),'cheapest',best,'cheapest under waste budget',safe)
print('NO COMPLETION of these groups within the width-34 V9 terminal budgets')
print('PASS')
