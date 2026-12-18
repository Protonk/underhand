import Underhand.Finite.Lengths

/-!
# Must the first readings agree?

The discrepancy in §8 can be attained on the integer grid, including
when the continuous construction would use a half-cell. If we insist
on equal first readings, the price must be a multiple of four.
-/

namespace Underhand.Lengths.Grid

def diff (x y : Nat) := ((x : Int) - (y : Int)).natAbs

/-- Greatest discrepancy at the three appointments, measured in cells. -/
def gap (a b : Record) := max (diff a.1 b.1)
  (max (diff a.2.1 b.2.1) (diff a.2.2 b.2.2))

private theorem edge {x y u v k : Nat}
    (h : diff u v + 4*k ≤ diff x y) : 2*k ≤ max (diff x u) (diff y v) := by
  unfold diff at *
  omega

/-- A bound with (8) as input, also usable with a different colour rule. -/
theorem lower {a b : Record} {p q : Journey} {k : Nat}
    (A : Fits a p) (B : Fits b q)
    (h : q.1 + k ≤ p.1) (e : q.2 + k ≤ p.2) : 2*k ≤ gap a b := by
  have A' : diff a.2.1 a.1 = 4*p.1 ∨ diff a.2.2 a.2.1 = 4*p.2 := A.2.2
  have B' : diff b.2.1 b.1 ≤ 4*q.1 ∧ diff b.2.2 b.2.1 ≤ 4*q.2 := ⟨B.1, B.2.1⟩
  unfold gap
  rcases A' with a1 | a2
  · have h1 := edge (x := a.2.1) (y := a.1) (u := b.2.1) (v := b.1) (k := k) (by omega)
    omega
  · have h2 := edge (x := a.2.2) (y := a.2.1) (u := b.2.2) (v := b.2.1) (k := k) (by omega)
    omega

private theorem up {s : Nat} {x : Int} (hx : 0 ≤ x) (hy : x ≤ s) (hs : 0 < s) :
    black (2*s) x = 2*x.toNat := by
  unfold black
  rw [Int.emod_eq_of_lt hx (by omega)]
  dsimp only
  omega

private theorem down {s z : Nat} (hz : 0 < z) (hy : z ≤ s) :
    black (2*s) (- (z : Int)) = 2*z := by
  unfold black
  rw [← Int.add_emod_right, Int.emod_eq_of_lt (by omega) (by omega)]
  dsimp only
  omega

/-- Round the two starting magnitudes in opposite directions. -/
theorem attain {s d e h k : Nat}
    (hk : 0 < k) (hh : k ≤ h) (hs : 2*(d+h+e+k) ≤ s) :
    gap (report (2*s) (d+h,e+k) (- ((h + k/2 : Nat) : Int)))
        (report (2*s) (d,e) ((h + (k+1)/2 : Nat) : Int)) = 2*k := by
  unfold report
  dsimp only
  rw [down (by omega) (by omega)]
  repeat rw [up (by omega) (by omega) (by omega)]
  unfold gap diff
  dsimp only
  omega

/-- No supplied comparison or phase restriction is needed for the lower bound. -/
theorem least {s d e h k : Nat} (hk : 0 < k) (hh : k ≤ h)
    (hs : 2*(d+h+e+k) ≤ s) (x y : Int) :
    2*k ≤ gap (report (2*s) (d+h,e+k) x) (report (2*s) (d,e) y) := by
  apply lower (report_fits (s := s) (d+h,e+k) x (by omega) (by dsimp; omega))
    (report_fits (s := s) (d,e) y (by omega) (by dsimp; omega))
  · dsimp; omega
  · exact Nat.le_refl _

private theorem residue {s : Nat} (hs : 0 < s) (x : Int) :
    black (2*s) x % 4 = 2 * (x % 2).toNat := by
  have h := Int.emod_emod_of_dvd x (show (2 : Int) ∣ ((2*s : Nat) : Int) from
    ⟨s, by omega⟩)
  have lo := Int.emod_nonneg x (by omega : ((2*s : Nat) : Int) ≠ 0)
  have hi := Int.emod_lt_of_pos x (by omega : (0 : Int) < ((2*s : Nat) : Int))
  unfold black
  dsimp only
  omega

/-- Every entry of a record has the same residue modulo four. -/
theorem same_residue {s : Nat} (hs : 0 < s) (p : Journey) (x : Int) :
    let r := report (2*s) p x
    r.2.1 % 4 = r.1 % 4 ∧ r.2.2 % 4 = r.1 % 4 := by
  simp only [report, residue hs]
  omega

theorem least_matched {s d e h k : Nat} (hk : 0 < k) (hh : k ≤ h)
    (hs : 2*(d+h+e+k) ≤ s) (x y : Int)
    (same : black (2*s) x = black (2*s) y) :
    4*((k+1)/2) ≤ gap (report (2*s) (d+h,e+k) x) (report (2*s) (d,e) y) := by
  have l := least hk hh hs x y
  have a := same_residue (s := s) (by omega) (d+h,e+k) x
  have b := same_residue (s := s) (by omega) (d,e) y
  simp only [gap, diff, report] at l a b ⊢
  omega

/-- With equal first readings, round both magnitudes down. -/
theorem attain_matched {s d e h k : Nat}
    (hk : 0 < k) (hh : k ≤ h) (hs : 2*(d+h+e+k) ≤ s) :
    let z : Int := (h + k/2 : Nat)
    black (2*s) (-z) = black (2*s) z ∧
    gap (report (2*s) (d+h,e+k) (-z)) (report (2*s) (d,e) z) = 4*((k+1)/2) := by
  dsimp only [report]
  rw [down (by omega) (by omega)]
  repeat rw [up (by omega) (by omega) (by omega)]
  simp only [gap, diff]
  omega

end Underhand.Lengths.Grid
