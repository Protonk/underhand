# One Bit Is All You Need, And You Ain't Got It

[Read the paper](one-bit-is-all-you-need-and-you-aint-got-it.pdf) · [Edit the manuscript](one-bit-is-all-you-need-and-you-aint-got-it.md) · [Claim ledger](../../CLAIMS.md#adding-zero-before-taking-a-square-root)

This directory holds the working manuscript and the published PDF. Run the commands below at the root of Underhand.

## Print

With Python 3, Pandoc, XeLaTeX and the four DejaVu Sans Mono faces installed, run

```sh
python3 scripts/reading_copy.py
```

The PDF is written beside the Markdown. The [renderer](../../scripts/reading_copy.py) uses the [Landfall settings from Swirl](https://github.com/Protonk/swirl/blob/a5cc061bc49aebe942b2e85aeb806a79004d7ddf/papers/reading_copy.py). Put `xelatex` on the path. If TeX cannot find the font files, set `OSFONTDIR` to their directory.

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
python3 -m clients.shear.circuit
```

[The first](check.py) brackets arcs and checks colour comparisons and the writings of §11. [The second](circuit.py) follows the switches, cuts and roads of §§12–17. Each prints the ranges it checks. For the clock proofs see [Circuit.lean](../../Underhand/Circuit.lean) and the [library guide](../../LIBRARY.md#replay).
