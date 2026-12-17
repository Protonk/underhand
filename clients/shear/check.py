"""Exact finite checks for One Bit Is All You Need, And You Ain't Got It.

Run with Python 3.8 or later. The Fourier calculations bound the true arcs.
The separate integer circle tests exercise the comparison on literal colourings.
"""

from fractions import Fraction as Q
from itertools import combinations, product
from math import isqrt


def terms(signs):
    """The first entry is sigma_1. Subsequent frequencies double."""
    for i, sign in enumerate(signs):
        yield 2**i, (-1)**i * signs[0] * sign


def root(signs, speed, bits):
    """Bracket F(q) = speed on [0,1/4] by integer bisection, using (3)."""
    # For q = j / 2^b the common denominator of F/c is 2^(b*N^2+N).
    last = 2**(len(signs)-1)
    lo = 0
    for b in range(3, bits+3):
        j = 2*lo + 1
        shift = b*last**2 + last
        numerator = sum(eps * j**(n*n) << (shift - b*n*n - n)
                        for n, eps in terms(signs))
        assert numerator > 0
        # c = sqrt(3)/2. Both sides are positive before squaring.
        if 3*(speed.denominator*numerator)**2 < (speed.numerator << (shift+1))**2:
            lo = j
        else:
            lo = j-1
    scale = 1 << (bits+2)
    return Q(lo, scale), Q(lo+1, scale)


def coefficient(bits):
    c = isqrt(3 << (2*bits-2))
    return Q(c, 2**bits), Q(c+1, 2**bits)


def arc(signs, start, stop, c):
    """Enclose the integral in §3, reversing the bounds for negative terms."""
    low = high = Q(0)
    for n, eps in terms(signs):
        p = n*n
        a = eps*(start[0]**p - stop[1]**p)/(p*2**n)
        b = eps*(start[1]**p - stop[0]**p)/(p*2**n)
        low += min(a, b)
        high += max(a, b)
    assert low > 0
    return c[0]*low, c[1]*high


def subtract(x, y):
    return x[0]-y[1], x[1]-y[0]


def figures():
    signs = (1, 1, -1, 1)
    a = Q(1, 32)
    c = coefficient(320)
    distances = []
    for i in range(1, 5):
        t = signs[:i]
        distances.append(arc(t, root(t, a, 320), root(t, a/2, 320), c))
    low, high = distances[-1]
    assert int(low*10**18) == int(high*10**18) == 15629132819847416
    for approx, mantissa, exponent in zip(distances, [4132820, 2757616, 2899266], [6, 20, 76]):
        low, high = subtract(distances[-1], approx)
        unit = Q(1, 10**(exponent+6))
        assert (mantissa-Q(1, 2))*unit < low <= high < (mantissa+Q(1, 2))*unit
    print("§4   All printed figures enclosed after 320 bisections.")


def order():
    """All distinct normalized series through frequency 8, including stops."""
    bits = 384
    c = coefficient(bits)
    a = Q(1, 32)
    arcs = {}
    roots = {}
    for length in range(4):
        for tail in product((-1, 1), repeat=length):
            t = (1,) + tail
            q = [root(t, a/2**i, bits) for i in range(3)]
            roots[t] = q
            arcs[t] = [arc(t, x, y, c) for x, y in zip(q, q[1:])]
            for j in range(1, len(t)):
                prefix = t[:j]
                n = 2**j
                eps = (-1)**j * t[j]
                for i in (0, 1):
                    s = roots[prefix][i]
                    low, high = subtract(arcs[prefix][i], arcs[t][i])
                    if eps < 0:
                        low, high = -high, -low
                    assert c[1]*s[1]**(n*n)/2**(n+2) < low <= high
                    assert high < 2*c[0]*s[0]**(n*n)/2**n
    pairs = 0
    for first, second in combinations(arcs.values(), 2):
        if first[0][0] < second[0][0]:
            first, second = second, first
        h, k = (subtract(x, y) for x, y in zip(first, second))
        assert 0 < k[0] <= k[1] < h[0]
        pairs += 1
    print(f"§§3–8   {len(arcs)} series through 8, {pairs} pairs with 0 < k < h.")


def colour_check():
    """Test the geometry separately, measuring arcs in cells, not radians."""
    size = 64

    def black(origin):
        return {(origin+j) % size for j in range(size//2)}

    def report(theta, d, e):
        return tuple(len(black(theta+x) ^ black(-x)) for x in (0, d, d+e))

    def compare(record, d, e):
        x, y, z = record
        return max(abs(y-x)-4*d, abs(z-y)-4*e)

    long, short = (8, 4), (4, 2)
    d, e = long
    f, g = short
    h, k = d-f, e-g
    left = [report(t, *long) for t in range(size)]
    right = [report(t, *short) for t in range(size)]
    for x, y in zip(left, right):
        assert compare(x, *long) == compare(y, *short) == 0
        assert compare(x, *short) > 0 > compare(y, *long)
    # Two readings agree even at the same starting phase.
    t = -(d+f)
    assert left[t][:2] == right[t][:2] and left[t][2] != right[t][2]
    best = min(max(abs(i-j) for i, j in zip(x, y)) for x in left for y in right)
    v = h + k//2
    assert tuple(i-j for i, j in zip(left[-v], right[v])) == (0, -2*k, 2*k)
    assert best == 2*k
    print(f"§§7–8   {size**2} phase pairs. Two readings can agree. Least maximum discrepancy {best} cells.")

    # §8a. Periods 3*size in x and y, b=size, cell centres at 3*y.
    # A direct road costs size. At the three heights below no further
    # x translate or second half-turn can tie it. Minimize over y lifts.
    def nearest(y, height):
        trials = []
        for shift, turn, other in product((-1, 0, 1), (-1, 0, 1), range(size)):
            sense = -1 if turn else 1
            dx = (3*shift - sense - 1)*size
            offset = (sense*other - y) % size
            dy = 3*min(offset, size-offset)
            trials.append((dx*dx + dy*dy + (turn*height)**2, other))
        least = min(trials)[0]
        # Keep one entry per road, even when all lead to the same centre.
        return sorted(other for length, other in trials if length == least)

    roads = []
    for y in range(size):
        low, tie, high = (nearest(y, height) for height in (size-1, size, size+1))
        assert low == [(-y) % size]*2 and high == [y]
        assert tie == sorted(low + high)
        roads.extend((y, other) for other in tie)
    for i, j in product(range(size), repeat=2):
        totals = []
        for s in (0, d, d+e):
            first, second = black(i+s), black(j-s)
            totals.append(sum((y in first) != (other in second) for y, other in roads))
        constant = len(black(i) ^ {(-y) % size for y in black(j)})
        assert totals == [reading + 2*constant for reading in report(i-j, d, e)]
        assert compare(totals, d, e) == 0
    print(f"§8a   Three heights, {size} centres. All {size**2} pairs retain both differences at the tie.")

    # §10. A cell labelled y is matched to b + slope*y on the second circle.
    def paired(u, v, b, slope=-1):
        readings = []
        for x in (0, d, d+e):
            first = black(u*x)
            second = black(v*x)
            readings.append(sum((y in first) != ((b+slope*y) % size in second)
                                for y in range(size)))
        return tuple(readings)

    trials = 0
    # Use the first motion's positive circle as the positive abscissa.
    # In the second copy sign = -1 reverses the motion at each abscissa.
    for sign, match, u, slope in product((-1, 1), repeat=4):
        v = sign * match * u  # match = 1 keeps abscissae together
        for b in range(size):
            record = paired(u, v, b, slope)
            assert (len(set(record)) == 1) == (u == slope*v)
            if slope == -1 and sign == -1:
                assert (len(set(record)) == 1) == (match == 1)
            trials += 1

    # Fix the dates before choosing the relative origin. With no cancellation,
    # equal readings must come from opposite sides of a corner of B.
    travelled = (0, d, d+e)
    for i, j in combinations(range(3), 2):
        f = travelled[j] - travelled[i]
        for u in (1, -1):
            records = [paired(u, u, b) for b in range(size)]
            equal = {row[i] for row in records if row[i] == row[j]}
            assert equal == {2*f, size-2*f}
            assert size//2 not in equal
            assert paired(u, -u, size//4-1) == (size//2,)*3

    # Reflecting the black cells 0,...,31 gives the run starting at b-31.
    # Two advancing circles can agree at the first two or the outer two dates.
    for shift, expected in [(d, (16, 16, 32)), (d+e, (24, 8, 24))]:
        b = size//2 - 1 + shift
        assert paired(1, 1, b) == expected
        assert paired(1, -1, b) == (expected[0],)*3
    print(f"§10   {trials} pair comparisons. All three pairs of dates checked.")


def reports():
    """§11. A sign written into the series participates in the product."""
    from math import prod

    cases = 0
    for length in range(1, 10):
        for prior in product((-1, 1), repeat=length):
            for copies in range(1, 5):
                valid = []
                for b in (-1, 1):
                    signs = prior + (b,)*copies
                    other = tuple(-s for s in signs)
                    assert list(terms(signs)) == list(terms(other))
                    right = b == prod(signs)
                    reflected = -b == prod(other)
                    assert (right == reflected) == (len(signs) % 2 == 1)
                    if right:
                        valid.append(b)
                    cases += 1
                if copies % 2:
                    assert valid == ([-1, 1] if prod(prior) == 1 else [])
                else:
                    assert valid == [prod(prior)]
    print(f"§11   {cases} writings, 1–9 old signs and 1–4 copies.")


if __name__ == "__main__":
    figures()
    order()
    colour_check()
    reports()
