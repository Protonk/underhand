import Underhand.Finite.Join
open Underhand.Circuit Underhand.Observation

-- Can the first three moves all pass the clerk at switch 0?
-- Vary only the middle piece, leaving even the clerk's two neighbours fixed.
def ends (b : Bool) := [true,b,false]
def switches (b : Bool) := (ends b).flatMap atB
def state (b : Bool) := (true, together (ends b))

example (b : Bool) : (join ((ends b).map atB)).bind clerk = some (state b) := by
  rw [show ends b = true :: [b,false] from rfl, join_atB]
  rfl

-- Give the observer the films, the local settings and the number of choices.
def report (b : Bool) :=
  let w := switches b
  ((ends b).map tape, w.getLast?, w[0]?, w[1]?, (moves w).length)

#eval [true,false].map fun b =>
  ((moves (switches b)).map Prod.fst, inv (state b).2)

example : ¬ ∃ f, Answers report (fun b => Quiet 3 (state b)) f := by
  apply conflict (h := true) (k := false)
  · simp [report, ends, same_tape true false]
    decide
  · rw [quiet_iff, quiet_iff]
    decide
