"""Finite controls for the five-reading comparison. Exact rational arithmetic."""

from fractions import Fraction as Q


def drops(c):
    return [x-y for x, y in zip(c, c[1:])]


def margin(q, c):
    x, y, z = drops(drops(c))
    return q*(x+z) - (1+q*q)*y


def readings(background, *modes):
    return [background + sum(a*t**k + b*t**(-k) for a, b, t in modes)
            for k in range(-2, 3)]


def turn():
    t, u = Q(1, 2), Q(1, 3)
    a = readings(0, (Q(4, 3), Q(2, 3), t))
    b = readings(Q(5, 4), (Q(9, 16), Q(3, 16), u))
    assert a[1:] == b[1:] == [3, 2, 2, 3]
    assert (a[0], b[0]) == (Q(11, 2), Q(19, 3))
    for c, r in [(a, t), (b, u)]:
        d = drops(c)
        assert d[2] == d[1] + d[3] == 0
        x, y, z = drops(d)
        assert y > 0 and (x+z)/y == r+1/r
        assert margin(r, c) == margin(r, c[::-1]) == 0
    c = readings(0, (6, 1, t), (1, 3, Q(1, 4)))
    l, x, y, r = drops(c)
    assert x == -y == Q(25, 4)
    assert (l+y)/x == Q(271, 100) and (x+r)/y == Q(481, 100)
    left, center, right = drops(drops(c))
    assert (left+right)/center == Q(94, 25)


def rounded(x, p):
    """Nearest p significant bits, ties to even, unbounded exponent."""
    if not x:
        return Q(0)
    e = x.numerator.bit_length() - x.denominator.bit_length()
    e -= abs(x) < Q(2)**e
    step = Q(2)**(e+1-p)
    return round(x/step) * step


def regroup(p):
    # A different input for each precision, all five numbers exactly representable.
    h = Q(2)**(4-p)
    a, b, c, d, e = [5+h/2, 4+h, 4+2*h, 5+4*h, Q(15, 2)+8*h]
    def rn(x):
        return rounded(x, p)
    assert all(rn(x) == x for x in (a, b, c, d, e))
    assert rn(c-b) == h
    assert rn(rn(rn(b+d)-rn(c+a))/h) == 3
    assert rn(rn(rn(b-a)+rn(d-c))/h) == Q(5, 2)
    assert rn(rn(rn(c-b)+rn(e-d))/rn(d-c)) == Q(5, 2)


def same_appointment(k):
    q, t, u = Q(1, 2), Q(2, 3), Q(1, 3)
    length = 4*k+4
    z = 1+t**length+u**length

    def test(n):
        return margin(q, [(t**i+u**(length-i))/z for i in range(n, n+5)])

    # H for the adjoint at n equals H for the original at L-4-n.
    near, far = test(k), test(3*k)
    assert 81*z*far == 5*u**k-t**(3*k) > 0
    assert 81*z*near == 5*u**(3*k)-t**k
    assert (near+far < 0) == (k >= 3)
    assert 2**k*far + near > 0  # Allow separate gains before adding.


def endpoints():
    # The centred columns are exact even though the multipliers can be irrational.
    cols = [[s**4-4*s*s+2, s**3-3*s, s*s-2, s, 2] for s in range(2, 7)]
    base = (10, 4, 3, 4, 2)
    left = (1, -4, 6, -4, 1)
    right = (151, -454, 552, -310, 67)
    grid = [Q(i, 128) for i in range(-8, 9)]
    for a in grid:
        for b in grid:
            w = [v + a*x/24 + b*y/12 for v, x, y in zip(base, left, right)]
            assert min(w) >= Q(7, 64)
            c = [sum(z*u for z, u in zip(w, col)) for col in zip(*cols)]
            assert c == [5206+a, 1084, 250, 76, 46+b]
            assert margin(Q(1, 5), c) == (a+b)/5


def trace(length):
    # Compare F and its transpose at the same date. Work before division by Z.
    t = (Q(0), Q(1, 3), Q(1, 3), Q(1))
    f = ((1, 0, 2, -3), (4, 1, -1, 0), (0, 2, 3, 1), (1, -2, 1, 1))
    pairs = [(a, b, f[i][j]**2+f[j][i]**2)
             for i, b in enumerate(t) for j, a in enumerate(t)]
    raw = [sum(w*a**(length-n)*b**n for a, b, w in pairs) for n in range(length+1)]
    forward = [sum(w*(a-b)**2*a**(length-2)*(b/a)**n for a, b, w in pairs if a > b)
               for n in range(length-1)]
    s = drops(drops(raw))
    assert s == [x+y for x, y in zip(forward, reversed(forward))]
    for q in (Q(1, 4), Q(1, 3), Q(2, 3)):
        for n in range((length-4)//2+1):
            h = margin(q, raw[n:n+5])
            assert h == margin(q, raw[n:n+5][::-1])
            err = max(0, -h/q**n)
            for k in range(n+1):
                for d in range(n-k+1):
                    assert (1-q)*s[k+d] <= 2*(q**d*s[k] + d*err)


if __name__ == "__main__":
    turn()
    endpoints()
    for precision in range(8, 114):
        regroup(precision)
    for stage in range(1, 65):
        same_appointment(stage)
    for period in range(4, 25):
        trace(period)
    print("Checked both turns, regrouping at 8–113 bits, 17 × 17 endpoints,")
    print("adjoint appointments 1–64 and all earlier bounds on periods 4–24.")
