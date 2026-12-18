import Underhand.Finite.Observation

/-!
# Three lengths, in cells

For literal semicircles use a positive even circumference. The initial
phase can be negative. One cell of motion on each circle changes the
relative phase by two cells. All three readings use the same origin.
-/

namespace Underhand.Lengths

abbrev Journey := Nat × Nat
abbrev Record := Nat × Nat × Nat

/-- Number of cells of disagreement between the two black halves. -/
def black (size : Nat) (phase : Int) : Nat :=
  let t := (phase % (size : Int)).toNat
  2 * min t (size - t)

/-- Equation (7). The first entry of a journey is the earlier arc. -/
def report (size : Nat) (p : Journey) (phase : Int) : Record :=
  let next := phase + 2 * (p.1 : Int)
  (black size phase, black size next, black size (next + 2 * (p.2 : Int)))

/-- The two absolute changes are four times the quantities in (8).
Keep this scale so that a division cannot discard a fraction. -/
def changes (r : Record) : Nat × Nat :=
  (((r.2.1 : Int) - r.1).natAbs, ((r.2.2 : Int) - r.2.1).natAbs)

/-- Section 8. Positive for a record of a strictly longer pair,
negative for a strictly shorter pair, zero for the proposed pair,
under (8) and common ordering. No initial phase is supplied. -/
def margin (r : Record) (p : Journey) : Int :=
  let (x,y) := changes r
  max ((x : Int) - 4 * p.1) ((y : Int) - 4 * p.2)

/-- Supply (8) when reusing the comparison for another experiment. -/
def Fits (r : Record) (p : Journey) : Prop :=
  let (x,y) := changes r
  x ≤ 4*p.1 ∧ y ≤ 4*p.2 ∧ (x = 4*p.1 ∨ y = 4*p.2)

theorem correct {r : Record} {p : Journey} (h : Fits r p) :
    margin r p = 0 := by
  unfold Fits at h
  unfold margin
  dsimp only at *
  omega

theorem separates {r : Record} {p q : Journey}
    (h : Fits r p) (hd : q.1 < p.1) (he : q.2 < p.2) :
    0 < margin r q ∧ ¬ Fits r q := by
  unfold Fits at *
  unfold margin
  dsimp only at *
  omega

/-- All phases for which a given journey would have issued this record. -/
def phases (size : Nat) (p : Journey) (r : Record) : List Nat :=
  Observation.compatible (fun t : Nat => report size p t) (List.range size) r

/-- Each journey may choose its own starting phase. -/
def common (size : Nat) (p q : Journey) : List Record :=
  let readings (s : Journey) := (List.range size).map fun t : Nat => report size s t
  let other := readings q
  ((readings p).filter other.contains).eraseDups

end Underhand.Lengths
