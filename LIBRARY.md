# Using the library

Underhand is a Lake package at the repository root. The package and its [downstream client](clients/lakefile.toml) use Lean 4.33.1 and mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474`. The dependency is pinned in [lakefile.toml](lakefile.toml). Both manifests are checked in. Toromi supplied the library layout and the choice of toolchain. No Toromi import or sibling path is needed.

## Replay

From the root with Git and Elan available, run

~~~sh
lake build
./scripts/check.sh
~~~

The founding checkout has a local dependency cache. A fresh clone needs access to the pinned toolchain and dependencies on first use. The client depends on the root by relative path and shares its package cache. To build the example alone, run `lake build` from `clients/`.

The [check](scripts/check.sh) verifies the guide digest if present, builds both packages, replays the compiled proof modules with `leanchecker` and runs [the audit](clients/Audit.lean). The audit prints the types of the main results and inspects the transitive axioms of its listed declarations. It rejects anything outside `propext`, `Classical.choice` and `Quot.sound`. Replay uses the Lean kernel. The check makes no claim about the truth of assumptions supplied as theorem arguments.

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
