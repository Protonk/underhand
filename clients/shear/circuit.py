"""Finite checks for §§12–17 of One Bit. Run python3 -m clients.shear.circuit.

A setting is a tuple of switches. Place i lies after switch i. We alter
one switch at a time, including the switch at which the row is opened.
"""
from functools import lru_cache
from itertools import product
from math import prod

from clients.shear.check import terms
from clients.street import street


def digits(s):
    return tuple(map(int, s))


def rotate(w, i):
    return w[i:] + w[:i]


def complement(w):
    return tuple(1 - b for b in w)


def places(s):
    return tuple(a ^ b for a, b in zip(s, rotate(s, 1)))


def try_switch(s, i, direction=1):
    predecessor, successor = s[(i-direction) % len(s)], s[(i+direction) % len(s)]
    if predecessor == successor:
        return s
    return s[:i] + (predecessor,) + s[i+1:]


def moves(s, direction=1):
    for i in range(len(s)):
        t = try_switch(s, i, direction)
        if t != s:
            yield i, t


def readings(s):
    row = places(s)
    inversions = []
    for i in range(len(s)):
        opened = rotate(row, i)
        inversions.append(sum(opened[j+1:].count(0)
                              for j, b in enumerate(opened) if b))
    hands = [v + len(s)*b for v, b in zip(inversions, s)]
    return inversions, [v % (2*len(s)) for v in hands]


def one_turn(s):
    """Take the first still unused switch that can change."""
    unused = set(range(len(s)))
    while unused:
        i, s = next((i, t) for i, t in moves(s) if i in unused)
        unused.remove(i)
    return s


@lru_cache(None)
def longest_quiet(s):
    """Try all ways of postponing a change at the first switch."""
    return max((1 + longest_quiet(t) for i, t in moves(s) if i), default=0)


def check_clocks(limit=11):
    settings = steps = cuts = 0
    for n in range(3, limit+1):
        seen = {}
        for s in product((0, 1), repeat=n):
            settings += 1
            row = places(s)
            k = sum(row)
            assert k % 2 == 0
            seen.setdefault(row, set()).add(s)
            options = list(moves(s))
            assert bool(options) == (0 < k < n)
            if options:
                assert one_turn(s) == complement(s)
            before, hand = readings(s)
            assert before == [longest_quiet(rotate(s, j)) for j in range(n)]
            assert rotate(hand, 1) == [(v+k) % (2*n) for v in hand]
            assert list(moves(complement(s))) == [(i, complement(t)) for i, t in options]
            for i, t in options:
                steps += 1
                assert (row[i-1], row[i]) == (1, 0)
                swapped = list(row)
                swapped[i-1], swapped[i] = 0, 1
                assert places(t) == tuple(swapped)
                after, next_hand = readings(t)
                for j in range(n):
                    cuts += 1
                    assert after[j] == before[j] - 1 + n*(i == j)
                    assert next_hand[j] == (hand[j]-1) % (2*n)
        assert len(seen) == 2**(n-1)
        for pair in seen.values():
            a, b = pair
            assert a == complement(b)
    print(f"3–{limit} switches: {settings} settings, {steps} moves, {cuts} cut readings.")


def check_door():
    # The right place is inside in both installations. Reflect the wiring
    # and the digits while keeping the clerk and his right hand fixed.
    s = digits("100")
    t = digits("001")
    passages = 0
    for _ in range(6):
        (i, u), = moves(s)
        (j, v), = moves(t, -1)
        assert t == s[::-1] and u[1] == v[1] and j == 2-i
        if i == 1:
            passages += 1
            assert (places(s)[1], places(u)[1]) == (0, 1)
            assert (places(t)[1], places(v)[1]) == (1, 0)
        s, t = u, v
    assert passages == 2 and (s, t) == (digits("100"), digits("001"))


def check_film():
    settings = list(map(digits, "0100 0110 0010 0011 0001 1001".split()))
    rows = list(map(places, settings))
    assert rows == list(map(digits, "1100 1010 0110 0101 0011 1010".split()))
    assert rows[:5] == [w[::-1] for w in reversed(rows[:5])]
    assert [sum(a != b for a, b in zip(w, w[1:])) for w in rows[:5]] == [1, 3, 2, 3, 1]
    for s, t in zip(settings, settings[1:]):
        assert t in dict(moves(s)).values()
    counts, hands = zip(*map(readings, settings))
    assert counts == ([4,2,0,2], [3,1,3,1], [2,4,2,0], [1,3,1,3], [0,2,4,2], [3,1,3,1])
    assert hands == ([4,6,0,2], [3,5,7,1], [2,4,6,0], [1,3,5,7], [0,2,4,6], [7,1,3,5])
    assert settings[-1] == complement(settings[1])


def check_eigenvector(bits):
    """Check Bv = L v around the six houses in exact arithmetic.
    In the mixed case scale v by L. Use a pair for a+bL, L²=L+8.
    """
    mixed = 0 in bits
    v = [(4, 0), (0, 1), (0, 1)]*2 if mixed else [(1, 0)]*6
    for i, (a, b) in enumerate(v):
        left, right = v[i-1], v[(i+1) % len(v)]
        actual = tuple((1+bits[i-1])*x + (1+bits[i])*y for x, y in zip(left, right))
        expected = (8*b, a+b) if mixed else (4*a, 4*b)
        assert actual == expected


def check_post(row):
    bits = rotate(row, 1)  # Office one place before the first new join.
    check_eigenvector(bits)
    prefix = bits*5
    first, later = prefix[:5], prefix[7:11]
    assert (street.receipt(first), street.receipt(later)) == (4, 1)
    road = street.finish([first], [later])
    assert road.opening == prefix[:7] and road.period == prefix[7:19]
    assert road.opening[-2:] == road.period[4:6] == road.period[-2:] == (1, 1)
    assert road.longest() == (2 if 0 in bits else None)
    home = tuple(street.returns(bits[:2]))
    assert home == (1, 4, 20 if 0 in bits else 32)
    assert street.request(bits[:2], 4) == home[2]


def check_join():
    signs = [(1, -1, 1, -1, -1), (-1, 1, -1, 1, 1)]
    assert list(terms(signs[0])) == list(terms(signs[1]))
    assert all(w[-2:] == (prod(w),)*2 for w in signs)
    initial = [tuple(int(b > 0) for b in w[:3]) for w in signs]
    cycle = list(map(digits, "101 100 110 010 011 001 101".split()))
    assert initial == [cycle[0], cycle[3]]
    for s, t, guests in zip(cycle, cycle[1:], "CA BA BC AC AB CB".split()):
        (_, target), = moves(s)
        assert target == t
        pairs = list(zip(s, rotate(s, 1)))
        assert "ACB"[pairs.index((0, 1))] + "ACB"[pairs.index((1, 0))] == guests
    assert [places(s) for s in cycle[:3]] == [places(s) for s in cycle[3:6]]
    for i, s in enumerate(initial):
        forced = (s[0], 1, s[2])
        flipped = (s[0], 1-s[1], s[2])
        assert bool(list(moves(forced))) == bool(i)
        assert not list(moves(flipped))
    for s, t in product(initial, repeat=2):
        row = places(s+t)
        assert row == digits("110110" if s == t else "111111")
        assert bool(list(moves(s+t))) == (s == t)
        if s == t:
            assert longest_quiet(s+t) == 6
        assert places(one_turn(s)+t) != row
        check_post(row)
    print("Reflected door, film, four joins, eigenvectors, receipts and return counts checked.")


if __name__ == "__main__":
    check_clocks()
    check_door()
    check_film()
    check_join()
