# Underhand

Underhand is a local research project and an importable Lean library. Its aim is to meet the [Clay Mathematics Institute problem description](https://www.claymath.org/millennium/yang-mills-the-maths-gap/) for four-dimensional quantum Yang–Mills theory with a positive mass gap, for every compact simple gauge group.

**Lean checks what the proposed measurements would imply, including across cutoffs. The construction of the theory and the bound for that theory are open here.** The [claim ledger](CLAIMS.md) gives the hypotheses, the proof and the distance to Clay's question.

## When can you make it?

Suppose we can prepare a disturbance, wait, and compare it with a copy of itself. We have agreed on the length of one more step and the fraction of the reading that may remain. Must we also agree on when to start looking?

For a symmetric bounded half-step on a complex inner product space, the answer is **no**. Each preparation may have its own appointment, arbitrarily late. A single successful comparison of two consecutive readings per preparation suffices if the tested preparations are dense and the fraction is common to all of them. If the proposed fraction is too small, one preparation will fail at every positive appointment.

The distinction between a dense set and a set whose *span* is dense already matters in two dimensions. Two readers can each pass. Subtract their preparations and the same appointment exposes a failure. [Checked example](clients/TwoReadings.lean)

## What if the date moves with the cutoff?

If a comparison may miss by a vanishing absolute error, waiting can hide every slow mode. [The deadline calculation](CLAIMS.md#cutoffs-and-the-cost-of-waiting) gives the sharp error rate. With sufficient precision, late readings have an advantage. One can test a family that spans densely without testing its linear combinations.

On a periodic clock the two readings at the middle can even agree exactly. [A third reading](clients/periodic.md) detects what they concealed.

[Five readings](CLAIMS.md#five-readings-in-either-order) let us reverse a window and keep one comparison bit. What had to reach the comparison before we could do that? [Two readers share the middle three numbers.](clients/handoff.md)

In [When may we subtract?](clients/precision/README.md), both bills round to 42. One calculation owes a yes and the other a no. The geometry of the same comparison allows an exact decision at the original width.

## Use it

~~~sh
lake build
./scripts/check.sh
~~~

[Import the library](LIBRARY.md) · [Check the source edition](sources/README.md) · [Prepare a reading or visit](visits/README.md)

The library import is `Underhand`. The [client](clients/Appointments.lean) is a separate Lake package. It accepts certified one-sided enclosures. It also shows what must fail when a proposed bound is too strong. The visitor material is optional.
