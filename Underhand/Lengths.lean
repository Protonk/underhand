import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
# Two black semicircles, §§7–8

On the measured interval there is at most one corner of the graph of B.
Write x for displacement from that corner (or the next one if there is
none). A trough reads 2|x|, a peak reads the circumference minus 2|x|.
A common offset and either choice of sign disappear on taking changes.

The geometric step below takes this single-corner form as input. The
order of the two journeys is a separate hypothesis from the shear.
-/

namespace Underhand.Semicircles

def level (base : ℝ) (peak : Bool) (x : ℝ) : ℝ :=
  if peak then base - 2*|x| else base + 2*|x|

noncomputable def readArc (a b : ℝ) : ℝ := |b-a| / 4

private theorem change (base : ℝ) (peak : Bool) (x y : ℝ) :
    readArc (level base peak x) (level base peak y) = abs (|y| - |x|) / 2 := by
  unfold readArc
  cases peak
  · rw [show level base false y - level base false x = 2 * (|y| - |x|) by
          simp only [level, Bool.false_eq_true, ↓reduceIte]; linarith,
        abs_mul, abs_of_pos (by linarith : (0 : ℝ) < 2)]
    linarith
  · rw [show level base true y - level base true x = -(2 * (|y| - |x|)) by
          simp only [level, ↓reduceIte]; linarith,
        abs_neg, abs_mul, abs_of_pos (by linarith : (0 : ℝ) < 2)]
    linarith

/-- The two inferred distances and the two actual distances in (8). -/
def Fits (l m d e : ℝ) : Prop := l ≤ d ∧ m ≤ e ∧ (l = d ∨ m = e)

/-- At least one journey gives its full length, including a turn
exactly at the middle appointment. -/
theorem folded (base : ℝ) (peak : Bool) (x d e : ℝ) (hd : 0 ≤ d) (he : 0 ≤ e) :
    Fits (readArc (level base peak x) (level base peak (x+2*d)))
      (readArc (level base peak (x+2*d)) (level base peak (x+2*d+2*e))) d e := by
  rw [change, change]
  have bound (y t : ℝ) (ht : 0 ≤ t) : abs (|y+2*t| - |y|) / 2 ≤ t := by
    have h := abs_abs_sub_abs_le_abs_sub (y+2*t) y
    rw [abs_of_nonneg (by linarith : 0 ≤ y+2*t-y)] at h
    linarith
  refine ⟨bound x d hd, bound (x+2*d) e he, ?_⟩
  rcases le_total (x+2*d) 0 with h | h
  · left
    rw [abs_of_nonpos h, abs_of_nonpos (by linarith : x ≤ 0),
        abs_of_nonpos (by linarith : -(x+2*d) - -x ≤ 0)]
    linarith
  · right
    rw [abs_of_nonneg h, abs_of_nonneg (by linarith : 0 ≤ x+2*d+2*e),
        abs_of_nonneg (by linarith : 0 ≤ x+2*d+2*e - (x+2*d))]
    linarith

/-- The §8 test against a proposed pair u,v. No phase or choice of
reliable interval enters the calculation. -/
def margin (l m u v : ℝ) : ℝ := max (l-u) (m-v)

variable {l m d e u v : ℝ}

theorem Fits.exact (h : Fits l m d e) : margin l m d e = 0 := by
  obtain ⟨hl,hm,hl' | hm'⟩ := h
  · rw [margin, hl', sub_self, max_eq_left (sub_nonpos.mpr hm)]
  · rw [margin, hm', sub_self, max_eq_right (sub_nonpos.mpr hl)]

theorem Fits.above (h : Fits l m d e) (hd : u < d) (he : v < e) :
    0 < margin l m u v := by
  rw [margin, lt_max_iff]
  rcases h.2.2 with a | a
  · exact Or.inl (sub_pos.mpr (a.symm ▸ hd))
  · exact Or.inr (sub_pos.mpr (a.symm ▸ he))

theorem Fits.below (h : Fits l m d e) (hd : d < u) (he : e < v) :
    margin l m u v < 0 :=
  max_lt (sub_neg.mpr (lt_of_le_of_lt h.1 hd)) (sub_neg.mpr (lt_of_le_of_lt h.2.1 he))

/-- Any strictly co-ordered family of journeys separates under (8). -/
theorem identify (p : Fits l m d e) (q : Fits l m u v)
    (order : (d < u ∧ e < v) ∨ (d = u ∧ e = v) ∨ (u < d ∧ v < e)) :
    d = u ∧ e = v := by
  rcases order with h | h | h
  · exact ((p.below h.1 h.2).ne q.exact).elim
  · exact h
  · exact ((p.above h.1 h.2).ne q.exact.symm).elim

end Underhand.Semicircles
