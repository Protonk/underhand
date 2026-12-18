# Underhand

Underhand is a paper and a Lean library about what a measurement entitles us to do next. The paper asks whether we can follow two machines indefinitely, know every move they will make and still be unable to say whether they will move when we join them. The library lets another project change the machines, the measurement or the join.

[Read the paper (PDF)](paper/one-bit-is-all-you-need-and-you-aint-got-it.pdf) · [Use the library](LIBRARY.md) · [Forays](forays/README.md)

## The paper

*One Bit Is All You Need, And You Ain’t Got It* begins at Darmstadt. The physicists have emptied the ring. Why are they still watching it?

Colour half of each of two circles black. Start where you please on either. In a certain motion three measurements of the length over which the colours disagree recover the signs of a Fourier series up to one common reversal. Use the signs to set a ring of switches. The reversal makes no difference to the movements of the vacancy. Cut two such rings at their vacant places and join them. The vacancy may have disappeared.

[Paper](paper/one-bit-is-all-you-need-and-you-aint-got-it.pdf) · [Editable manuscript](paper/one-bit-is-all-you-need-and-you-aint-got-it.md) · [TeX source](https://raw.githubusercontent.com/Protonk/underhand/main/paper/one-bit-is-all-you-need-and-you-aint-got-it.tex) · [Source ZIP](https://raw.githubusercontent.com/Protonk/underhand/main/paper/one-bit-is-all-you-need-and-you-aint-got-it.zip) · [Lean companion](paper/README.md) · [Claims and hypotheses](CLAIMS.md)

## The library

The Lean package exports the switches, cuts, clocks and comparisons, rational bounds for the finite shears, and tools for working with measurements of operators at different dates and cutoffs. A client can supply its own histories and ask which questions a reader can answer from the record alone.

With Git and Elan installed, run `lake -d finite build` here for the finite calculations. They use Lean 4.33.1 and its standard library. Run `lake build` for the full library, including the real inequalities for the three lengths and the operator results. [Library guide](LIBRARY.md) · [Start another client](LIBRARY.md#start-another-client) · [Spectral measurements](LIBRARY.md#choose-a-test) · [The question from Clay](CLAIMS.md#connection-to-the-prize--conditional)

## Forays

[Cut two rings](forays/Cuts.lean) and give them a third piece. [Change two distances](forays/Lengths.lean) and let each journey choose its own starting place. [Keep the appointments](forays/Appointments.lean) and change the motion. [Send one letter](forays/Office.lean) and see how much of the street you can recover from home.

```sh
lake -d finite build
lake -d finite env lean forays/Cuts.lean
```

[Try the others](forays/README.md) · [Replay the paper’s tables](clients/shear/README.md) · [What the clock kept](https://protonk.github.io/underhand/) · [The Road That Reports](clients/street/README.md)
