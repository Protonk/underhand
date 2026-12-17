"""Exact examples for the ruler argument. Run with python3 rulers.py."""
from fractions import Fraction as F


def passes(levels, a):
    """Compare the two dyadic cells reached by digit a at every fitting stop."""
    stride = 2**(a+1)
    for row in levels[a+1:]:
        for j in range(stride//2, len(row), stride):
            if row[j-1] != row[j]:
                return False
    return True


def ledger(depth):
    """Keep an unequal first block, choosing a legal refinement each time."""
    levels = [[F(1)], [F(1, 2)] * 2, [F(k, 8) for k in (3, 1, 1, 3)]]
    for _ in range(2, depth):
        row = []
        for i in range(0, len(levels[-1]), 4):
            x, y, other, z = levels[-1][i:i+4]
            assert other == y
            t = min(x, y, z) / 2
            row.extend((x-t, t, t, y-t, y-t, t, t, z-t))
        assert [a+b for a, b in zip(row[::2], row[1::2])] == levels[-1]
        levels.append(row)
    return levels


def examples(depth):
    biased = [[F(1)]]
    for _ in range(depth):
        biased.append([x*p for x in biased[-1] for p in (F(1, 3), F(2, 3))])
    assert passes(biased, 1)
    assert not passes(biased, 2)

    def bent(t):
        return F(3, 4) * (t + max(0, t - F(2, 3)))

    kink = []
    for n in range(depth + 1):
        marks = [bent(F(j, 2**n)) for j in range(2**n + 1)]
        kink.append([right-left for left, right in zip(marks, marks[1:])])
    assert kink[0] == [1] and not passes(kink, 1)
    for a in range(2, depth):
        assert passes(kink, a)
    rows = ledger(depth)
    assert passes(rows, 1) and passes(rows, 2)
    assert rows[2][0] != rows[2][1]
    # With this choice of t the first cell retains over a quarter forever.
    assert rows[-1][0] == F(1, 4) + F(1, 2**(depth+1))


if __name__ == "__main__":
    examples(12)
    print("Checked the unequal shares, single bend, and unequal ledger through depth 12.")
