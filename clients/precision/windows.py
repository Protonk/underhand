"""Independent finite controls for the binary window. Exact integer and rational arithmetic."""
from fractions import Fraction as F
from itertools import product


def nearest(x, p):
    """Round a positive integer to p significant bits, ties to even."""
    step = 1 << max(x.bit_length() - p, 0)
    return step * round(F(x, step))


def counts(p):
    r = 1 << (p-1)
    # Doubled bills allow integer arithmetic at both precisions.
    x, y, z = 4*r, 2*r+2, r+3
    assert all(nearest(a, p) == a for a in (8*r, x, y, z, 2*y))
    assert 2*(8*r+y) - 5*x == 4
    assert 2*(x+z) - 5*y == -4
    assert z-(2*y-x) == r-1
    assert nearest(x+z, p) != x+z
    for width in (p, p+1):
        left, right = x+z, 5*y//2
        assert (left, right) == (5*r+3, 5*r+5)
        assert nearest(left, width) == nearest(right, width) == 5*r+4
        assert left < nearest(right, width) and nearest(left, width) < right
    if p >= 5:
        for d in (0, 1):
            t = F(1, 4), F(1, 2), F(3, 4)
            weights = 4+16*d, 4*r-16-32*d, 12+16*d
            assert min(weights) > 0
            raw = [sum(w * a**(i-3) / (1-a)**2 for w, a in zip(weights, t))
                   for i in range(3, 8)]
            assert [a-2*b+c for a, b, c in zip(raw, raw[1:], raw[2:])] == [x, y, z+2*d]
            assert nearest(z+2*d, p) == z+2*d


def code(m, coefficient, residue):
    """Cut ranks from distinct nonempty row supports, checked identical or disjoint."""
    words = [(x, y, (residue+coefficient*y-x) % m)
             for x, y in product(range(m), repeat=2)]
    ranks = []
    for i in range(3):
        rows = [set() for _ in range(m)]
        for w in words:
            rows[w[i]].add(w[:i]+w[i+1:])
        supports = {frozenset(row) for row in rows}
        assert all(supports)
        assert sum(map(len, supports)) == len(set.union(*rows))
        ranks.append(len(supports))
    return ranks


def triangle(p):
    words = [n for n in range(128) if n == nearest(n, p)]
    seen = 0
    for x, y, z in product(words, repeat=3):
        if y*y > x*z:
            continue
        seen += 1
        w = x+z-2*y
        if max(x, z) >= 2*y:
            assert 2*w >= y
        else:
            gap = 2*y-max(x, z)
            assert nearest(gap, p) == gap
            assert nearest(w, p) == w == min(x, z)-gap
    return seen


if __name__ == "__main__":
    for p in range(3, 257):
        counts(p)
    for m in range(2, 33):
        for residue in range(m):
            assert code(m, 1, residue) == [m, m, m]
            assert code(m, 2, residue) == [m, m if m % 2 else m//2, m]
    assert [(y, 2*(12-2*y) >= y) for y in range(8)
            if y*y <= 36 and (12-2*y) % 8 == 2] == [(1, True), (5, False)]
    print("Rounded bills for 3–256 bits. All residues and both codes, moduli 2–32.")
    print("Log-convex triples below 128 by width", {p: triangle(p) for p in range(1, 6)})
