"""Exact endpoint test. All masses below have denominator 7**length."""
from fractions import Fraction
from itertools import product
from math import prod

weights = {-1: 1, 0: 2, 1: 3, 2: 1}
N = 7


def path(word, t):
    y = [0]
    for x in word:
        y.append(x - t*y[-1])
    return y


def survives(word, t, strict_even=False):
    return all(v >= 0 and not (strict_even and i and i % 2 == 0 and v == 0)
               for i, v in enumerate(path(word, t)))


def check(t):
    p, b, r = [], [], []
    singletons = count = 0
    for n in range(N+1):
        p.append(0)
        b.append(0)
        r.append(0)
        for word in product(weights, repeat=n):
            count += 1
            mass = prod(weights[x] for x in word)
            p[n] += mass * survives(word, t)
            b[n] += mass * survives(word, 1/t, True)
            walls = [-v / (-t)**i for i, v in enumerate(path(word, t))]
            lo = max(walls[::2])
            hi = min(walls[1::2]) if n else None
            good = n == 0 or lo <= hi
            singletons += lo == hi
            r[n] += mass * good
            for parity in range(min(n, 1)+1):
                indices = range(parity, n+1, 2)
                cuts = [k for k in indices if survives(word[k:], t)
                        and survives(word[:k][::-1], 1/t, True)]
                end = hi if parity else lo
                assert cuts == ([next(k for k in indices if walls[k] == end)]
                                if good else [])
        for i in range(n+1):
            assert r[n] <= r[i]*r[n-i] and p[n] <= p[i]*r[n-i]
        assert sum(b[i]*p[n-i] for i in range(0, n+1, 2)) == r[n]
        assert sum(b[i]*p[n-i] for i in range(1, n+1, 2)) == r[n] - (n == 0)
        assert sum((2*r[i] - (i == 0))*(-1)**(n-i)*p[n-i]
                   for i in range(n+1)) == p[n]
        if n % 2 and t <= 1:
            m = (n+1)//2
            mid = sum(p[i]*p[n-i] for i in range(m))
            assert r[n] <= mid <= p[m]*sum(r[i]*r[m-1-i] for i in range(m))
    print(f"t={t} words={count} singleton_intervals={singletons}")
    print("p", p)
    print("b", b)
    print("r", r)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions")
    for parameter in (Fraction(1, 2), Fraction(1), Fraction(2)):
        check(parameter)
