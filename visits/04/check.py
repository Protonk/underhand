"""Exact checks of the visitor's two proposed refinements.

From the checkout run python3 visits/04/check.py.
"""

from fractions import Fraction as Q
from itertools import product
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
from clients.shear.check import arc, coefficient, root, subtract, terms


def ratios():
    a, c = Q(1, 32), coefficient(384)
    signs = (1, 1, -1, 1)

    def travel(t):
        return arc(t, root(t, a, 384), root(t, a/2, 384), c)

    full = travel(signs)
    for j, reported in enumerate([70368499, 93805029, 98493956], 1):
        p, n = signs[:j], 2**j
        s, t = root(p, a, 384)
        x, y = subtract(full, travel(p))
        low = x*2**n/(c[1]*t**(n*n))
        high = y*2**n/(c[0]*s**(n*n))
        assert reported < 10**8*low <= 10**8*high < reported+1
        print(f"N={n}   ratio 0.{reported:08d}...")

    # Bound J(S) by bounding F/c and S F'/c separately.
    s, t = root(signs, a, 384)
    lo = hi = slope_lo = slope_hi = Q(0)
    for n, eps in terms(signs):
        power = n*n
        u, v = sorted([eps*q**power / 2**n for q in (s, t)])
        lo += u
        hi += v
        slope_lo += power*u
        slope_hi += power*v
    assert slope_lo > 0
    assert 100056456 < 10**8*lo/slope_hi <= 10**8*hi/slope_lo < 100056457
    print("Four-term endpoint multiplier 1.00056456...")


def halves():
    # Literal colours. One cell of length error for each black arc.
    size = 128
    lengths = range(63, 66)

    def dark(origin, length):
        return {(origin+j) % size for j in range(length)}

    def report(d, e, alpha, beta, t):
        return tuple(len(dark(t+x, alpha) ^ dark(-x, beta)) for x in (0, d, d+e))

    # These test arcs satisfy the geometric bounds with a = 24 cells.
    def records(d, e):
        return {report(d, e, alpha, beta, t)
                for alpha, beta, t in product(lengths, lengths, range(size))}

    left, right = records(13, 6), records(10, 5)
    assert min(max(abs(i-j) for i, j in zip(x, y)) for x in left for y in right) == 2
    # The extremal setting v = 3.5 cells is off the grid of integer origins.
    # Unequal arc lengths allow the required half-cell difference of centres.
    x, y, z = report(13, 6, 63, 63, 64-26)
    assert (abs(y-x), abs(z-y)) == (4*13-2, 4*6-2)
    # A sufficiently long flat portion admits wholly constant readings.
    for d, e in [(13, 6), (10, 5)]:
        assert report(d, e, 44, 44, 64-d-e) == (88, 88, 88)
    print("Two too-small changes, the sharp separation and a flat triple checked.")


def speed():
    discount = Q(3, 4)-Q(17, 16)*(Q(6, 5*16)+Q(1, 4))
    assert discount > Q(2, 5)
    assert Q(51, 40)/16/Q(2, 5) < Q(1, 5)
    assert 8*Q(17, 30)**16 < Q(1, 5)
    low = Q(15, 17)-Q(17, 30)
    high = Q(17, 15)-Q(15, 34)
    assert low/(2*high) == Q(161, 706) > Q(1, 5)
    print("Both strict one-fifth comparisons checked.")


if __name__ == "__main__":
    ratios()
    halves()
    speed()
