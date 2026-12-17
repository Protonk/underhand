"""Two checks on van Wijngaarden. Standard-library Python, no floating point."""

from fractions import Fraction as F
from math import isqrt


def atan_bounds(q):
    """Alternating series for atan(1/q), an even number of terms."""
    n = 16
    lo = sum(F((-1)**j, (2*j+1)*q**(2*j+1)) for j in range(n))
    return lo, lo + F(1, (2*n+1)*q**(2*n+1))


def pi_over_two():
    # Machin's identity
    a, b = atan_bounds(5)
    c, d = atan_bounds(239)
    return 8*a-2*d, 8*b-2*c


M, S = 10**8, 10**6
LO, HI = pi_over_two()
P = int(LO*M*S)
assert int(HI*M*S) == P == 157079632679489


def rounded_angle(t, extra):
    """t <= S*M*displacement <= t+extra. Return integer output units."""
    low = F(P-t-extra, S)
    high = F(P+1-t, S)
    assert round(low) == round(high)
    return round(low)


def acos_test():
    # For 0<=z<=1/10000, 0<=asin(z)-z<=z^3 since
    # (1+z^2)^2(1-z^2)>=1. Error allowances below use this bound.
    result = {}
    for w in range(8, 17):
        states, wrong = set(), []
        for k in range(1, 5000):
            true = rounded_angle(S*k, 13)  # S*M*(1/20000)^3 = 12.5
            assert true == 157079633-k
            q = round(F(2*k*k*10**w, M*M))
            states.add(('+', q))
            # b=-1+q/10^w. Half acos(b) = pi/2 - asin(z).
            assert 0 <= q*20000**2 <= 2*10**w
            t = isqrt((S*M)**2*q//(2*10**w))
            answer = rounded_angle(t, 14)  # include square-root flooring
            if answer != true:
                wrong.append((k, q, answer-true))
        result[w] = (len(states), 4999-len(wrong))
        print("cos", w, *result[w])
        if w == 15:
            print("misses (k, offset, error)", wrong)
            assert wrong == [(1, 0, 1), (2, 1, -1)]
    for w, pair in {8:(1,0), 9:(6,4), 10:(51,49), 12:(3750,3064),
                    14:(4987,4979), 15:(4999,4997), 16:(4999,4999)}.items():
        assert result[w] == pair

    states = set()
    for k in range(1, 5000):
        # New first write y = 2a sqrt(1-a^2), to eight decimal places.
        # Prove nearest rounding directly by squaring both cell boundaries.
        j = 2*k
        square = 4*k*k*(M*M-k*k)  # (M^2 y)^2
        assert (2*j-1)**2*M*M < 4*square < (2*j+1)**2*M*M
        states.add(('+', j))
        # Public band ensures cos(2x)<0. Continue from the word alone.
        # x_hat = pi/2 - asin(j/M)/2. Cubic bound costs at most 50.
        assert 0 < j*10000 <= M
        answer = rounded_angle(S*j//2, 50)
        assert answer == 157079633-k
    print("sin 8", len(states), 4999)
    assert len(states) == 4999


def step(pair):
    y, z = pair
    return (17*y+15*z)/8, (15*y+17*z)/8


def write(x, unit):
    return round(x/unit)*unit


def trace(w, L):
    def energy(x):
        return x[0]**2+x[1]**2
    for _ in range(L+2):
        yield w, energy(w)
        w = step(w)


def circle_test(L, unit):
    # Choose the preparation first. Apply the step and independently round.
    sign = (-1)**L
    u = (4**L+sign)*unit/5
    old = step((4*u, -4*u))
    assert old == (u, -u)
    left = write(old[0], unit/10), write(old[1], unit)
    right = write(old[0], unit), write(old[1], unit/10)
    v = (4**L-sign)*unit/5
    assert left == (u, -v) and right == (v, -u)
    avg = tuple((x+y)/2 for x, y in zip(left, right))
    t = F(1, 16)
    for state in [left, right, avg]:
        values = list(trace(state, L))
        for n, (pair, c) in enumerate(values[:L+1]):
            assert all(write(x, unit/10) == x for x in pair)
            ratio = c/values[0][1]
            if state == avg:
                assert ratio == t**n
            else:
                # Normalized periodic trace of diag(1,t) with the swap.
                assert ratio == (t**n+t**(L-n))/(1+t**L)
            if L == 5 and state == left:
                print("n =", n, "registers in units of 0.0001",
                      tuple(int(x*10000) for x in pair), "reading", ratio)
        if state != avg:
            assert values[-1][1] > values[0][1]
            assert sum(x != y for x, y in zip(values[L][0], state)) == 1
            assert tuple(map(abs, values[L][0])) == tuple(map(abs, state))


if __name__ == "__main__":
    acos_test()
    for length in range(1, 101):
        circle_test(length, F(1, 1000))
    print("Both write orders and the combined preparation checked for L = 1 through 100.")
