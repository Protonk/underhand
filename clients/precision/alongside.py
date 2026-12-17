"""A proposed steering rule. Distances here are in sixteenths of a cell."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import prod

pace = F(32, 13)
still = (2, 2)
close = (4, 3)   # A behind B, gap shrinks
open_up = (2, 3)
law = {still: F(7, 13), close: F(3, 13), open_up: F(3, 13)}


def fresh(i):
    # The same mark rounds a shared target on all three grids.
    whole = 16 if i < 2 else 0
    return (whole, 4 if i < 3 else 2, 3 if i < 6 else 2)


def command(active, bit):
    if not active:
        return still, bit
    return (close if bit else open_up), 1-bit


def actuator(b, unpaid):
    # B's actuator knows only B's order and its own carry.
    return (b+unpaid) // 2 * 2, (b+unpaid) % 2


def ledger(d, length):
    # Start with d independent fair bits. Enumerate all branch words exactly.
    out = Counter()
    for initial in product(range(2), repeat=d):
        for hits in product(range(2), repeat=length):
            bits = list(initial)
            weight = F(1, 2**d)
            tape = []
            distance = 0
            for t, hit in enumerate(hits):
                order, bits[t%d] = command(hit, bits[t%d])
                weight *= F(6 if hit else 7, 13)
                distance += order[1]-order[0]
                assert distance == sum(bits)-sum(initial)
                assert abs(distance) <= d
                tape.append(order)
            out[tuple(tape)] += weight
    return out


def independent(length):
    return {tape: prod(law[o] for o in tape)
            for tape in product(law, repeat=length)}


if __name__ == '__main__':
    turns = [fresh(i) for i in range(13)]
    assert all(abs(v-pace) < abs(old-pace)
               for old, a, b in turns for v in (a,b))
    assert Counter((a,b) for _, a,b in turns) == {t: p*13 for t,p in law.items()}
    assert [F(sum(row), 13) for row in zip(*turns)] == [pace]*3
    assert sum(p*(a-b) for (a,b),p in law.items()) == 0
    assert sum(p*(a-b)**2 for (a,b),p in law.items())/256 == F(3,1664)
    for d in range(1,7):
        assert ledger(d,d) == independent(d)
        assert ledger(d,d+1) != independent(d+1)

    # All states of the alternating rule, including both kinds of hold.
    for bit, hit in product(range(2), repeat=2):
        (a,b), after = command(hit,bit)
        assert b-a == after-bit
        assert actuator(b,bit) == (a,after)

    # B starts at 12 cells plus one unit ahead. Its first 3 triggers
    # capture. While alongside, it always applies the carry rule.
    for hits in product(range(2),repeat=12):
        bit, gap = 1, 12*16+1
        joined, unpaid = False, 0
        issued, paid = 0, 0
        for hit in hits:
            (a,b),bit = command(hit,bit)
            if joined:
                paid_b, unpaid = actuator(b,unpaid)
            else:
                paid_b = b
                joined = bool(hit)
            gap += paid_b-a
            issued += b
            paid += paid_b
            assert gap == (12*16 if joined else 12*16+1)
            assert issued - paid == unpaid
            if joined:
                assert unpaid == bit
    print("13 common marks, exact rounding table, ordered laws for 1–6 bits,")
    print("all controller transitions and 4,096 approaches through 12 knocks passed.")

    # The complete public motion since joining agrees. B now gets 3 again.
    cases = []
    for hits in ((0,0,1),(1,0,1)):
        bit, unpaid = 0, 0
        trace = []
        for event in hits:
            (a,b),bit = command(event,bit)
            payment,unpaid = actuator(b,unpaid)
            trace.append((a, payment, b))
        cases.append(trace)
    assert cases == [[(2,2,2),(2,2,2),(2,2,3)],[(2,2,3),(2,2,2),(4,4,3)]]
    print("Same two moves by each ship and same next private order for B. B owes 2 or 4.")
