"""Exact controls for 'When did the digit end?'. Run with python3 clock.py."""
from fractions import Fraction as F
from itertools import combinations
from math import factorial, gcd


def digits(x):
    while x:
        z = 1 / x
        a = int(z)
        yield a
        x = z - a


def fraction(head, tail=0):
    for a in reversed(head):
        tail = F(1, a + tail)
    return tail


def turns(x, last):
    """Read only the day and the new carry. Start with the implicit zero."""
    left, right = F(0), F(1)
    side, total = 0, 0
    for n in range(1, last + 1):
        new = n * x.numerator // x.denominator
        carry, total = new - total, new
        if n != left.denominator + right.denominator:
            continue
        if side != carry:
            yield n, (right if carry else left), carry
        side = carry
        mid = F(left.numerator + right.numerator, n)
        if carry:
            left = mid
        else:
            right = mid


def heads():
    for q in range(2, 41):
        for p in range(1, q):
            if gcd(p, q) != 1:
                continue
            v = F(p, q)
            h = tuple(digits(v))
            dates = set()
            for head in (h, h[:-1] + (h[-1] - 1, 1)):
                prev = fraction(head[:-1])
                r, s = prev.numerator, prev.denominator
                t = q + s
                dates.add(t)
                for k in (1, 2, 5):
                    nxt = F(k*p+r, k*q+s)
                    assert fraction(head + (k,)) == nxt
                    # A rational interior sample. Stop before its terminal tie.
                    x = fraction(head + (k,), F(2, 5))
                    events = list(turns(x, t+k*q))
                    assert len(events) == len(head) + 1
                    assert events[-2] == (t, v, int(x < v))
                    assert events[-1][:2] == (t+k*q, nxt)
                    assert p*s - q*r == 2*events[-2][2]-1
                    for offset in (0, 1):
                        assert (t + offset) - (q + offset) == s
            assert len(dates) == (1 if q == 2 else 2)
            assert sum(dates) == (3 if q == 2 else 3*q)
    for m in range(1, 33):
        q = 2*m+1
        assert [2*s-q for s in (m, m+1)] == [-1, 1]
        reports = set()
        for head, offset in (((m, 2), 1), ((m, 1, 1), 0)):
            x = fraction(head, F(2, 5))
            t, v, bit = list(turns(x, 3*m+2))[-1]
            assert t+offset == 3*m+2 and v == F(2, q)
            reports.add((q, t+offset, bit))
        assert reports == {(q, 3*m+2, 0), (q, 3*m+2, 1)}


def examples():
    v = F(3, 10)
    for x, t, nxt in [(F(615, 2048), 13, F(100, 333)),
                      (F(3069, 10240), 17, F(101, 337))]:
        assert abs(x-v) == F(3, 10240)
        h = tuple(digits(x))
        i = h.index(33)
        assert fraction(h[:i]) == v and fraction(h[:i+1]) == nxt
        assert list(turns(x, t))[-1][:2] == (t, v)
    for m in range(8, 16):
        x = F(4, 4*m+3)
        ones = [n for n in range(1, 2*m+3) if int(n*x) > int((n-1)*x)]
        assert ones == [m+1, 2*m+2]
        assert list(turns(x, 2*m+1))[-1][0] == 2*m+1


def delayed():
    # Exact interior samples of the family in Marker.lean, with s = 2.
    for delay in range(13):
        p = delay // 2 + 1
        b = 2*p+1
        u = F(3*b+delay, 4*b)
        assert b+delay < 2*b*u < 2*b
        for size in (1, 2, 5, 11):
            cut = 2*size*b+2
            for m in range(size, 2*size):
                x = fraction((2, p, m), u)
                q = b*m+2
                due = 2*q+b
                assert F(1, 3) < x < F(1, 2)
                assert x == F(p, b) + 1 / (b * (b*(m+u)+2))
                assert q+b <= cut < cut+delay+1 <= due
                events = list(turns(x, due+delay))
                assert [t for t, _, _ in events[2:]] == [q+b, due]
                for n in range(cut, due+delay+1):
                    assert int(n*x) == (p*n+1)//b


def edge(a, b):
    """Produce one fraction whose two certification dates are a and b."""
    assert a < b and (a+b) % 3 == 0
    q = (a+b)//3
    s = a-q
    assert 0 < 2*s < q and gcd(q, s) == 1
    p = pow(s, -1, q)
    assert p*(b-q) % q == q-1
    return q


def stamps():
    assert {edge(a, b) for a, b in combinations([21, 27, 30], 2)} == {16, 17, 19}
    for k in range(2, 16):
        step = 3*factorial(k)*7
        dates = [3*(1+i*step) for i in range(k+1, 2*k+1)]
        for a, b in combinations(dates, 2):
            assert edge(a, b) % 7 == 2


if __name__ == "__main__":
    heads()
    examples()
    delayed()
    stamps()
    print("Clock controls passed. Heads through q=40, delays 0–12, dates in cliques of size 2–15.")
