import Underhand

/-! A client can choose its own preparation labels and provide certified bounds. -/
namespace Appointments

open Underhand

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
variable {I : Type*} (A : E →L[ℂ] E) (prepare : I → E)

/-- A successful interval comparison at a possibly different appointment per label. -/
theorem from_enclosures (symm : A.toLinearMap.IsSymmetric) (dense : DenseRange prepare)
    {q : ℝ} (hq : 0 ≤ q)
    (cert : ∀ i, ∃ (n : ℕ) (lo hi : ℝ), 0 < n ∧
      lo ≤ reading A (prepare i) n ∧ reading A (prepare i) (n+1) ≤ hi ∧ hi ≤ q * lo) :
    ‖A * A‖ ≤ q := by
  apply (delayed_iff A symm dense hq).mp
  rintro _ ⟨i, rfl⟩
  obtain ⟨n, lo, hi, hn, hl, hh, h⟩ := cert i
  exact ⟨n, hn, hh.trans (h.trans (mul_le_mul_of_nonneg_left hl hq))⟩

/-- If the price is too low, one preparation misses it at every positive delay. -/
theorem witness (symm : A.toLinearMap.IsSymmetric) (dense : DenseRange prepare)
    {q : ℝ} (hq : 0 ≤ q) (bad : q < ‖A * A‖) :
    ∃ i, ∀ n : ℕ, 0 < n →
      q * reading A (prepare i) n < reading A (prepare i) (n+1) := by
  by_contra! h
  apply bad.not_ge
  apply (delayed_iff A symm dense hq).mp
  rintro _ ⟨i, rfl⟩
  exact h i

end Appointments
