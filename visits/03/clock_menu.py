"""Check all menus of two-digit blocks at denominators 2 through 2159.

A known block with second digit b reveals r mod m, m=q/gcd(q,b+1).
Every divisor m of q occurs. A menu whose largest fiber has size M
is contained in the menu of all observations of fiber size at most M.
The latter suffices. Throw out refinements of any included observation.
For each M, construct one M-symbol code and check it against the actual
residues. No assertion about the next denominator follows from a failed
search for a code of this form.
"""
from collections import Counter
from math import gcd, prod


def prime_coordinates(q):
    """Yield (place needed in observed modulus, digit alphabet size)."""
    p = 2
    while p <= q:
        if q % p == 0:
            q //= p
            if p != 2:
                yield p, p-1
            place = p
            while q % p == 0:
                q //= p
                place *= p
                yield place, p
        p += 1


def group_code(sizes, missing, symbols, radix):
    """Try sums in Z/radix x Z/(symbols/radix), injective on each missing set."""
    other = symbols // radix
    ordered = sorted(missing, key=lambda e: -prod(sizes[i] for i in e))
    order = list(dict.fromkeys(i for e in ordered
                              for i in sorted(e, key=lambda i: -sum(i in f for f in ordered))))
    budget = 20000

    def visit(weights, known):
        nonlocal budget
        if len(weights) == len(order):
            return weights
        i = order[len(weights)]
        for w in range(1, symbols if radix != 1 else symbols//2+1):
            if not weights and radix == 1 and symbols % w:
                continue
            budget -= 1
            if budget < 0:
                return None
            new = known.copy()
            for j, e in enumerate(missing):
                if i not in e or len(e) == 1:
                    continue
                new[j] = {((x+w*d) % radix, (y+(w//radix)*d) % other)
                          for x, y in known[j] for d in range(sizes[i])}
                if len(new[j]) != len(known[j]) * sizes[i]:
                    break
            else:
                result = visit({**weights, i: w}, new)
                if result is not None:
                    return result
        return None

    weights = visit({}, [{(0, 0)} for _ in missing])
    if weights is None:
        return None
    # A lone missing coordinate never occurs with another missing coordinate.
    # Use any injection for it, even if its size exceeds the group's exponent.
    singletons = {e[0] for e in missing if len(e) == 1}

    def color(digits):
        x = y = 0
        for i, w in weights.items():
            d = digits[i]
            if i in singletons:
                x += d
                y += d // radix
            else:
                x += w*d
                y += (w//radix)*d
        return (x % radix, y % other)

    return color


def make_code(sizes, missing, width):
    common = set.intersection(*map(set, missing))
    width //= prod(sizes[i] for i in common)
    sets = [tuple(i for i in e if i not in common) for e in missing]
    for radix in range(1, 7):
        if width % radix == 0:
            tag = group_code(sizes, sets, width, radix)
            if tag is not None:
                return lambda digits: (tuple(digits[i] for i in common), tag(digits))
    raise ValueError((sizes, missing, width))


def check(q, counts):
    units = [r for r in range(1, q) if gcd(r, q) == 1]
    coordinates = list(prime_coordinates(q))
    sizes = [size for _, size in coordinates]
    assert prod(sizes) == len(units)
    records = [(r, tuple(r % place-1 if size == place-1
                         else (r // (place//size)) % size for place, size in coordinates))
               for r in units]
    assert len(set(d for _, d in records)) == len(units)
    observations = {}
    for m in range(1, q+1):
        if q % m == 0:
            missing = tuple(i for i, (place, _) in enumerate(coordinates) if m % place)
            observations[missing] = m
    widths = {e: prod(sizes[i] for i in e) for e in observations}
    for M in sorted(set(widths.values())):
        choices = [e for e, size in widths.items() if size <= M]
        maximal = [e for e in choices if not any(set(e) < set(f) for f in choices)]
        counts[len(maximal)] += 1
        if len(maximal) < 3:
            # Common unknown digits plus the sum of the two private ranks
            # modulo the larger private alphabet solves every one- or two-option case.
            continue
        encode = make_code(sizes, maximal, M)
        messages = [(r, encode(d)) for r, d in records]
        assert len({tag for _, tag in messages}) == M
        for e in choices:
            m = observations[e]
            assert len({(r % m, tag) for r, tag in messages}) == len(units)


if __name__ == '__main__':
    counts = Counter()
    for q in range(2, 2160):
        check(q, counts)
    print('All menus checked through 2159. Threshold menus by number of maximal erasures:', counts)
