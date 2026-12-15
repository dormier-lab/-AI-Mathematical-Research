"""Exact checks for spectrum.md. Run with Python 3, assertions enabled."""
from fractions import Fraction as F
from itertools import product
from sys import version

if not __debug__:
    raise RuntimeError("Enable assertions")


def mul(A, B):
    return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)] for row in A]


def coefficients(q, rates, w, alpha, limit):
    # Starting at zero, represent the surviving positive density after n
    # steps in the basis r_i exp(-r_i y). Zeros have mass alpha**n.
    d = len(w)
    assert 0 < q < 1 and sum(w)+alpha <= 1
    C = [[v*s/(s+q*r) for v,s in zip(w,rates)] for r in rates]
    power = [[int(i == j) for j in range(d)] for i in range(d)]
    mass = [F(0)]*d
    p, a = [F(1)], [F(0)]
    for n in range(1,limit+1):
        mass = [v*(alpha**(n-1)+sum(m*r/(r+s/q) for m,r in zip(mass,rates)))
                for v,s in zip(w,rates)]
        p.append(alpha**n+sum(mass))
        a.append(n*p[n]-sum(a[i]*p[n-i] for i in range(1,n)))
        power = mul(power,C)
        trace = sum(power[i][i] for i in range(d))
        assert a[n] == alpha**n+(q**n-(-1)**n)*trace
    return a


print(version.split()[0])
cases = 0
for d,q,alpha in product(range(1,5),[F(1,4),F(1,2),F(4,5)],[F(0),F(1,5),F(3,5)]):
    for rho in [1-alpha,(1-alpha)/2]:
        weights = [rho*2*i/(d*(d+1)) for i in range(1,d+1)]
        coefficients(q,[1,3,7,40][:d],weights,alpha,16)
        cases += 1
print(cases, "laws through n=16, all identities passed")

# Rational isolated obstruction: q=1/2, rates 1 and 40.
w = F(10000,28837)
alpha = 1-2*w
a = coefficients(F(1,2),[1,40],[w,w],alpha,15)
assert [n for n in range(1,16) if a[n] <= 0] == [6]
assert a[6] < 0
print("only nonpositive order through 15 is 6, a6 =",a[6])
# For n >= 16 use upper enclosures on both eigenvalues separately.
u = F(21687,100000)
assert (u-F(1,100000))**2 < F(160,81*42) < u*u
r1 = (F(2,3)+u)*w/alpha
r2 = (F(2,3)-u+F(1,100000))*w/alpha
assert 0 < r2 < r1 < 1 and r1**16+r2**16 < 1
print("all n >= 16 strictly positive by rational spectral bounds")
