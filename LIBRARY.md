# Using the library

Underhand is a Lake package at the repository root. The package and its [downstream client](clients/lakefile.toml) use Lean 4.33.1 and mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474`. The dependency is pinned in [lakefile.toml](lakefile.toml). Both manifests are checked in. Toromi supplied the library layout and the choice of toolchain. No Toromi import or sibling path is needed.

## Replay

From the root with Git and Elan available, run

~~~sh
lake build
./scripts/check.sh
~~~

The [Python experiments](scripts/experiments.sh) can run independently of Lean. A fresh clone needs access to the pinned toolchain and dependencies on first use. The client depends on the root by relative path and shares its package cache. To build the example alone, run `lake build` from `clients/`.

The [check](scripts/check.sh) verifies the guide digest if present, builds both packages, replays the compiled proof modules with `leanchecker` and runs [the audit](clients/Audit.lean). The audit prints the types of the main results and inspects the transitive axioms of its listed declarations. It rejects anything outside `propext`, `Classical.choice` and `Quot.sound`. Replay uses the Lean kernel. The check makes no claim about the truth of assumptions supplied as theorem arguments. With Python 3.8 or later available it also runs [small exact controls](clients/controls.py) using the standard library, including [the window checks](clients/windows.py) and [cover examples](clients/covers.py).

## Counting changes on a ring

Import `Underhand.Circuit` for [the exchange rule and clocks](Underhand/Circuit.lean). Read the occupations from a chosen switch, keeping its setting separately. `Move.account` prices a crossing there. `Move.short_tick` and `Move.long_tick` give the clocks and `shift` compares adjacent choices of beginning. `short_bound` and `long_bound` apply to any function on the indicated states with the one-tick property. `Walk.more` proves continued motion from a moving row. `quiet_iff` gives the exact number of moves for which a particular switch can be kept still. The [ledger](CLAIMS.md#the-dissenting-clerk-and-the-two-cuts) separates the statements about exchanges from the operator used after the join.

## Choose a test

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
