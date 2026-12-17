"""Exact small controls for CLAIMS.md. Run with Python 3, no third-party imports."""

from fractions import Fraction as Q
from math import comb


def moment(spectrum, n):
    # A unit Fourier vector has equal squared amplitude in each coordinate.
    return sum(weight * t**n for weight, t in spectrum) / sum(w for w, _ in spectrum)


def matching_prefix(k):
    low, high = [], []
    for i in range(k + 2):
        side = high if (k + 1 - i) % 2 == 0 else low
        side.append((comb(k + 1, i), Q(i + 1, 2 * (k + 1))))
    assert sum(w for w, _ in low) == sum(w for w, _ in high) == 2**k
    assert low[-1][1] == Q(1, 2) < high[-1][1] < 1
    for n in range(k + 1):
        assert moment(low, n) == moment(high, n)
    assert moment(low, k + 1) < moment(high, k + 1)
    if k == 2:
        assert [moment(low, n) for n in (1, 2)] == [Q(5, 12), Q(7, 36)]
        print("K=2 identical readings 5/12, 7/36. Norms", low[-1][1], high[-1][1])


def alternating():
    # Unit versions of the two spanning vectors in TwoReadings.lean.
    spectrum = [(1, Q(1, 4)), (1, Q(9, 16))]
    q = Q(1, 2)
    assert moment(spectrum, 1) <= q
    assert moment(spectrum, 2) < q * moment(spectrum, 1)
    # A rate strictly between the target and the slow eigenvalue.
    r = Q(17, 32)
    for j in range(1, 201):
        n = 1 if j % 2 == 0 else j
        upper = q if n == 1 else Q(9, 16)**j
        assert moment(spectrum, n) <= upper
        if j >= 13 and j % 2:
            assert moment(spectrum, n) > r**n


def periodic():
    # The swap has just two nonzero entries. Include the singular endpoint.
    for t in (Q(0), Q(1, 3), Q(3, 4)):
        for j in range(2, 21):
            length = 2*j + 1
            z = 1 + t**length
            def raw(n):
                return (t**n + t**(length-n)) / z

            def drop(n):
                return raw(n) - raw(n+1)

            assert drop(j) == 0
            if t > 0:
                assert drop(j+1) < 0
            for n in range(length-1):
                second = drop(n)-drop(n+1)
                assert second == (1-t)**2*(t**n+t**(length-n-2)) / z
                # Omit zero denominators in the ratio representation.
                represented = ((1-t)**2 * t**n +
                               (t**length * (1-1/t)**2 * (1/t)**n if t else 0)) / z
                assert second - represented == int(t == 0 and n == length-2)


def commutator():
    # An asymmetric insertion tests the placement of both powers of T.
    eigenvalues = [Q(0), Q(1, 3), Q(1, 3), Q(1)]
    entries = [[1, 0, 2, -3], [4, 1, -1, 0], [0, 2, 3, 1], [1, -2, 1, 1]]
    bracket = [[(b-a)*entries[i][j] for j, a in enumerate(eigenvalues)]
               for i, b in enumerate(eigenvalues)]

    def numerator(matrix, left, right):
        return sum(a**left * b**right * matrix[i][j]**2
                   for j, a in enumerate(eigenvalues)
                   for i, b in enumerate(eigenvalues))

    for length in range(2, 25):
        values = [numerator(entries, length-n, n) for n in range(length+1)]
        for n in range(length-1):
            square = numerator(bracket, length-n-2, n)
            assert values[n] - 2*values[n+1] + values[n+2] == square >= 0


def fixed_states():
    # Unit vectors with one stationary coordinate, then two. The same
    # total stationary weight suffices for identical raw readings.
    one = [(2, Q(1)), (1, Q(3, 4))]
    two = [(1, Q(1)), (1, Q(1)), (1, Q(3, 4))]
    for n in range(33):
        assert moment(one, n) == moment(two, n)
        drop = moment(one, n) - moment(one, n+1)
        assert drop == Q(1, 12)*Q(3, 4)**n
        assert drop - (moment(one, n+1) - moment(one, n+2)) == Q(1, 48)*Q(3, 4)**n


if __name__ == "__main__":
    for k in range(1, 25):
        matching_prefix(k)
    alternating()
    fixed_states()
    periodic()
    commutator()
    print("Checked prefixes 1–24, alternating stages 1–200, fixed-space drops 0–32,")
    print("all swap triples on odd periods 5–41 and commutator squares on periods 2–24.")
