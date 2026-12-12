"""Integer validation of the 20-row free-inside side certificate.
Run Python 3, no arguments. No numerical LP code is used for validation.
"""
from fractions import Fraction
from itertools import product

T = {(0, 0)} | {(x, y) for x, y in product(range(-3, 4), repeat=2)
                if abs(x)+abs(y) == 3}
v = (23625,0,0,0,0,0,7425,4422,236,1440,2513,2792,3429,2551,
     2265,2757,2448,3143,2578,2570)
base = 2700
A = sum(v) - len(v)*base
assert A == 10194
for name, P in [('single', [(0,0)]), ('parallel', [(i,0) for i in range(4)]),
                ('normal', [(0,i) for i in range(4)])]:
    C = {(x+i, y+j) for x, y in T for i, j in P}
    assert len(C) == (13 if len(P)==1 else 46)
    assert max(abs(x-i)+abs(y-j) for (x,y),(i,j) in product(C, repeat=2)) <= 9
    slacks = []
    for d in range(len(v)+4):
        B = sum(d+y+j < 0 for x,y in T for i,j in P)
        lhs = sum(v[d+y] if d+y<len(v) else base for x,y in C if d+y>=0)
        slack = base*len(C)+12150*B-lhs
        if slack < 0:
            raise ValueError((name, d, slack))
        slacks.append(slack)
    print(name, slacks)
print('excess', A, 'per side', Fraction(A,13500), 'square', Fraction(4*A,13500))
print('PASS')

