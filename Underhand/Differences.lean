import Underhand.Span
import Mathlib.Analysis.InnerProductSpace.Projection.Submodule

/-!
# Comparing raw correlations at adjacent dates

The fixed space may have any dimension. The conclusion concerns its
orthogonal complement. Both the convergence and the upper bounds can
be supplied for differences alone.
-/

namespace Underhand

open Filter Topology
open scoped InnerProductSpace
noncomputable section

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    (A : E →L[ℂ] E) (hA : A.toLinearMap.IsSymmetric)
    {q : ℝ}

/-- The drop in the raw reading between two consecutive dates. -/
def difference (v : E) (n : ℕ) : ℝ := reading A v n - reading A v (n+1)

/-- A second difference uses dates n, n+1 and n+2. -/
def secondDifference (v : E) (n : ℕ) : ℝ := difference A v n - difference A v (n+1)

include hA in
theorem reading_of_difference (v : E) (n : ℕ) :
    reading A ((A * A - 1) v) n = difference A v n - difference A v (n+1) := by
  have eq := defect_eq_sq A hA 1 v n
  simp only [one_mul, Complex.ofReal_one, one_smul] at eq
  unfold difference
  rw [reading, sub_apply, one_apply_eq_self, map_sub,
    ← mul_apply_eq_comp, ← pow_two, ← pow_add, ← eq]
  ring

include hA in
theorem full_step_of_decay {x : E} (hq : 0 ≤ q) (decay : Decays A q x) :
    ‖(A * A) x‖ ≤ q * ‖x‖ := by
  suffices ∀ r : ℝ, q < r → ‖(A * A) x‖ ≤ r * ‖x‖ by
    have lim : Tendsto (fun r : ℝ => r * ‖x‖) (𝓝[>] q) (𝓝 (q * ‖x‖)) :=
      (tendsto_nhdsWithin_of_tendsto_nhds tendsto_id).mul_const _
    exact ge_of_tendsto lim (eventually_mem_nhdsWithin.mono this)
  intro r hr
  have rp := (hq.trans hr.le)
  have two := comparison_of_decay A hA hq decay hr
  have one := first_of_later A hA rp (n := 1) two
  apply (sq_le_sq₀ (norm_nonneg _) (mul_nonneg rp (norm_nonneg _))).mp
  have bound := two.trans (mul_le_mul_of_nonneg_left one rp)
  rw [mul_pow, pow_two r, mul_assoc]
  simpa only [reading, pow_one, pow_two A, pow_zero, one_apply_eq_self] using bound

variable [CompleteSpace E]

include hA in
/-- A raw dense span suffices. Differencing loses the entire fixed space. -/
theorem bound_off_fixed_space {D : Set E} (dense : Dense (Submodule.span ℂ D : Set E))
    (hq : 0 ≤ q) (decay : ∀ x ∈ D, Decays A q ((A * A - 1) x))
    (x : E) (off : ∀ y : E, (A * A) y = y → ⟪y, x⟫_ℂ = 0) :
    ‖(A * A) x‖ ≤ q * ‖x‖ := by
  let S := A * A - 1
  have sym : S.toLinearMap.IsSymmetric := by
    intro a b
    change ⟪A (A a) - a, b⟫_ℂ = ⟪a, A (A b) - b⟫_ℂ
    rw [inner_sub_left, inner_sub_right]
    exact congrArg (· - ⟪a, b⟫_ℂ) ((hA (A a) b).trans (hA a (A b)))
  have mem : x ∈ S.toLinearMap.range.topologicalClosure := by
    rw [← Submodule.orthogonal_orthogonal_eq_closure, sym.orthogonal_range,
      Submodule.mem_orthogonal]
    intro y hy
    exact off y (sub_eq_zero.mp (show (A * A) y - y = 0 from hy))
  have test : ∀ y : E, ‖(A * A) (S y)‖ ≤ q * ‖S y‖ := by
    refine dense.induction ?_ (isClosed_le (((A * A).continuous.comp S.continuous).norm)
      (continuous_const.mul S.continuous.norm))
    intro y hy
    apply full_step_of_decay A hA hq
    refine decay_on_span A ?_ _ (Submodule.apply_mem_span_image_of_mem_span S.toLinearMap hy)
    rintro _ ⟨z, hz, rfl⟩
    exact decay z hz
  have sub : (S.toLinearMap.range : Set E) ⊆ {y | ‖(A * A) y‖ ≤ q * ‖y‖} := by
    rintro _ ⟨y, rfl⟩
    exact test y
  exact closure_minimal sub (isClosed_le (A * A).continuous.norm
    (continuous_const.mul continuous_norm)) mem

variable {F : ℕ → Type*} [∀ j, NormedAddCommGroup (F j)]
    [∀ j, InnerProductSpace ℂ (F j)]
    (B : ∀ j, F j →L[ℂ] F j) (sym : ∀ j, (B j).toLinearMap.IsSymmetric)
    {I : Type*} (v : I → E) (w : ∀ j, I → F j)

include hA sym in
/-- Three consecutive raw readings suffice even if the cutoff operators
are expansive. The limit comparison only sees the complement of the fixed space. -/
theorem bound_of_second_differences (dense : Dense (Submodule.span ℂ (Set.range v) : Set E))
    (hq : 0 ≤ q)
    (conv : ∀ i n, 0 < n → Tendsto (fun j => secondDifference (B j) (w j i) n)
      atTop (𝓝 (secondDifference A (v i) n)))
    (upper : ∀ i, LateUpper (fun j => secondDifference (B j) (w j i)) q)
    (x : E) (off : ∀ y : E, (A * A) y = y → ⟪y, x⟫_ℂ = 0) :
    ‖(A * A) x‖ ≤ q * ‖x‖ := by
  apply bound_off_fixed_space A hA dense hq _ x off
  rintro _ ⟨i, rfl⟩
  let u := fun j => (B j * B j - 1) (w j i)
  have eq : (fun j => reading (B j) (u j)) =
      (fun j => secondDifference (B j) (w j i)) :=
    funext fun j => funext fun n => reading_of_difference (B j) (sym j) _ n
  have fixed : ∀ n : ℕ, 0 < n → Tendsto (fun j => reading (B j) (u j) n)
      atTop (𝓝 (reading A ((A * A - 1) (v i)) n)) := by
    intro n hn
    rw [reading_of_difference A hA]
    have stage : (fun j => reading (B j) (u j) n) =
        (fun j => secondDifference (B j) (w j i) n) := congrArg (fun f j => f j n) eq
    rw [stage]
    exact conv i n hn
  have small : LateUpper (fun j => reading (B j) (u j)) q := eq.symm ▸ upper i
  apply decay_of_comparisons A hq
  intro k hk
  exact comparison_of_cutoffs B sym u hq (fixed k hk) (fixed _ (Nat.succ_pos _))
    (small.testsFrom (fun _ _ => sq_nonneg _) hq k)

include hA sym in
/-- No vacuum expectation is an input. A separate identification of the
fixed space is needed for a statement on the vacuum complement. -/
theorem bound_of_differences (dense : Dense (Submodule.span ℂ (Set.range v) : Set E))
    (hq : 0 ≤ q) (contract : ∀ j, ‖B j * B j‖ ≤ 1)
    (conv : ∀ i n, 0 < n → Tendsto (fun j => difference (B j) (w j i) n)
      atTop (𝓝 (difference A (v i) n)))
    (upper : ∀ i, LateUpper (fun j => difference (B j) (w j i)) q)
    (x : E) (off : ∀ y : E, (A * A) y = y → ⟪y, x⟫_ℂ = 0) :
    ‖(A * A) x‖ ≤ q * ‖x‖ := by
  refine bound_of_second_differences A hA B sym v w dense hq ?_ ?_ x off
  · intro i n hn
    exact (conv i n hn).sub (conv i _ (Nat.succ_pos _))
  intro i r hr N
  obtain ⟨j, n, hj, hn, h⟩ := upper i r hr N
  refine ⟨j, n, hj, hn, (sub_le_self _ ?_).trans h⟩
  apply sub_nonneg.mpr
  simpa only [one_mul] using all_of_norm (B j) (sym j) (contract j) (w j i) (n+1)

end
end Underhand
