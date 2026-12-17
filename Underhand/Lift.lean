import Mathlib.Data.Nat.Basic

/-!
# Lifting the middle of a window

The modulus bounds counts. It is independent of the number of significant
bits in Word. Freeze the outside counts and the residue of their excess.
-/

namespace Underhand

private theorem one_wrap {w m : ℕ} (hw : w < m+m) :
    w % m = if w < m then w else w-m := by
  split
  · exact Nat.mod_eq_of_lt ‹_›
  rw [Nat.mod_eq_sub_mod (by omega)]
  exact Nat.mod_eq_of_lt (by omega)

/-- Two ordered, distinct middles with the same residue differ by exactly
half the modulus. Only the smaller middle wraps. -/
theorem two_lifts {x y y' z m : ℕ} (hx : x < m) (hz : z < m)
    (order : y < y') (valid : y'+y' ≤ x+z)
    (same : (x+z-(y+y)) % m = (x+z-(y'+y')) % m) :
    y'+y' = y+y+m ∧ m ≤ x+z-(y+y) ∧ x+z-(y'+y') < m := by
  rw [one_wrap (by omega), one_wrap (w := x+z-(y'+y')) (by omega)] at same
  split_ifs at same <;> omega

/-- Even one outside count bounded by the base suffices. The stored
residue and the ends then determine the middle. -/
theorem triangle_lift {x y z m : ℕ} (hx : x < m) (long : z ≤ y+y)
    (valid : y+y ≤ x+z) :
    (x+z-(y+y)) % m + (y+y) = x+z := by
  rw [Nat.mod_eq_of_lt (by omega)]
  omega

end Underhand
