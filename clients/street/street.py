"""The Road That Reports. Bits 0 and 1 mean one and two roads.
A tuple is always a finite prefix. Nothing supplies the next road implicitly.
"""

from functools import lru_cache
from itertools import groupby, product
from typing import NamedTuple


def bits(word):
    word = tuple(word)
    if any(b not in (0, 1) for b in word):
        raise ValueError("Only 0 and 1 can be laid")
    return word


def step(state, street):
    """Symmetric adjacency on a street stopped at its last house."""
    result = [0] * (len(street)+1)
    for i, b in enumerate(street):
        result[i] += (1+b)*state[i+1]
        result[i+1] += (1+b)*state[i]
    return result


def returns(street):
    """Each half-walk paired with a reversed half-walk at the same house."""
    street = bits(street)
    state = [1]+[0]*len(street)
    yield 1
    for _ in street:
        state = step(state, street)
        yield sum(v*v for v in state)


def request(street, moves):
    """A finite-depth query. Every outgoing road has its own reply slot."""
    street = bits(street)
    if moves < 0 or moves > 2*len(street):
        raise ValueError("Request outside the supplied prefix")

    @lru_cache(None)
    def visit(house, left):
        if not left:
            return int(house == 0)
        # Beyond the last supplied width a walker cannot return in time.
        slots = []
        for neighbour in (house-1, house+1):
            if 0 <= neighbour <= len(street):
                lanes = street[min(house, neighbour)]+1
                slots.extend([visit(neighbour, left-1)]*lanes)
        return sum(slots)

    return visit(0, moves)


def read(record):
    """Recover the street using only the reports at the office, by (1)."""
    stream = iter(record)
    if next(stream, None) != 1:
        raise ValueError("Missing opening letter")
    result = []
    straight = 1
    for observed in stream:
        state = [1]+[0]*len(result)
        for _ in range(len(result)+1):
            state = step(state, result)
        straight_now = observed - sum(v*v for v in state)
        if straight_now not in (straight, 4*straight):
            raise ValueError("No legal next width")
        result.append(int(straight_now != straight))
        straight = straight_now
    return tuple(result)


def receipt(group):
    """Out and back. Pool the replies at each house, retaining residues only."""
    group = bits(group)
    if not group:
        raise ValueError("An appointment needs at least one supplied width")
    subtotal = 1
    for b in group + group[::-1]:
        subtotal = sum(subtotal for _ in range(1+b)) % 5
    return subtotal


def write(previous, slip):
    if previous not in (0, 1) or slip not in (1, 4):
        raise ValueError("Inadmissible report or receipt")
    return previous ^ int(slip == 4)


def build(groups, reset=False):
    """Keep one preceding road. reset=True deliberately forgets it."""
    street = []
    for group in groups:
        group = bits(group)
        old = 0 if reset or not street else street[-1]
        answer = write(old, receipt(group))
        street.extend(group)
        street.extend((answer, answer))
    return tuple(street)


def run(street):
    return max((sum(s) for b, s in groupby(street) if b), default=0)


class Periodic(NamedTuple):
    opening: tuple
    period: tuple

    def longest(self):
        """None means arbitrarily long double runs, proved by the repeat."""
        return run(self.opening + self.period*2) if 0 in self.period else None


def finish(opening, repeated, reset=False):
    """Supplied groups followed by an exact periodic list of groups."""
    opening, repeated = tuple(opening), tuple(repeated)
    if not repeated:
        raise ValueError("An infinite continuation needs a nonempty period")
    start = build(opening, reset)
    # One period acts on the held bit by either a flip or the identity.
    laid = build(opening+repeated*2, reset)
    return Periodic(start, laid[len(start):])


def check():
    streets = trials = 0
    for size in range(10):
        for street in product((0, 1), repeat=size):
            record = tuple(returns(street))
            assert read(record) == street
            assert all(request(street, 2*n) == count for n, count in enumerate(record))
            assert all(b*b <= a*c for a, b, c in zip(record, record[1:], record[2:]))
            assert all(c-8*b+16*a >= 0 for a, b, c in zip(record, record[1:], record[2:]))
            if street:
                assert receipt(street) == pow(4, sum(street), 5)
            streets += 1

    assert tuple(returns((0, 0, 0, 0))) == (1, 1, 2, 5, 14)
    assert tuple(returns((0, 0, 1, 1))) == (1, 1, 2, 8, 56)

    # Same input, two calendars, two policies. None denotes a solid tail.
    for a, b, from_office, local in ((2, 2, None, 5), (1, 3, 6, None),
                                    (2, 4, None, 7), (3, 3, 8, None),
                                    (4, 2, None, 7), (1, 5, 8, None)):
        opening = [(0,)+(1,)*(a-1), (1,)*b]
        repeat = [(1,)*a, (1,)*b]
        for reset, expected in ((False, from_office), (True, local)):
            road = finish(opening, repeat, reset)
            assert road.longest() == expected, (road, expected)
    assert finish([], [(1, 1)]).longest() == 2
    # The opening joins a repeated block. Starting afresh first produces
    # 01(11) 11(00), with five consecutive doubles across the join.
    assert build([(0, 1), (1, 1)], True) == (0, 1, 1, 1, 1, 1, 0, 0)
    assert receipt((0, 0)) == receipt((1, 1)) == 1
    assert receipt((0, 1)) == 4
    assert finish([(0, 1)], [(0, 0)]).longest() == 3  # the three in 01(11)
    assert finish([(0, 1)], [(1, 1)]).longest() is None

    # At an arbitrary cut in a run, previous answer and current group suffice.
    for k in range(1, 10):
        for group in product((0, 1), repeat=k):
            for old in (0, 1):
                ans = write(old, receipt(group))
                assert ans == (old+sum(group)) % 2
                assert not (k % 2 and all(group) and old == ans == 1)
                trials += 1
    print(f"{streets} streets through nine widths and {trials} group transitions checked.")
    print("Six calendars checked with and without the previous report.")


if __name__ == "__main__":
    check()
