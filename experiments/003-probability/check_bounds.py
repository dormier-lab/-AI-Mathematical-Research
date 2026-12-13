"""Reproduce the two-dimensional bounds in proofs/003-probability/martingale/proof.md. Standard library only."""
from fractions import Fraction as Q
from math import factorial, exp

x = Q(43, 25)
terms = [x**(2*k+2)/(2**k*factorial(k)*(2*k+2)*(2*k+1)) for k in range(7)]
assert sum(terms[:6]) + Q(4,3)*terms[6] < Q(199, 100)
assert x**4 + 8*x*x > 32

def abs_terms(n, x):
    # 1 - M(-1/(2n),1/2,x^2/2); all terms positive
    a = x*x/(2*n)
    for k in range(1, 21):
        yield a
        a *= (Q(k) - Q(1,2*n)) * x*x / ((2*k+1)*(k+1))
    yield a

def certify_root(n, goal, lo, hi):
    # Consecutive ratios after 20 terms are < 2/21 for x <= 2.
    p, q = list(abs_terms(n,lo)), list(abs_terms(n,hi))
    assert sum(p[:-1]) + Q(21,19)*p[-1] < goal < sum(q[:-1])
    print("Root bracket", n, str(float(lo)), str(float(hi)))
    return float((lo+hi)/2)

c=certify_root(2, 1, Q('1.64380019045284'), Q('1.64380019045285'))
a=certify_root(1, 2, Q('1.72369592758273'), Q('1.72369592758274'))
for v in [2,4]:
    b=v/(2*c)
    inc=c*b*b*(1-exp(-b*b/4))/(12*v*(1+b*b/(2*v)))
    print("v",v,"increment",inc,"lower",c+inc)
eta = 1/sum(a**(2*k+1)/(2**k*factorial(k)*(2*k+1)) for k in range(40))
w=a**4+8*a*a-32
d=16*a+4*a**3
print("independent upper", a-eta*w*w/(2*d*d))
