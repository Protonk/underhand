"""Exact controls for covers.md on a disjoint three-square subfamily."""

from fractions import Fraction as Q
from itertools import product
from math import prod


def distance(x, y, blocks):
    # In units of exp(-1/2). Each square touches just one paying block.
    return sum(max(abs(x[i]-y[i]) for i in group) for group in blocks)


def observation(profile, site):
    # Enumerate compatible families. For each of 16 local link assignments
    # compute the numerator for its indicator and normalize by the free gas.
    activity = Q(-1, 40000)
    z = activity/2
    family = list(product((0, 1), repeat=3))
    weights = [prod(profile[i] for i, on in enumerate(row) if on) for row in family]
    gas = sum(w*z**sum(row) for row, w in zip(family, weights))
    assert gas > 0
    answers = []
    mean = Q(0)
    for links in product((-1, 1), repeat=4):
        h = prod(links)
        v = activity if h == -1 else Q(0)
        marked = sum(w * v**row[site] * z**(sum(row)-row[site])
                     for row, w in zip(family, weights))
        answer = marked / (16*gas)
        answers.append(answer)
        mean += h*answer
    assert sum(answers) == 1
    p = Q(profile[site])
    assert mean == p/(80000-p)
    return answers


if __name__ == "__main__":
    zero, x, y = (0, 0, 0), (1, 1, 0), (0, 1, 1)
    for groups, prices in [(((0, 1), (2,)), (1, 2)), (((0,), (1, 2)), (2, 1))]:
        assert tuple(distance(zero, a, groups) for a in (x, y)) == prices
        assert distance(x, y, groups) == 2
        for i in range(3):
            assert distance(zero, tuple(int(i == j) for j in range(3)), groups) == 1
    p, r = (1, 0), (Q(3, 4), Q(3, 4))
    for groups, prices in [(((0,), (1,)), (1, Q(3, 2))), (((0, 1),), (1, Q(3, 4)))]:
        assert tuple(distance((0, 0), a, groups) for a in (p, r)) == prices
    for i in range(3):
        assert (observation(x, i) == observation(y, i)) == (i == 1)
        for profile in product((0, Q(3, 4), 1), repeat=3):
            observation(profile, i)
    print("Checked cover rankings and 16 indicator readings at three sites on 27 profiles.")
