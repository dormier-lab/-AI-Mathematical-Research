#!/usr/bin/env python3
"""Finite checks for 003. Run with python3 check_atomic_threshold.py."""

from collections import Counter
from fractions import Fraction


def coefficients(law, t, limit):
    """Return A[n] = W**n a_n for integer weights of total W, with A[0] unused."""
    # Each surviving word has weight equal to the product of its letter weights.
    # P[n] = W**n p_n, so the convolution needs no further scaling.
    states = {0: 1}
    P, A = [1], [0]
    for n in range(1, limit + 1):
        survivors = Counter()
        for z, mass in states.items():
            for x, weight in law.items():
                new_z = x - t * z
                if weight and new_z >= 0:
                    survivors[new_z] += mass * weight
        states = survivors
        P.append(sum(states.values()))
        A.append(n * P[n] - sum(A[j] * P[n - j] for j in range(1, n)))
    return A


def between_thresholds(n, lucas):
    """Bisect for a rational r strictly between the roots at n-2 and n."""
    lo, hi = Fraction(1), Fraction(2)
    for _ in range(64):
        r = (lo + hi) / 2
        if r ** (n - 2) <= lucas[n - 2] - 1:
            lo = r
        elif r ** n >= lucas[n] - 1:
            hi = r
        else:
            return r
    raise AssertionError(f"No witness found for n={n}")


def check_thresholds():
    A = coefficients({0: 3, 1: 2, 3: 2}, 2, 4)
    a2, a4 = Fraction(A[2], 7**2), Fraction(A[4], 7**4)
    assert (a2, a4) == (Fraction(1, 49), Fraction(-15, 2401))
    print(f"Weights (3, 2, 2) on (0, 1, 3): a2={a2}, a4={a4}")

    lucas = [2, 1]
    for _ in range(2, 33):
        lucas.append(lucas[-1] + lucas[-2])
    print(" m   r (weights r:1:1)   first negative index")
    for m in range(2, 17):
        n = 2 * m
        r = between_thresholds(n, lucas)
        b, c = r.numerator, r.denominator
        A = coefficients({0: b, 1: c, 3: c}, 2, n)
        for j in range(1, n + 1):
            assert A[j] == b**j + c**j - (-c)**j * lucas[j], (m, j)
        assert min(A[1:n]) > 0 and A[n] < 0, (m, r)
        print(f"{m:2}   {str(r):19} {n:2}")


def compositions(total, size):
    """Enumerate ordered nonnegative integer weights, including zero entries."""
    if size == 1:
        yield (total,)
    else:
        for w in range(total + 1):
            for tail in compositions(total - w, size - 1):
                yield (w,) + tail


def check_signed_support():
    support = (-1, 0, 1, 2, 3, 4)
    signs = Counter()
    for weights in compositions(8, len(support)):
        law = dict(zip(support, weights))
        for t in (Fraction(3, 2), 2, Fraction(5, 2)):
            A2 = coefficients(law, t, 2)[2]
            # Multiply the probability identity by 8**2. Use strict endpoints.
            band = sum(law[x] * law[y] for x in support for y in support
                       if x > 0 and x < t * y and y < t * x)
            assert A2 == law[0]**2 - band, (weights, t)
            signs[(A2 > 0) - (A2 < 0)] += 1
    assert signs == {-1: 3274, 0: 108, 1: 479}, signs
    print(f"{sum(signs.values())} signed-support cases: "
          f"{signs[-1]} negative, {signs[0]} zero, {signs[1]} positive")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O so assertions are enabled.")
    check_thresholds()
    check_signed_support()
