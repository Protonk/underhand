import Underhand.Finite.Circuit
import Underhand.Finite.Observation

/-!
# The two cuts

A row here lists switches in order, starting immediately after the cut.
The readings at the places are obtained only *after* closing the ring.
-/

namespace Underhand.Circuit

/-- Vacancies and occupations, including the place across the cut. -/
def places : Row → Row
  | [] => []
  | s :: t => differences s (t ++ [s])

/-- All actual changes. The index names the switch, starting with 0. -/
def moves (w : Row) : List (Nat × Row) :=
  (List.range w.length).filterMap fun i => do
    let a ← w[(i + w.length - 1) % w.length]?
    let b ← w[i]?
    let c ← w[(i+1) % w.length]?
    let b' := update a b c
    if b' == b then none else some (i, w.set i b')

/-- Open at the place just before switch i. A vacancy exposes like ends. -/
def cut (w : Row) (i : Nat) : Option Row :=
  if i < w.length then
    let piece := w.rotateLeft i
    if piece.head? == piece.getLast? then some piece else none
  else none

/-- Check every supplied cut before making any new seam.
Use List.flatten directly to try other kinds of splice. -/
def join (pieces : List Row) : Option Row :=
  if !pieces.isEmpty && pieces.all (fun w => cut w 0 == some w)
  then some pieces.flatten else none

/-- A reading in the coordinates used by Move. The empty row has no clerk. -/
def clerk (w : Row) : Option (Bool × Row) := do
  let s ← w.head?
  return (s, places w)

/-- Decide from occupations alone whether a further exchange is possible. -/
def moving (u : Row) : Bool :=
  decide (0 < u.count true ∧ u.count true < u.length)

theorem moving_iff (x : Bool × Row) :
    moving x.2 = true ↔ ∃ y, Move x y := by
  rw [live]
  simp [moving]

/-- The two settings at a return of the vacancy to B, with places A,C,B. -/
def atB (a : Bool) : Row := [a, !a, a]

theorem places_atB (a : Bool) : places (atB a) = [true,true,false] := by
  cases a <;> rfl

theorem cut_atB (a : Bool) : cut (atB a) 0 = some (atB a) := by
  cases a <;> rfl

/-- The six frames starting at a return of the vacancy to B. -/
def frame (a : Bool) (i : Fin 6) : Row :=
  let s := if i.val < 3 then a else !a
  match i.val % 3 with
  | 0 => atB s
  | 1 => [s,!s,!s]
  | _ => [s,s,!s]

/-- The whole list of possible successors, including the wrap to frame 0. -/
theorem forced (a : Bool) (i : Fin 6) :
    (moves (frame a i)).map Prod.snd = [frame a (i+1)] := by
  decide +revert

def tape (a : Bool) (i : Fin 6) : Row := places (frame a i)

theorem same_tape (a b : Bool) : tape a = tape b := by
  funext i
  decide +revert

/-- All the cuts at B are admissible simultaneously. -/
theorem join_atB (a : Bool) (rest : List Bool) :
    join ((a :: rest).map atB) = some ((a :: rest).flatMap atB) := by
  have h (xs : List Bool) :
      (xs.map atB).all (fun w => cut w 0 == some w) = true := by
    induction xs with
    | nil => rfl
    | cons _ _ ih => simp [cut_atB, ih]
  rw [join, h]
  simp [List.flatMap_def]

/-- The observer gets the places on each separate ring. -/
def separate (ends : List Bool) : List Row := ends.map (places ∘ atB)

/-- The experimenter has the settings and closes the ring once. -/
def together (ends : List Bool) : Row := places (ends.flatMap atB)

theorem two_places (a b : Bool) :
    together [a,b] = [true,true,a ^^ b,true,true,b ^^ a] := by
  cases a <;> cases b <;> rfl

theorem two_move (a b : Bool) : moving (together [a,b]) = true ↔ a = b := by
  decide +revert

open Underhand.Observation

/-- Even the two complete repeating records admit opposite answers.
Align frame zero with the cut. Any prescribed number of earlier returns
only changes where we begin reading the same periodic tapes. -/
theorem two_need_comparison :
    ¬ ∃ f, Answers (fun p : Bool × Bool => (tape p.1, tape p.2))
      (fun p => moving (together [p.1,p.2])) f := by
  exact conflict (h := (true,true)) (k := (true,false))
    (congrArg (fun t => (tape true,t)) (same_tape true false)) (by decide)

/-- Three pieces cut at B and spliced all at once. -/
theorem three_need_no_comparison :
    Answers (fun p : Bool × Bool × Bool => separate [p.1,p.2.1,p.2.2])
      (fun p => moving (together [p.1,p.2.1,p.2.2])) (fun _ => true) := by
  rintro ⟨a,b,c⟩
  decide +revert

end Underhand.Circuit
