# Underhand

Underhand is a local research project and an importable Lean library. Its aim is to meet the [Clay Mathematics Institute problem description](https://www.claymath.org/millennium/yang-mills-the-maths-gap/) for four-dimensional quantum Yang–Mills theory with a positive mass gap, for every compact simple gauge group.

**We have a theorem about how to test a proposed bound. The construction of the theory and the bound for that theory are open here.** The [claim ledger](CLAIMS.md) gives the hypotheses, the proof and the distance to Clay's question.

## When can you make it?

Suppose we can prepare a disturbance, wait, and compare it with a copy of itself. We have agreed on the length of one more step and the fraction of the reading that may remain. Must we also agree on when to start looking?

For a symmetric bounded half-step on a complex inner product space, the answer is **no**. Each preparation may have its own appointment, arbitrarily late. A single successful comparison of two consecutive readings per preparation suffices if the tested preparations are dense and the fraction is common to all of them. If the proposed fraction is too small, one preparation will fail at every positive appointment.

The distinction between a dense set and a set whose *span* is dense already matters in two dimensions. Two readers can each pass. Subtract their preparations and the same appointment exposes a failure. [Checked example](clients/TwoReadings.lean)

## Use it

~~~sh
lake build
./scripts/check.sh
~~~

[Import the library](LIBRARY.md) · [Check the source edition](sources/README.md) · [Prepare a reading or visit](visits/README.md)

The library import is `Underhand`. The [client](clients/Appointments.lean) is a separate Lake package. It accepts certified one-sided enclosures. It also shows what must fail when a proposed bound is too strong. The visitor material is optional.
