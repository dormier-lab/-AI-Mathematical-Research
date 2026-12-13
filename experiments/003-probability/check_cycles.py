from fractions import Fraction as Q
from itertools import product
from math import prod
def calc(word):
    # Independently solve the linear inequalities in one initial value.
    lo,hi=Q(0),None
    b,k=Q(0),Q(1)
    survives=True
    for theta,x,_ in word:
        k,b=theta*k,theta*b+x
        if b<0: survives=False
        if k<0:
            hi=min(hi,-b/k) if hi!=None else -b/k
        elif k>0:lo=max(lo,-b/k)
        elif b<0:
            return False,0
    if hi!=None and hi<lo:return survives,0
    if hi==None:return survives,int(b+(k-1)*lo>=0)
    if k==1:return survives,int(b==0)
    root=b/(1-k)
    if k<1:return survives,int(lo<=root<=hi)
    return survives,int(lo==root==hi)-int(lo<root<hi)
def test(inputs,nmax):
    inputs=tuple((Q(theta),Q(x),weight)for theta,x,weight in inputs)
    ps=[1];a=[0]
    for n in range(1,nmax+1):
        p,c=0,0
        for word in product(inputs,repeat=n):
            w=prod(x[-1] for x in word)
            surv,tr=calc(word)
            p+=surv*w;c+=tr*w
        ps.append(p)
        an=n*p-sum(a[j]*ps[n-j] for j in range(1,n))
        assert an==c, (inputs,n,a,an,c)
        a.append(an)
    print('ok',str(inputs),'weighted numerators',a[1:])
for theta in (Q(-3,2),-1,Q(-1,2),-2,Q(1,2),1,2):
    test([(theta,x,w) for x,w in [(0,2),(1,3),(2,1)]],7)
test([(-1,1,1),(-1,2,2),(-1,3,3)],7)
test([(Q(-1,2),1,1),(Q(1,2),-1,2),(-1,0,1),(1,1,1)],6)
test([(-2,1,1),(Q(-1,2),-1,2),(-1,0,1),(1,2,1)],6)
test([(-1,1,1),(0,0,2),(-1,-1,1),(1,2,1)],6)
