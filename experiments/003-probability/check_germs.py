"""Exact labelled-word checks of the two boundary corrections for 003."""

from fractions import Fraction as Q
from itertools import product


def states(word, t, x):
    xs = [x]
    for u in word:
        xs.append(u - t * xs[-1])
    return xs


def trace(word, t):
    """Ruelle's open domain uses times 0,...,n-1 only."""
    a, b = Q(0), Q(8)
    slope, c = Q(1), Q(0)
    for u in word:
        if slope > 0:
            a = max(a, -c / slope)
            b = min(b, (8 - c) / slope)
        else:
            b = min(b, -c / slope)
            a = max(a, (8 - c) / slope)
        slope, c = -t * slope, u - t * c
    if a >= b:
        return 0
    left, right = c + (slope - 1) * a, c + (slope - 1) * b
    if slope < 0:
        return int(left > 0 > right)
    return int(left >= 0 >= right) - int(left < 0 < right)


def cycles(word, t):
    """Solve the closed equations separately. At resonance test zero starts
    in every rotation and check strict feasibility by interval arithmetic."""
    n = len(word)
    c = states(word, t, Q(0))[-1]
    slope = (-t) ** n

    def both(xs):
        zeros = {i % 2 for i, x in enumerate(xs[:-1]) if x == 0}
        return bool(zeros) and (n % 2 == 1 or len(zeros) == 2)

    if slope != 1:
        xs = states(word, t, c / (1 - slope))
        assert xs[-1] == xs[0]
        if min(xs) < 0:
            return 0, 0
        return int(both(xs)), (1 if slope < 1 else int(both(xs)) - int(min(xs) > 0))
    if c:
        return 0, 0
    xs = states(word, t, Q(0))
    feasible = -min(xs[::2]) <= min(xs[1::2])
    for i in range(n):
        ys = states(word[i:] + word[:i], t, Q(0))
        if min(ys) >= 0 and both(ys):
            return 1, int(feasible)
    return 0, int(feasible)


def check(t, limit):
    p, g, h, ell, boundary, coeff = [1], [1], [0], [0], [0], [0]
    count = 0
    for n in range(1, limit + 1):
        for seq in p, g, h, ell, boundary, coeff:
            seq.append(0)
        for word in product((-1, 0, 1, 2), repeat=n):
            count += 1
            f = states(word, t, Q(0))
            b = states(word[::-1], 1 / t, Q(0))[::-1]
            viable = min(f) >= 0
            p[n] += viable
            g[n] += viable and min(f[1::2]) > 0
            h[n] += (viable and n % 2 == 1 and f[-1] == 0 and 0 not in f[1:-1:2])
            cuts = sum((-1) ** (n - k) for k in range(n + 1)
                       if min(f[:k + 1]) >= 0 and min(b[k:]) >= 0)
            assert cuts == int(viable and n % 2 == 0 and f[-1] == 0)
            both, signed = cycles(word, t)
            term = trace(word, t)
            assert term + both == signed, (word, t)
            ell[n] += term
            boundary[n] += both
            coeff[n] += signed
        # All probabilities at order n scaled by 4**n.
        assert n * g[n] == sum(ell[k] * g[n-k] for k in range(1, n+1))
        assert p[n] == g[n] + sum(h[k] * p[n-k] for k in range(1, n+1))
        assert boundary[n] == n*h[n] + sum(h[k]*boundary[n-k] for k in range(1, n))
        assert n * p[n] == sum(coeff[k] * p[n-k] for k in range(1, n+1))
    print(f"t={t}: {count} words passed")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O.")
    for parameter in (Q(1, 2), Q(1), Q(3, 2), Q(2)):
        check(parameter, 6)
