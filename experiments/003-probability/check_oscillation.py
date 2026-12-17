"""Exact interval and integer checks for oscillation.md. Python 3, no dependencies."""
from fractions import Fraction as Q
from itertools import product

if not __debug__:
    raise RuntimeError("Enable assertions.")

# At t=4 verify the entire finite tree of positive runs using interval arithmetic.
q = Q(1, 4)
eta = q*q*(1-2*q)/16
levels = {"L": q-q*q/2, "H": Q(1)}
live = {"": (Q(0), Q(0))}
for length in range(1, 5):
    for word in map("".join, product(levels, repeat=length)):
        if word[:-1] not in live:
            continue
        lo, hi = live[word[:-1]]
        x = levels[word[-1]]
        a, b = x-eta-hi/q, x+eta-lo/q
        assert a > 0 or b < 0
        if a > 0:
            live[word] = a, b
assert set(live) == {"", "H", "L", "LH", "LHH"}
print("t=4, half-width", eta, "positive survivors including empty:", sorted(live))

# Independently propagate the atomic law at 0,7/32,1 using states scaled by 32.
# P[n]=13^n p_n and A[n]=13^n a_n from P'=P(log P)'.
states = {0: 1}
P, A = [1], [0]
s0, s1 = 2, 1
for n in range(1, 257):
    new = {}
    for y, mass in states.items():
        for x, w in [(0, 6), (7, 4), (32, 3)]:
            z = x-4*y
            if z >= 0:
                new[z] = new.get(z, 0) + w*mass
    states = new
    P.append(sum(states.values()))
    A.append(n*P[n]-sum(A[j]*P[n-j] for j in range(1, n)))
    assert A[n] == 6**n - (-1)**n*(6**n + s1)
    assert A[n] != 0 and (n % 2 == 0 or A[n] > 0)
    s0, s1 = s1, s1-6*s0
print("Atomic recursion through 256 matched. First 16 even signs:",
      "".join("+" if a > 0 else "-" for a in A[2:33:2]))

# Independent interval check of all blocks in the derivative lower bound.
# Arbitrary A and B run lengths follow by invariance. C^K creates a
# smaller invariant interval which the return letter sends back to the start.
for q in (Q(1, 20), Q(1, 4), Q(1, 2), Q(4, 5), Q(19, 20), Q(99, 100)):
    B = q*(1-q)/4
    low = B**2
    delta = low/8
    J = q/(1+q)+delta
    eta = (1-q)*delta/16
    for level in (low, B, Q(1)):
        floor = level-eta-q*(level+eta)
        assert floor > 0 and q*floor > B*level+eta
    K, power = 0, Q(1)
    while power*(1+eta) >= delta/8:
        K += 1
        power *= q
    radius = power*(1+eta) + eta/(1-q)
    assert radius < delta/4 and eta+q*radius < delta
    assert J-q/(1+q) == delta
    print("q =", q, "certified K =", K)
