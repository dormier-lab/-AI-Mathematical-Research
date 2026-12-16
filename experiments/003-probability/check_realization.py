"""Exact checks for realization.md and the spectral tail estimate in spectrum.md."""
from fractions import Fraction as Q
from itertools import combinations_with_replacement

if not __debug__:
    raise RuntimeError("Run with assertions enabled")

# q=1/2. Squared spectral ratios. The inverse theorem supplies rates and weights.
r = Q(1, 4)
coeff = [-Q(1, 512), Q(21, 256), -Q(21, 32), Q(1)]
y = [r**i + c / 100000 for i, c in enumerate(coeff + [Q(0)] * 12)]
assert 1 > y[0] and y[-1] > 0 and all(a > b for a, b in zip(y, y[1:]))
negative = []
for m in range(1, 13):
    total = sum(v**m for v in y)
    sign_test = 1 - (1 - r**m) * total
    assert sign_test
    if sign_test < 0:
        negative.append(2*m)
assert negative == [2, 6]
assert total < 1  # At m=12, hence also for every larger m.
print("q=1/2, 16 spectral ratios, negative orders:", negative)
print("All remaining signs positive. Tail certified from order 24.")

# Weakly decreasing nonnegative integer 10-tuples with sum at most 12.
# Generate in reverse order. Include all nine comparisons at the zero vector.
checks = ties = 0
for tup in combinations_with_replacement(range(13), 10):
    L = sum(tup)
    if L > 12:
        continue
    for M in range(1, 10):
        lhs = 4*M*sum(v*v for v in tup[:-M])
        assert lhs <= L*L
        flat = 2*M <= 10 and tup == (0,) * (10-2*M) + (tup[-1],) * (2*M)
        assert (lhs == L*L) == (L == 0 or flat)
        checks += 1
        ties += lhs == L*L
assert (checks, ties) == (2421, 22)
print("Square tail comparisons:", checks, "equalities:", ties)
