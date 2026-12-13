"""Exact rational certificates for the threshold table in rad_review.md."""
from fractions import Fraction as Q
from math import factorial

def B(x):
    return 2*(x*x+2)/(5*(x**3+3*x)*sum((x*x/2)**j/factorial(j) for j in range(17)))

def verify():
    K=Q(69,25)
    rows=[((3-K)**2/(K*K/2-3),'1.956','0.247',Q(1,4)),
          (Q(1,7),'2.06','0.192',Q(29,128)),
          (Q(1,5),'2.14','0.158',Q(3,16)),
          (Q(1,3),'2.31','0.102',Q(7,64))]
    for m,h,t,lower in rows:
        h=Q(h)
        # h is below the positive root at u=sqrt(m).
        a=(2*K-3)*h*h-(2*K+3)*m-8
        assert a<=0 or a*a<4*h*h*m
        assert 4-2*h <= 0 or (4-2*h)**2 < m
        assert Q('3.18')*(3*B(h)+4*B(Q(4))) < Q(t) < lower
    h=1+Q('1.95')
    assert (2*K-3)*h*h-2*h-(2*K+3)<8
    assert 2*(2*K-3)*h-2*(h+1)-2*(2*K+3)<0
    assert Q('1.95')**2-1 > Q('1.67')**2
    assert Q('3.90')**2-1 > Q('3.76')**2
    assert Q('3.18')*(3*B(Q('1.67'))+4*B(Q('3.76')))<Q('0.470')
    d=Q('0.39')
    v=1-6*d*d
    assert (1-2*d*d)/d-2*d < Q('1.4142')
    assert Q('1.4142')**2 < 2
    assert (Q('1.4142')-2*d)**2 > Q('2.14')**2*v
    assert 2 > Q('4.7')**2*v
    assert Q('3.18')*(15*B(Q('2.14'))+42*B(Q('4.7')))<Q('0.785')
    print("All rational threshold checks passed (conditional on the cited tail inequalities).")
if __name__ == "__main__":
    verify()
