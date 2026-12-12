"""An exact lower bound on the loss from charging uncovered sites independently."""
from fractions import Fraction as Q
T={(0,0)}|{(u,v) for u in range(-3,4) for v in range(-3,4) if abs(u)+abs(v)==3}
F={o:{(i+j*(o=='H'),k+j*(o=='V')) for i,k in T for j in range(1 if o=='S' else 4)} for o in 'VHS'}

# Coefficients scaled by 36. Anchors are minimum endpoints.
patterns=[
 (46,14,[('V',0,8),('V',3,1),('V',6,8),('V',10,0),('H',10,5)]),
 (54,7,[('H',0,0),('H',7,4)]),
 (16,9,[('V',7,1),('H',0,7)]),
 (6,13,[('V',0,3),('V',7,3),('H',2,11)]),
 (1,8,[('V',1,1),('V',7,5)])]
singleton_prices=[(16,2),(14,6),(6,7)]
coeff=[0]*9
rhs=Q(0)
for k,p,L in patterns:
    hits=set(); centers=set(); charge=0
    for o,d,j in L:
        C={(d+h*(o=='H'),(j+h*(o=='V'))%p) for h in range(4)}
        assert len(C)==4 and not C&centers
        centers|=C
        # The bill counts periodic incidences, not distinct residues.
        for x,y in F[o]:
            if x+d<9:
                charge+=1
                if x+d>=0:hits.add((x+d,(j+y)%p))
    holes=[sum((x,y) not in hits for y in range(p)) for x in range(9)]
    residual=Q(497*p,46)-charge
    rhs+=k*residual
    coeff=[a+k*b for a,b in zip(coeff,holes)]
    print('period',p,'bill',charge,'holes',holes,'residual',residual)
print('weighted holes',coeff)
for k,d in singleton_prices:
    n=[sum(x+d==i for x,y in T) for i in range(9)]
    bill=sum(x+d<9 for x,y in T)
    coeff=[a-k*b for a,b in zip(coeff,n)]
    rhs-=k*bill
    print('singleton depth',d,'bill',bill,'multiplicities',n)
assert all(a<=0 for a in coeff)
bound=rhs/sum(k for k,d in singleton_prices)
assert bound>10
print('remaining coefficients',coeff,'lower bound',bound)
