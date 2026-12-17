"""Exact replay of §12a. One unit is the last decimal place kept."""
from fractions import Fraction as F
from itertools import product
from math import ceil, floor


def proposal(other, centre):
    # At scale 10**p, the solution is centre = 10**p / 4.
    # Set centre to zero to work in displacements from the solution.
    return centre + F(24, 25) * (other - centre)


def exact(old, target):
    return target


def nearest(old, target):
    return round(target)


def kahan(old, target):
    return old + int(target - old)  # truncate the change towards zero


def sweep(pair, write, *, together, centre=0):
    x, y = pair
    u = write(x, proposal(y, centre))
    v = write(y, proposal(x if together else u, centre))
    return u, v


def two_accounts():
    c = 2500
    first = proposal(2490, c)
    assert first == 10000 * F(".24904000")
    for x, stored, dy in [(2510, 2491, ".00013600"), (2490, 2490, ".00004000")]:
        start = (x, 2490)
        result = sweep(start, exact, together=False, centre=c)
        assert result == (first, 10000 * F(".24907840"))
        assert proposal(stored, c) - 2490 == 10000 * F(dy)
        fixed = sweep(start, kahan, together=False, centre=c)
        assert fixed == (stored, stored)
        assert sweep(fixed, kahan, together=False, centre=c) == fixed
        assert proposal(stored, c) - stored == F(2500 - stored, 25)
        print(f"x = .{x}, proposed .24904000, stored pair (.{stored}, .{stored})")

    # Kahan's Jacobi exchange. Both clerks read before either writes.
    start = (2510, 2490)
    assert sweep(start, exact, together=True, centre=c) == (first, 10000 * F(".25096000"))
    for pair in (start, start[::-1]):
        assert sweep(pair, nearest, together=True, centre=c) == pair[::-1]
    pair = start
    for i in range(1, 11):
        pair = sweep(pair, kahan, together=True, centre=c)
        k = (-1)**i * (10 - i)
        assert pair == (c + k, c - k)
    assert sweep(pair, kahan, together=True, centre=c) == pair


def orbit(start, write, together):
    """First repeated state, number of sweeps before the cycle, period."""
    seen = {}
    pair = start
    while pair not in seen:
        seen[pair] = len(seen)
        pair = sweep(pair, write, together=together)
    return pair, seen[pair], len(seen) - seen[pair]


def widths():
    printed = {4: (0, 10), 5: (48, 51), 6: (105, 105), 8: (218, 218), 13: (500, 500)}
    print("places | nearest Jacobi: radius, entry | Kahan Jacobi: sweeps to solution")
    for p in range(4, 14):
        # Preserve the original decimals as the grid changes.
        k = 10**(p - 3)
        pair = (k, -k)
        alt, entry, period = orbit(pair, nearest, True)
        radius = 10 if p == 4 else 12
        assert period == 2 and alt[0] == -alt[1] and abs(alt[0]) == radius
        final, stop, period = orbit(pair, kahan, True)
        assert final == (0, 0) and period == 1
        if p in printed:
            assert (entry, stop) == printed[p]
        print(f"{p:6} | {radius:2}, {entry:3} | {stop:3}")

        # The two original histories, then the same test ten units out.
        first = {sweep((sign*k, -k), kahan, together=False) for sign in (1, -1)}
        assert (len(first) == 1) == (p >= 5)
        for sign, stored in [(1, -9), (-1, -10)]:
            fixed = stored if p == 4 else -24
            end, _, period = orbit((sign*k, -k), kahan, False)
            assert end == (fixed, fixed) and period == 1
            centre = 10**p // 4
            close = sweep((centre + sign*10, centre - 10), kahan,
                          together=False, centre=centre)
            assert close == (centre + stored, centre + stored)
            assert sweep(close, kahan, together=False, centre=centre) == close


def energy(a, b):
    """The quadratic in the note, multiplied by 25."""
    return 25*(a*a + b*b) - 48*a*b


def square(bound):
    """Check the side test and every eventual cycle in an invariant square."""
    points = set(product(range(-bound, bound + 1), repeat=2))
    for old, other in points:
        target = proposal(other, 0)
        assert kahan(old, target) == (ceil(target) if old > target else floor(target))

    for write, together in product((nearest, kahan), (False, True)):
        step = {p: sweep(p, write, together=together) for p in points}
        assert set(step.values()) <= points
        if write is kahan:
            for (a, b), (u, v) in step.items():
                assert energy(a, b) - energy(u, v) >= (u-a)**2 + (v-b)**2
        # Repeated images of a finite set stabilize on its periodic states.
        live = points
        while True:
            after = {step[p] for p in live}
            if after == live:
                break
            live = after
        radius = 12 if write is nearest else 24
        fixed = {p for p in live if step[p] == p}
        assert fixed == {(k, k) for k in range(-radius, radius + 1)}
        if write is nearest and together:
            assert live == set(product(range(-12, 13), repeat=2))
            assert all(step[p] == p[::-1] for p in live)
        else:
            assert live == fixed
        print("Jacobi" if together else "Gauss-Seidel", write.__name__,
              len(points), "starts,", len(fixed), "fixed points,",
              (len(live) - len(fixed)) // 2, "two-cycles")


if __name__ == "__main__":
    two_accounts()
    widths()
    square(50)
