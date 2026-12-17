"""What an observer can recover from the timing of knocks alone."""

from fractions import Fraction


def hear_answers(knock, first):
    """Yield (answer date, answer, date learned) from one yes/no listen per answer.

    The first bit is supplied. Knock(t) tells whether an informative question
    comes at t, or returns None when the recording has ended. The shared clock
    starts at the root and no knock is lost.
    """
    if first not in (0, 1):
        raise ValueError("give the answer at tick two")
    yield 2, first, 2
    now, gap, answer = 3, 1, first
    while True:
        early = now + gap
        heard = knock(early)
        if heard is None:
            return
        if heard not in (False, True):
            raise ValueError("a listen returns a knock, a silence or end of tape")
        if not heard:
            answer ^= 1
            gap = now - gap
        yield now, answer, early
        now += gap


def history_from_waits(earlier, later):
    """Three consecutive knocks, in exact common units, with no date of origin.

    Return answers from launch through the middle knock, labelled relative
    to the first answer. Equal waits identify a repeat but give no length.
    """
    if not 0 < earlier <= later:
        raise ValueError("expected two positive, nondecreasing waits")
    if earlier == later:
        return None
    ratio = Fraction(earlier, later)
    p, q = ratio.numerator, ratio.denominator
    changes = bytearray([1])  # the longer wait proves a change at the middle knock
    while 2*p != q:
        changes.append(int(2*p > q))
        p, q = min(p, q-p), max(p, q-p)
    answers = bytearray([0])
    for changed in reversed(changes):
        answers.append(answers[-1] ^ changed)
    return bytes(answers)
