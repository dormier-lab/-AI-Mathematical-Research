"""Direct verification of the signed-weight lemma (Python 3, no dependencies)."""
from itertools import product

if not __debug__:
    raise RuntimeError("Run without -O")

W = [[13, 5, 0, 0], [5, 3, 1, 0], [0, 1, 0, 0], [0, 0, 0, -1]]


def weight(x, y):
    i, j = min(x, 15-x), min(y, 15-y)
    if min(i, j) < 0:
        return -4
    if max(i, j) < 4:
        return W[i][j]
    return 3 * (min(i, j) == 0) - (min(i, j) == 3)


def slack(x, y):
    return -sum(weight(x+u, y+v) for u, v in product(range(-3, 4), repeat=2)
                if abs(u)+abs(v) in (0, 3))


for i in range(8):
    print(*(slack(i, j) for j in range(8)))
assert all(slack(x, y) >= 0 for x, y in product(range(16), repeat=2))
assert sum(weight(x, y) + min(weight(x, y), 0)
           for x, y in product(range(16), repeat=2)) == 2*(16+16)+72
print("Weight inequality passed for all 256 representatives.")

