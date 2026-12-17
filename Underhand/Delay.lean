import Mathlib.Analysis.InnerProductSpace.Symmetric
import Mathlib.Tactic.Ring

/-!
# Reading a transfer bound at a later appointment

Work on the space already orthogonal to the vacuum. A is a symmetric bounded
half-step, so a full transfer is A * A. No injectivity or inverse is used.
-/

namespace Underhand

open scoped InnerProductSpace
open ContinuousLinearMap
noncomputable section

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
variable (A : E →L[ℂ] E)

/-- A measurement after n full steps, expressed using a half-step on each side. -/
def reading (v : E) (n : ℕ) : ℝ := ‖(A ^ n) v‖ ^ 2

/-- With symmetry this is exactly the diagonal pairing at n full steps. -/
theorem reading_eq_pair (hA : A.toLinearMap.IsSymmetric) (v : E) (n : ℕ) :
    reading A v n = RCLike.re ⟪v, ((A * A) ^ n) v⟫_ℂ := by
  have hp : ∀ u w : E, ⟪(A ^ n) u, w⟫_ℂ = ⟪u, (A ^ n) w⟫_ℂ := by
    induction n with
    | zero => simp
    | succ k ih =>
      intro u w
      rw [pow_succ' A]
      calc
        _ = ⟪(A ^ k) u, A w⟫_ℂ := hA ((A ^ k) u) w
        _ = ⟪u, (A ^ k) (A w)⟫_ℂ := ih u (A w)
        _ = ⟪u, ((A ^ k) * A) w⟫_ℂ := rfl
        _ = _ := by rw [← pow_succ, pow_succ']
  have heq : (A * A) ^ n = A ^ n * A ^ n := by
    rw [← pow_two, ← pow_mul, two_mul, pow_add]
  rw [reading, ← inner_self_eq_norm_sq (𝕜 := ℂ), hp, heq]
  rfl

/-- Log convexity in a form that works even when a reading is zero. -/
theorem reading_logConvex (hA : A.toLinearMap.IsSymmetric) (v : E) (n : ℕ) :
    reading A v (n+1) ^ 2 ≤ reading A v n * reading A v (n+2) := by
  let x := (A^n) v
  have hs : ⟪A x, A x⟫_ℂ = ⟪x, A (A x)⟫_ℂ := hA x (A x)
  have hc : ‖A x‖ ^ 2 ≤ ‖x‖ * ‖A (A x)‖ := by
    rw [← inner_self_eq_norm_sq (𝕜 := ℂ), hs]
    exact re_inner_le_norm _ _
  simp only [reading, pow_succ' A]
  change (‖A x‖ ^ 2)^2 ≤ ‖x‖^2 * ‖A (A x)‖^2
  rw [← mul_pow]
  exact pow_le_pow_left₀ (sq_nonneg _) hc 2

/-- One late success pulls back to the first appointment for this vector. -/
theorem first_of_later (hA : A.toLinearMap.IsSymmetric) {q : ℝ} (hq : 0 ≤ q)
    {v : E} {n : ℕ} (h : reading A v (n+1) ≤ q * reading A v n) :
    reading A v 1 ≤ q * reading A v 0 := by
  induction n with
  | zero => exact h
  | succ n ih =>
    apply ih
    have hn : 0 ≤ reading A v n := sq_nonneg _
    rcases le_or_gt (reading A v (n+1)) 0 with hzero | hpos
    · exact hzero.trans (mul_nonneg hq hn)
    apply le_of_mul_le_mul_right _ hpos
    calc
      _ = reading A v (n+1)^2 := (pow_two _).symm
      _ ≤ _ := reading_logConvex A hA v n
      _ ≤ reading A v n * (q * reading A v (n+1)) := mul_le_mul_of_nonneg_left h hn
      _ = _ := by ring

/-- A single full-step norm bound gives every adjacent test. -/
theorem all_of_norm (hA : A.toLinearMap.IsSymmetric) {q : ℝ} (bound : ‖A * A‖ ≤ q)
    (v : E) (n : ℕ) : reading A v (n+1) ≤ q * reading A v n := by
  let x := (A ^ n) v
  have hs : ⟪A x, A x⟫_ℂ = ⟪x, (A * A) x⟫_ℂ := hA x (A x)
  rw [reading, reading, pow_succ' A]
  change ‖A x‖ ^ 2 ≤ q * ‖x‖ ^ 2
  rw [← inner_self_eq_norm_sq (𝕜 := ℂ) (A x), hs]
  calc
    _ ≤ ‖x‖ * ‖(A * A) x‖ := re_inner_le_norm _ _
    _ ≤ ‖x‖ * (q * ‖x‖) := mul_le_mul_of_nonneg_left
      (((A * A).le_opNorm x).trans (mul_le_mul_of_nonneg_right bound (norm_nonneg _)))
      (norm_nonneg _)
    _ = _ := by ring

/-- The delay may depend on the preparation. The full-step bound q is shared. -/
theorem delayed_iff (hA : A.toLinearMap.IsSymmetric) {D : Set E} (hD : Dense D)
    {q : ℝ} (hq : 0 ≤ q) :
    (∀ v ∈ D, ∃ n : ℕ, 0 < n ∧ reading A v (n+1) ≤ q * reading A v n) ↔
      ‖A * A‖ ≤ q := by
  constructor
  · intro h
    have hfirst : ∀ v ∈ D, ‖A v‖^2 ≤ q * ‖v‖^2 := by
      intro v hv
      obtain ⟨n, _, hn⟩ := h v hv
      simpa [reading] using first_of_later A hA hq hn
    have hglobal : ∀ v : E, ‖A v‖^2 ≤ q * ‖v‖^2 :=
      hD.induction hfirst (isClosed_le (A.continuous.norm.pow 2)
        (continuous_const.mul (continuous_norm.pow 2)))
    apply opNorm_le_bound _ hq
    intro x
    change ‖A (A x)‖ ≤ q * ‖x‖
    apply (sq_le_sq₀ (norm_nonneg _) (mul_nonneg hq (norm_nonneg _))).mp
    calc
      _ ≤ q * ‖A x‖^2 := hglobal (A x)
      _ ≤ q * (q * ‖x‖^2) := mul_le_mul_of_nonneg_left (hglobal x) hq
      _ = _ := by ring
  · exact fun h v _ => ⟨1, Nat.zero_lt_one, all_of_norm A hA h v 1⟩

end
end Underhand
