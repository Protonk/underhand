# Experiments for One Bit Is All You Need, And You Ain't Got It

[Paper (PDF)](../../paper/one-bit-is-all-you-need-and-you-aint-got-it.pdf) · [Markdown](../../paper/one-bit-is-all-you-need-and-you-aint-got-it.md) · [Print](../../paper/README.md#print) · [Claim ledger](../../CLAIMS.md#adding-zero-before-taking-a-square-root)

Run the commands below at the root of Underhand.

## Add zero

The [C example](zero.c) uses signed zeros, C Annex G complex arithmetic, a rounding mode the program can change and the principal complex square root. With Clang on macOS try

```sh
cc -std=c17 -O2 -fno-builtin clients/shear/zero.c -lm -o /tmp/underhand-zero
/tmp/underhand-zero
```

Start on each bank. Choose the imaginary zero under one rounding mode and add under either mode. In the rows labelled `chosen zero`, both banks survive when the modes agree. When they differ, both square roots have the same sign. Exit status 1 marks an unexpected result and 2 an unavailable rounding mode.

## Follow the motion

The finite checks use Python 3.8 or later and the standard library.

```sh
python3 clients/shear/check.py
python3 -m clients.shear.thirds
python3 -m clients.shear.circuit
```

[The first](check.py) brackets arcs and checks colour comparisons and the writings of §11. [The third sign](thirds.md) gives the two settings, the fourth reading and the other checks for §8b. [The circuit](circuit.py) follows the switches, cuts and roads of §§12–17. Each prints the ranges it checks. For the clock proofs see [Circuit.lean](../../Underhand/Circuit.lean) and the [library guide](../../LIBRARY.md#replay).

## The last place

```sh
python3 clients/precision/last_place.py
```

[The calculation for §12a](../precision/last-place.md) follows the clerks through both orders of business, varies the number of decimal places and counts the ways in which their figures can come to rest or keep changing places.
