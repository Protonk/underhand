import Underhand

/-!
# Does an additive error suffice?

The date of the earlier reading is 1+k. These are downstream uses of
TestsFrom on a dense family of preparations.
-/

namespace Deadlines

open Underhand Filter Topology

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    (A : E →L[ℂ] E) (hA : A.toLinearMap.IsSymmetric)
    {I : Type*} (v : I → E) (dense : DenseRange v)
    {F : ℕ → Type*} [∀ j, NormedAddCommGroup (F j)]
    [∀ j, InnerProductSpace ℂ (F j)]
    (B : ∀ j, F j →L[ℂ] F j) (sym : ∀ j, (B j).toLinearMap.IsSymmetric)
    (w : ∀ j, I → F j)
    (one : ∀ i, Tendsto (fun j => reading (B j) (w j i) 1) atTop (𝓝 (reading A (v i) 1)))
    (two : ∀ i, Tendsto (fun j => reading (B j) (w j i) 2) atTop (𝓝 (reading A (v i) 2)))

include hA one two in
/-- The limit norm bound always supplies certificates at the first positive time. -/
theorem budget_of_norm {q : ℝ} (bound : ‖A * A‖ ≤ q) (i : I)
    (r : ℝ) (δ : ℝ) (hδ : 0 < δ) :
    ∀ᶠ j in atTop, ∃ k : ℕ, reading (B j) (w j i) (1+k+1) ≤
      q * reading (B j) (w j i) (1+k) + r^k * δ := by
  have lim := (two i).sub ((one i).const_mul q)
  have lt : reading A (v i) 2 - q * reading A (v i) 1 < δ :=
    lt_of_le_of_lt (sub_nonpos.mpr (all_of_norm A hA bound (v i) 1)) hδ
  filter_upwards [lim.eventually (gt_mem_nhds lt)] with j hj
  refine ⟨0, ?_⟩
  simp only [pow_zero, one_mul, add_zero]
  exact (sub_le_iff_le_add'.mp hj.le)

include hA dense sym one two

/-- The latest permitted date may depend on the preparation. -/
theorem norm_of_bounded_dates {q : ℝ} (hq : 0 ≤ q)
    (cert : ∀ i, ∃ N : ℕ, ∀ ε : ℝ, 0 < ε →
      ∃ᶠ j in atTop, ∃ k : ℕ, k ≤ N ∧ reading (B j) (w j i) (1+k+1) ≤
        q * reading (B j) (w j i) (1+k) + ε) :
    ‖A * A‖ ≤ q := by
  apply norm_le_of_cutoffs A hA B sym v w dense hq one two
  intro i r hr δ hδ
  obtain ⟨N, dates⟩ := cert i
  have pos : 0 < min r 1 := lt_min (hq.trans_lt hr) zero_lt_one
  apply (dates _ (mul_pos (pow_pos pos N) hδ)).mono
  rintro j ⟨k, hk, h⟩
  refine ⟨k, h.trans (add_le_add_right ?_ _)⟩
  exact mul_le_mul_of_nonneg_right ((pow_le_pow_of_le_one pos.le (min_le_right r 1) hk).trans
    (pow_le_pow_left₀ pos.le (min_le_left r 1) k)) hδ.le

/-- With no control of the appointments, vanishing absolute errors give contraction. -/
theorem norm_of_unrestricted_dates {q : ℝ} (hq : q ≤ 1)
    (cert : ∀ i, ∀ ε : ℝ, 0 < ε →
      ∃ᶠ j in atTop, ∃ k : ℕ, reading (B j) (w j i) (1+k+1) ≤
        q * reading (B j) (w j i) (1+k) + ε) :
    ‖A * A‖ ≤ 1 := by
  apply norm_le_of_cutoffs A hA B sym v w dense zero_le_one one two
  intro i r hr δ hδ
  apply (cert i δ hδ).mono
  rintro j ⟨k, h⟩
  refine ⟨k, h.trans (add_le_add ?_ ?_)⟩
  · exact mul_le_mul_of_nonneg_right hq (show 0 ≤ reading (B j) (w j i) (1+k) from sq_nonneg _)
  · exact le_mul_of_one_le_left hδ.le (one_le_pow₀ hr.le)

/-- One public deadline per stage and arbitrary earlier dates per label. -/
theorem norm_of_deadlines {q p : ℝ} {N : ℕ → ℕ} {ε : ℕ → ℝ} (hp : 0 ≤ p) (hqp : q ≤ p)
    (vanish : Tendsto ε atTop (𝓝 0))
    (roots : ∀ t : ℝ, p < t → ∃ᶠ j in atTop, ε j ≤ t^(N j))
    (pass : ∀ i, ∀ᶠ j in atTop, ∃ k : ℕ, 1+k ≤ N j ∧ reading (B j) (w j i) (1+k+1) ≤
      q * reading (B j) (w j i) (1+k) + ε j) :
    ‖A * A‖ ≤ p := by
  apply norm_le_of_cutoffs A hA B sym v w dense hp one two
  exact fun i => TestsFrom.of_deadlines (fun _ _ => sq_nonneg _) hp hqp vanish roots (pass i)

end Deadlines
