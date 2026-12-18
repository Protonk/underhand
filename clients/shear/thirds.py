"""Finite checks for §8b. Run python3 -m clients.shear.thirds at the root."""

from collections import defaultdict
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement, product
from math import isqrt

from clients.shear.check import coefficient, subtract


def arc(sign, left, right, speed):
    """Bound the arc over an interval of u = tan(delta)/sqrt(3). Stop at 4."""
    assert 0 <= left <= right <= Q(1, 10**18)
    bits = 128

    def curve(u, v):
        # In this range g2 increases. For g4 the numerator is a product
        # of positive factors with 1-6v-3v^2 the only decreasing one.
        t = 1 + 3*u*u
        g2 = (1+3*u)*t/(1-u)**3
        g4 = (1+3*u)*(1-6*v-3*v*v)*t**6/(1-u)**15
        assert Q(1, 2) < g2 < 2 and Q(1, 2) < g4 < 2
        return Q(1, 2), -g2/4, sign*g4/16

    lo, hi = curve(left, right), curve(right, left)
    powers = (1, 4, 16)
    low = tuple(map(min, lo, hi))
    high = tuple(map(max, lo, hi))

    def root(coeffs, target):
        x, y = Q(0), Q(1, 4)
        for _ in range(bits):
            z = (x+y)/2
            h = sum(a*z**p for a, p in zip(coeffs, powers))
            # Both sides are positive. Compare sqrt(3) h / 2 with target.
            assert h > 0
            if 3*h*h < 4*target*target:
                x = z
            else:
                y = z
        return x, y

    def integral(coeffs, start, end):
        return sum(a*(start**p-end**p)/p for a, p in zip(coeffs, powers))

    # Integrate the lower curve over the inner interval and conversely.
    start = root(high, speed)[0], root(low, speed)[1]
    end = root(high, speed/2)[0], root(low, speed/2)[1]
    assert 0 < end[0] <= end[1] < start[0] <= start[1]
    c = coefficient(bits)
    return (c[0]*integral(low, start[0], end[1]),
            c[1]*integral(high, start[1], end[0]))


def setting():
    left, right = Q(54, 10**20), Q(55, 10**20)

    def compare(j, u, v, lower, upper, places):
        a = Q(1, j)
        lo, hi = subtract(arc(-1, Q(0), Q(0), a), arc(1, u, v, a))
        assert lower < lo*10**places <= hi*10**places < upper

    # Bounds in thirds.md. The last two hold over the entire bracket.
    compare(64, left, left, 250, 251, 29)
    compare(64, right, right, -130, -129, 28)
    compare(32, left, right, 551, 552, 22)
    compare(128, left, right, -537, -518, 28)
    print("§8b   Later arcs cross. Earlier and following arcs separated throughout the bracket.")


def corners():
    # An argument for B starts anywhere on 96 cells and gains twice the arc.
    # Visit all positive integral triples with total gain below a quarter turn.
    reports = defaultdict(set)
    histories = pairs = 0
    patterns = set()
    for x, y, z in combinations(range(1, 12), 3):
        arcs = (x, y-x, z-y)
        for phase in range(96):
            gaps = [(phase+2*i) % 96 for i in (0, x, y, z)]
            report = tuple(2*min(g, 96-g) for g in gaps)
            reports[report].add(arcs)
            histories += 1
    for group in reports.values():
        for first, second in combinations(sorted(group), 2):
            diff = tuple((x > y)-(x < y) for x, y in zip(first, second))
            assert 0 in diff
            if diff.count(0) == 1:
                assert diff in ((-1, 1, 0), (0, -1, 1))
                patterns.add(diff)
            pairs += 1
    assert len(patterns) == 2 and histories == 15840 and pairs == 2640
    print(f"§8b   {histories} histories, {pairs} pairs of different arcs with equal reports.")


def triples():
    # Twice the sine in Z[sqrt(3)] on the twelfth roots of unity.
    sines = [(0, 0), (1, 0), (0, 1), (2, 0), (0, 1), (1, 0)]
    sines += [(-a, -b) for a, b in sines]
    # Integral of each harmonic from q=1/4 to q=1/8, scaled by 2^207.
    coeffs = []
    for n in (1, 2, 4, 8):
        num = 2**207 * (2**(n*n)-1)
        den = n*n * 2**(n+3*n*n+1)
        assert num % den == 0
        coeffs.append(num//den)
    count = 0
    for xs in combinations_with_replacement(range(12), 3):
        third = xs == (xs[0], xs[0]+4, xs[0]+8)
        for k in range(4):
            for tail in product((-1, 1), repeat=k):
                def vanishes(shift):
                    a = b = 0
                    for j, sign in enumerate((1,)+tail):
                        for x in xs:
                            u, v = sines[((x+shift) << j) % 12]
                            a += sign*coeffs[j]*u
                            b += sign*coeffs[j]*v
                    return a == b == 0

                original = vanishes(0)
                for shift in range(1, 6):
                    moved = vanishes(shift)
                    assert (original and moved) == third
                    count += 1
    assert count == 27300
    print(f"§8b   {count} trials on 364 triples, including repeated places.")


def cat():
    # Black strip 1/5 < x < 1/3. Probe p=(1,beta)/4, beta=(sqrt(5)-1)/2.
    # Write coordinates as rows acting on p, reducing modulo 1 only at the end.
    scale = 2**256
    beta = (isqrt(5*scale**2) - scale)//2

    def ink(row):
        a, b = row
        lo, hi = sorted((a*scale+b*beta, a*scale+b*(beta+1)))
        if 0 < lo <= hi < scale//2:
            return 0
        assert 4*scale < 5*lo and 3*hi < 4*scale
        return 1

    def forward(row):
        a, b = row
        return 2*a+b, a+b

    def back(row):
        a, b = row
        return a-b, 2*b-a

    for r in range(33):
        row = (1, 0)
        for _ in range(r):
            row = back(row)
        fixed = moving = fast = row
        for j in range(r+1):
            assert ink(fixed) == ink(fast) == (j == r)
            assert ink(moving) == (r == 0)
            fixed = forward(fixed)
            moving = back(forward(moving))
            fast = back(forward(forward(fast)))

    h = (1, 0)
    for sign in (-1, 1):
        h = tuple(x % 3 for x in forward(forward(h)))
        assert h == (sign % 3, 0)
    print("§8b   Three schedules for r = 0 through 32. Two steps exchange the marks, four restore them.")


if __name__ == "__main__":
    setting()
    corners()
    triples()
    cat()
