"""Exact finite checks for the log-concave cycle inequalities. Run with assertions."""
from fractions import Fraction as F
from math import comb


def step(h, q, d):
    # T h(x) = integral from q*x to 1 of (d+1)*z**d*h(z-q*x) dz.
    out = [F(0)] * (len(h) + d + 1)
    for j, c in enumerate(h):
        for i in range(j+1):
            w = c * (d+1) * comb(j, i) * (-q)**(j-i) / (d+i+1)
            out[j-i] += w
            out[j+d+1] -= w * q**(d+i+1)
    return out


def bernstein(h, n):
    return [sum(c * F(comb(k, j), comb(n, j)) for j, c in enumerate(h[:k+1]))
            for k in range(n+1)]


def check(q, d, N):
    h = [F(1)]
    p, W = [F(1)], [F(0)]
    for n in range(1, N+1):
        prev, h = h, step(h, q, d)
        p.append(h[0])
        W.append(n*p[n] - sum(W[k]*p[n-k] for k in range(1, n)))
    assert W[1] == 1 and W[2] == 1 - q**(d+1)
    # Compare with an independent bracket from the last two iterates.
    for _ in range(8):
        prev, h = h, step(h, q, d)
    degree = len(h)-1
    den = bernstein(prev, degree)
    assert min(den) > 0
    ratios = [a/b for a, b in zip(bernstein(h, degree), den)]
    lo, hi = min(ratios), max(ratios)
    assert 0 < lo <= hi <= 1
    for n in range(1, N+1):
        factor = 1 - (-q)**n
        # The entire outer interval for lambda must satisfy both bounds.
        assert min(1, factor) * hi**n <= W[n] <= max(1, factor) * lo**n
    print(f"q={q} d={d} orders=1..{N} passed")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions")
    for q in (F(1, 4), F(1, 2), F(3, 4)):
        for d in (0, 1, 2):
            check(q, d, 12)
