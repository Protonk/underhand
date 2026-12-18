# Using the library

Underhand is a Lake package at the repository root. The package and its [downstream client](clients/lakefile.toml) use Lean 4.33.1 and mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474`. The dependency is pinned in [lakefile.toml](lakefile.toml). Both manifests are checked in. Toromi supplied the library layout and the choice of toolchain. No Toromi import or sibling path is needed.

## Begin with the paper

The [companion](paper/README.md) pairs the paper’s subjects with imports. There are two ways to compile the same sources. The [finite package](finite/lakefile.toml) uses only the Lean toolchain pinned at the root. The root package adds Mathlib. Run these from the root for the small experiments and their [controls](clients/OneBit.lean).

~~~sh
lake -d finite build
lake -d finite env lean forays/Cuts.lean
lake -d finite env lean clients/OneBit.lean
~~~

For a separate project, use the same [toolchain](lean-toolchain). Add this dependency to its `lakefile.toml`, then run `lake update`. Commit the resulting manifest to keep that revision. You can also give a particular commit as `rev`.

~~~toml
[[require]]
name = "underhand_finite"
git = "https://github.com/Protonk/underhand.git"
rev = "main"
subDir = "finite"
~~~

Use `import Underhand.Finite` for all the finite calculations or choose one module. For a local checkout replace the last three lines with `path = "../underhand/finite"`. For the complete library see [Start another client](#start-another-client).

| Subject | Lean names in the Underhand namespace |
| --- | --- |
| [Circuits](Underhand/Finite/Join.lean) | `Circuit.atB` gives the switches. `places` reads across the closing seam. `cut w i` opens before switch i at a vacancy. `join` checks each cut before concatenation. `moves` lists single changes with their indices. |
| [Observations](Underhand/Finite/Observation.lean) | In `Observation.Answers record question answer`, the first two functions see a history. The third sees only a record. `conflict` rules out all answers given one conflicting pair. `compatible` searches a supplied list of hypotheses. |
| [Three lengths](Underhand/Finite/Lengths.lean) | `Lengths.report` takes a circumference, two arcs in cells and an initial phase. `margin` keeps four times the §8 difference. Use a positive even circumference for a literal colouring. [For real lengths](Underhand/Lengths.lean) import `Underhand.Lengths` from the full project. |
| [Whole cells](Underhand/Finite/Grid.lean) | `Lengths.report_fits` supplies (8) on the grid. `Lengths.Grid.least` and `attain` price the closest pair. Add `_matched` to both names for equal first readings. |
| [Shears](Underhand/Finite/Shear.lean) | `Shear.vanishes` compares the two graduations. `terms` takes the signs in (1). `appointment` and `arc` take the signs, a rational starting speed and a bisection count. `none` rejects an empty series or a speed outside (0, 1/32]. |
| [Working precision](Underhand/Finite/LastPlace.lean) | `LastPlace.write` truncates the change. `withBit` uses the sign of the comparison with the old entry. `sweep` lets the second clerk see either the old or new entry. [Word widths](#compute-one-sign) use the full project. |
| [The office](Underhand/Finite/Office.lean) | Give `Office.returns` one bit per width, true for two roads, and the number of even dates after departure. `recover` takes just the counts, starting at 1. |

To work on a copy of a [foray](forays/README.md), use the same command with your file name. To edit a library module, rerun the corresponding build before trying your file again.

## Replay

From the root with Git and Elan available, run

~~~sh
lake build
./scripts/check.sh
~~~

The [Python experiments](scripts/experiments.sh) can run independently of Lean. A fresh clone needs access to the pinned toolchain and dependencies on first use. The client depends on the root by relative path and shares its package cache. To build the example alone, run `lake build` from `clients/`.

The [check](scripts/check.sh) runs the forays and finite controls, verifies the guide digest if present, builds both packages, replays the compiled proof modules with `leanchecker` and runs [the audit](clients/Audit.lean). The audit prints the types of the main results and inspects the transitive axioms of its listed declarations. It rejects anything outside `propext`, `Classical.choice` and `Quot.sound`. Replay uses the Lean kernel. The check makes no claim about the truth of assumptions supplied as theorem arguments. With Python 3.8 or later available it also runs [small exact controls](clients/controls.py) using the standard library, including [the window checks](clients/windows.py) and [cover examples](clients/covers.py).

## Counting changes on a ring

Import `Underhand.Circuit` for [the exchange rule](Underhand/Finite/Circuit.lean) and [clock bounds](Underhand/Circuit.lean). Read the occupations from a chosen switch, keeping its setting separately. `Move.account` prices a crossing there. `Move.short_tick` and `Move.long_tick` give the clocks and `shift` compares adjacent choices of beginning. `short_bound` and `long_bound` apply to any function on the indicated states with the one-tick property. `Walk.more` proves continued motion from a moving row. `quiet_iff` gives the exact number of moves for which a particular switch can be kept still. The [ledger](CLAIMS.md#the-dissenting-clerk-and-the-two-cuts) separates the statements about exchanges from the operator used after the join.

## Choose a test

Underhand is a research project and an importable Lean library. Its aim is to meet the [Clay Mathematics Institute problem description](https://www.claymath.org/millennium/yang-mills-the-maths-gap/) for four-dimensional quantum Yang–Mills theory with a positive mass gap, for every compact simple gauge group.

**Lean checks what the proposed measurements would imply, including across cutoffs. The construction of the theory and the bound for that theory are open here.** The [claim ledger](CLAIMS.md) gives the hypotheses, the proof and the distance to Clay's question.


All of these names are in the `Underhand` namespace. Dates are counts of full steps of one fixed duration. See [the hypotheses and proofs](CLAIMS.md#cutoffs-and-the-cost-of-waiting).

| Available evidence | Declaration |
| --- | --- |
| One exact comparison per member of a dense set on one space | [`delayed_iff`](Underhand/Delay.lean) |
| An absolute error at a later date | [`timed_error`](Underhand/Cutoffs.lean) |
| Two fixed limits per dense label and a comparison with controlled error | [`norm_le_of_cutoffs`](Underhand/Cutoffs.lean) |
| All fixed positive limits on generators and arbitrarily late upper readings | [`lateUpper_iff`](Underhand/Span.lean) |
| Raw drops with contractive cutoff powers | [`bound_of_differences`](Underhand/Differences.lean) |
| Raw second differences with possibly expansive cutoff powers | [`bound_of_second_differences`](Underhand/Differences.lean) |
| Five raw readings on reflected records, with a shared price | [`bound_of_windows`](Underhand/Windows.lean) |
| A separate sequence of windows at each relaxed price | [`bound_of_relaxed_windows`](Underhand/Windows.lean) |

[Deadlines](clients/Deadlines.lean) instantiates the two-date theorem with unrestricted waits, label-specific ceilings and a growing schedule. [Periodic traces](clients/periodic.md) explains the distinction between the two difference tests. The last four rows bound the action on the orthogonal complement of all fixed vectors.

[Periodic.tests_of_periodic](clients/Periodic.lean) turns a sequence of signs on finite sums of reflected powers into `WindowTests`. A majorant for each generator suffices, so a sum can cover both members of an adjoint pair. [Handoff.realized and Handoff.distinct_transcripts](clients/Handoff.lean) check the example where [the resulting bit is expensive to compute](clients/handoff.md).

## Compute one sign

[Word.window](Underhand/WindowWords.lean) accepts three curvature words in common units, the two words for a surcharge, and proofs of log convexity, positive denominator and surcharge at most one half. `Word.window_margin` identifies its reply with the sign of `margin` at the corresponding rate. `Word.curve_of_reading` supplies the log convexity proof from operator data. `Word.excess_reading` identifies the exact word for the squared norm when twice the middle is longest.

[Word.leRatio](Underhand/Arithmetic.lean) compares ratios without storing cross products. [two_lifts and triangle_lift](Underhand/Lift.lean) concern modular storage, a separate restriction from word width. [Sheets](clients/Sheets.lean) includes executable checks with three and five significant bits. The [calculation and controls](clients/precision/README.md) give the width convention, hypotheses and failure cases.

## Start another client

In a separate Lake project using the same `lean-toolchain`, add this to `lakefile.toml`, substituting the path to your checkout.

~~~toml
[[require]]
name = "underhand"
path = "../underhand"
~~~

Run `lake update` there to resolve the path. In a Lean file use

~~~lean
import Underhand

open Underhand

example {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    (A : E →L[ℂ] E) (hA : A.toLinearMap.IsSymmetric)
    {D : Set E} (hD : Dense D) {q : ℝ} (hq : 0 ≤ q)
    (later : ∀ v ∈ D, reading A v 8 ≤ q * reading A v 7) :
    ‖A * A‖ ≤ q := by
  apply (delayed_iff A hA hD hq).mp
  exact fun v hv => ⟨7, by decide, later v hv⟩
~~~

A client with actual data owes the proof of `later`. For bounds on measured readings see [Appointments](clients/Appointments.lean). For an operator, vectors and exact comparisons in $\mathbb C^2$ see [TwoReadings](clients/TwoReadings.lean). The [ledger](CLAIMS.md) supplies their interpretation.

## Other experiments

### What the clock kept

[Open the interactive viewer](https://protonk.github.io/underhand/) · [Read the experiment and proofs](clients/tabanrng/README.md) · [Try three knocks](https://protonk.github.io/underhand/#ear)

A listener arrives late. She hears three consecutive questions and gets none of the answers. If the two waits differ and she can measure their ratio exactly, she can recover every answer through the middle knock up to a single swap of zero and one. Let her miss one knock and she can recover a perfectly consistent history of a different walk.

[![One tape shown by date, a run of 8,228 answers and the same run by waiting time.](clients/tabanrng/dates.png)](https://protonk.github.io/underhand/#grooves)

### Where does the post put its answer?

[The Road That Reports](clients/street/the-road-that-reports.md) · [PDF](clients/street/the-road-that-reports.pdf) · [The two calendars](https://protonk.github.io/underhand/street/) · [Exact replay](clients/street/README.md)

Dido writes two copies of an answer into the road itself. Count from the office or start afresh at each group. On the same supplied street the second convention reverses both gap verdicts.

Run `python3 -m clients.tabanrng` for the summary or `./scripts/experiments.sh` for the complete Python replay, using the standard library. Open [the viewer](docs/index.html) locally. A [longer clock search](visits/03/stamps.md) runs separately. [Source guide](sources/README.md) · [Prepare a visit](visits/README.md)
