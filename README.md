# One Bit Is All You Need, And You Ain't Got It

**[Read the paper (PDF)](paper/one-bit-is-all-you-need-and-you-aint-got-it.pdf)** · [Markdown](paper/one-bit-is-all-you-need-and-you-aint-got-it.md) · [Print](paper/README.md#print) · [Replay the experiments](clients/shear/README.md)

The physicists have emptied the ring. Why are they still watching it?

At Darmstadt, six seconds at the end of one record helped establish what zero would mean on the next.

[Apologia](paper/one-bit-is-all-you-need-and-you-aint-got-it.md#apologia) · [Just The Way It Is](paper/one-bit-is-all-you-need-and-you-aint-got-it.md#just-the-way-it-is) · [Now for something completely different](paper/one-bit-is-all-you-need-and-you-aint-got-it.md#now-for-something-completely-different)

## Will there be another move?

Colour half of each of two circles black. The circles turn in opposite directions. Three measurements of the length over which the colours disagree recover the relative signs of a Fourier series, even if we have no idea where either black semicircle began. One sign remains.

Use the signs to set two rings of switches. Watch their occupied and vacant places for as long as you please. Join the two rings at a pair of vacancies. Will the joined ring move?

[The age of a motion](paper/one-bit-is-all-you-need-and-you-aint-got-it.md#1-the-age-of-a-motion) · [The two cuts](paper/one-bit-is-all-you-need-and-you-aint-got-it.md#15-the-two-cuts) · [Clock proofs](Underhand/Circuit.lean) · [Exact replay](clients/shear/circuit.py)

## Underhand

Underhand is a research project and an importable Lean library. Its aim is to meet the [Clay Mathematics Institute problem description](https://www.claymath.org/millennium/yang-mills-the-maths-gap/) for four-dimensional quantum Yang–Mills theory with a positive mass gap, for every compact simple gauge group.

**Lean checks what the proposed measurements would imply, including across cutoffs. The construction of the theory and the bound for that theory are open here.** The [claim ledger](CLAIMS.md) gives the hypotheses, the proof and the distance to Clay's question.

### When can you make it?

Suppose we can prepare a disturbance, wait, and compare it with a copy of itself. We have agreed on the length of one more step and the fraction of the reading that may remain. Must we also agree on when to start looking?

For a symmetric bounded half-step on a complex inner product space, the answer is **no**. Each preparation may have its own appointment, arbitrarily late. A single successful comparison of two consecutive readings per preparation suffices if the tested preparations are dense and the fraction is common to all of them. If the proposed fraction is too small, one preparation will fail at every positive appointment.

The distinction between a dense set and a set whose *span* is dense already matters in two dimensions. Two readers can each pass. Subtract their preparations and the same appointment exposes a failure. [Checked example](clients/TwoReadings.lean)

### What if the date moves with the cutoff?

If a comparison may miss by a vanishing absolute error, waiting can hide every slow mode. [The deadline calculation](CLAIMS.md#cutoffs-and-the-cost-of-waiting) gives the sharp error rate. With sufficient precision, late readings have an advantage. One can test a family that spans densely without testing its linear combinations.

On a periodic clock the two readings at the middle can even agree exactly. [A third reading](clients/periodic.md) detects what they concealed.

[Five readings](CLAIMS.md#five-readings-in-either-order) let us reverse a window and keep one comparison bit. What had to reach the comparison before we could do that? [Two readers share the middle three numbers.](clients/handoff.md)

In [When may we subtract?](clients/precision/README.md), both bills round to 42. One calculation owes a yes and the other a no. The geometry of the same comparison allows an exact decision at the original width.

### What the clock kept

[Open the interactive viewer](https://protonk.github.io/underhand/) · [Read the experiment and proofs](clients/tabanrng/README.md) · [Try three knocks](https://protonk.github.io/underhand/#ear)

A listener arrives late. She hears three consecutive questions and gets none of the answers. If the two waits differ and she can measure their ratio exactly, she can recover every answer through the middle knock up to a single swap of zero and one. Let her miss one knock and she can recover a perfectly consistent history of a different walk.

[![One tape shown by date, a run of 8,228 answers and the same run by waiting time.](clients/tabanrng/dates.png)](https://protonk.github.io/underhand/#grooves)

### Where does the post put its answer?

[The Road That Reports](clients/street/the-road-that-reports.md) · [PDF](clients/street/the-road-that-reports.pdf) · [The two calendars](https://protonk.github.io/underhand/street/) · [Exact replay](clients/street/README.md)

Dido writes two copies of an answer into the road itself. Count from the office or start afresh at each group. On the same supplied street the second convention reverses both gap verdicts.

## Reproduce the experiments

~~~sh
git clone https://github.com/Protonk/underhand.git
cd underhand
python3 -m clients.tabanrng
./scripts/experiments.sh
~~~

The summary and the experiments use Python 3.8 or later and its standard library. Open `docs/index.html` directly for the offline viewer. No sibling repository is required. The replay checks the data behind the plots and runs the numerical controls. A longer [clock menu search](visits/03/stamps.md) runs separately.

For the Lean library and its downstream proofs, install Elan and run `./scripts/check.sh`. On first use Lake needs network access to the pinned dependencies. See the [library guide](LIBRARY.md#replay).

[Import the library](LIBRARY.md) · [Check the source edition](sources/README.md) · [Prepare a reading or visit](visits/README.md)

The library import is `Underhand`. The [client](clients/Appointments.lean) is a separate Lake package. It accepts certified one-sided enclosures. It also shows what must fail when a proposed bound is too strong. The visitor material is optional.
