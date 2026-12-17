import Underhand.Delay
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith

/-!
# Passing a comparison through a sequence of cutoffs

A reading at date k+m can test a comparison at k. The error has to be
priced over the intervening m steps. No convergence at a moving time is used.
-/

namespace Underhand

open Filter Topology
noncomputable section

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    (A : E →L[ℂ] E) (hA : A.toLinearMap.IsSymmetric)

open scoped InnerProductSpace

include hA in
/-- The cost of pulling one signed discrepancy back is an exact square. -/
theorem defect_eq_sq (r : ℝ) (v : E) (n : ℕ) :
    (reading A v (n+2) - r * reading A v (n+1)) -
      r * (reading A v (n+1) - r * reading A v n) =
    ‖(A ^ (n+2)) v - (r : ℂ) • (A ^ n) v‖ ^ 2 := by
  let x := (A ^ n) v
  have h : ⟪A (A x), x⟫_ℂ = ⟪A x, A x⟫_ℂ := hA (A x) x
  simp only [reading, pow_succ' A]
  change (‖A (A x)‖^2 - r * ‖A x‖^2) - r * (‖A x‖^2 - r * ‖x‖^2) =
    ‖A (A x) - (r : ℂ) • x‖^2
  rw [norm_sub_sq (𝕜 := ℂ), inner_smul_right, h, RCLike.mul_re, inner_self_eq_norm_sq,
    norm_smul, mul_pow, Complex.norm_real, Real.norm_eq_abs, sq_abs]
  simp
  ring

include hA in
theorem defect_step (v : E) (i : ℕ) (r : ℝ) :
    r * (reading A v (i+1) - r * reading A v i) ≤
    reading A v (i+2) - r * reading A v (i+1) := by
  apply sub_nonneg.mp
  rw [defect_eq_sq A hA r v i]
  exact sq_nonneg _

include hA in
theorem defect_delayed (v : E) (k m : ℕ) {r : ℝ} (hr : 0 ≤ r) :
    r^m * (reading A v (k+1) - r * reading A v k) ≤
    reading A v (k+m+1) - r * reading A v (k+m) := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [pow_succ', mul_assoc]
    exact (mul_le_mul_of_nonneg_left ih hr).trans (defect_step A hA v (k+m) r)

include hA in
/-- Pull an absolute error back through m steps at any larger price r. -/
theorem timed_error (v : E) (k m : ℕ) {q r ε : ℝ} (hr : 0 ≤ r) (hqr : q ≤ r)
    (pass : reading A v (k+m+1) ≤ q * reading A v (k+m) + ε) :
    r^m * (reading A v (k+1) - r * reading A v k) ≤ ε := by
  apply (defect_delayed A hA v k m hr).trans
  have h := mul_le_mul_of_nonneg_right hqr (show 0 ≤ reading A v (k+m) from sq_nonneg _)
  linarith only [h, pass]

/-- For one label, arbitrarily late stages can make the error as small as
requested after transport to date k at each relaxed rate. The appointments
can depend on every preceding choice. -/
def TestsFrom (c : ℕ → ℕ → ℝ) (q : ℝ) (k : ℕ) : Prop :=
  ∀ r : ℝ, q < r → ∀ δ : ℝ, 0 < δ →
    ∃ᶠ j in atTop, ∃ m : ℕ, c j (k+m+1) ≤ q * c j (k+m) + r^m * δ

variable {F : ℕ → Type*} [∀ j, NormedAddCommGroup (F j)]
    [∀ j, InnerProductSpace ℂ (F j)]
    (B : ∀ j, F j →L[ℂ] F j) (sym : ∀ j, (B j).toLinearMap.IsSymmetric)
    {q : ℝ}

include sym in
/-- Convergence of only two fixed readings suffices. -/
theorem comparison_of_cutoffs (w : ∀ j, F j) {x y : ℝ} {k : ℕ} (hq : 0 ≤ q)
    (earlier : Tendsto (fun j => reading (B j) (w j) k) atTop (𝓝 x))
    (later : Tendsto (fun j => reading (B j) (w j) (k+1)) atTop (𝓝 y))
    (cert : TestsFrom (fun j => reading (B j) (w j)) q k) :
    y ≤ q * x := by
  by_contra! bad
  obtain ⟨r, hr, hrx⟩ : ∃ r, q < r ∧ r * x < y := by
    have hc : Continuous (fun t : ℝ => t * x) := continuous_id.mul continuous_const
    exact ((hc.continuousWithinAt (s := Set.Ioi q)).eventually
      (gt_mem_nhds bad) |>.and self_mem_nhdsWithin).exists.imp fun _ h => ⟨h.2, h.1⟩
  obtain ⟨δ, pos, small⟩ := exists_between (sub_pos.mpr hrx)
  have lim := later.sub (earlier.const_mul r)
  obtain ⟨j, ⟨m, pass⟩, fail⟩ :=
    ((cert r hr δ pos).and_eventually (lim.eventually_const_lt small)).exists
  have rp := hq.trans_lt hr
  exact fail.not_ge (le_of_mul_le_mul_left
    (timed_error (B j) (sym j) (w j) k m rp.le hr.le pass) (pow_pos rp m))

variable {I : Type*} (v : I → E) (w : ∀ j, I → F j)

include hA sym in
theorem norm_le_of_cutoffs (dense : DenseRange v) (hq : 0 ≤ q)
    (one : ∀ i, Tendsto (fun j => reading (B j) (w j i) 1) atTop (𝓝 (reading A (v i) 1)))
    (two : ∀ i, Tendsto (fun j => reading (B j) (w j i) 2) atTop (𝓝 (reading A (v i) 2)))
    (cert : ∀ i, TestsFrom (fun j => reading (B j) (w j i)) q 1) :
    ‖A * A‖ ≤ q := by
  apply (delayed_iff A hA dense hq).mp
  rintro _ ⟨i, rfl⟩
  exact ⟨1, by decide, comparison_of_cutoffs B sym (fun j => w j i)
    hq (one i) (two i) (cert i)⟩

/-- With date at most N j and vanishing absolute errors, the exponential
rate of the errors is all that matters. The 'roots' assumption is the
liminf bound written without real powers. -/
theorem TestsFrom.of_deadlines {c : ℕ → ℕ → ℝ} {N : ℕ → ℕ} {ε : ℕ → ℝ}
    (hc : ∀ j n, 0 ≤ c j n) {p : ℝ} (hp : 0 ≤ p) (hqp : q ≤ p)
    (vanish : Tendsto ε atTop (𝓝 0))
    (roots : ∀ t : ℝ, p < t → ∃ᶠ j in atTop, ε j ≤ t^(N j))
    (pass : ∀ᶠ j in atTop, ∃ k : ℕ, 1+k ≤ N j ∧ c j (1+k+1) ≤ q * c j (1+k) + ε j) :
    TestsFrom c p 1 := by
  intro r hr δ hd
  have rp := hp.trans_lt hr
  rcases le_or_gt 1 r with h | h
  · apply ((vanish.eventually_lt_const hd).and pass).frequently.mono
    rintro j ⟨small, k, _, ok⟩
    exact ⟨k, ok.trans (add_le_add (mul_le_mul_of_nonneg_right hqp (hc _ _))
      (small.le.trans (le_mul_of_one_le_left hd.le (one_le_pow₀ h))))⟩
  obtain ⟨t, ht, tr⟩ := exists_between hr
  have tp := hp.trans_lt ht
  have lim := tendsto_pow_atTop_nhds_zero_of_lt_one (div_nonneg tp.le rp.le)
    ((div_lt_one rp).mpr tr)
  obtain ⟨M, hM⟩ := eventually_atTop.1 (lim.eventually_lt_const hd)
  have tiny := vanish.eventually_lt_const (mul_pos (pow_pos rp M) hd)
  apply ((roots t ht).and_eventually (tiny.and pass)).mono
  rintro j ⟨root, small, k, hk, ok⟩
  refine ⟨k, ok.trans (add_le_add (mul_le_mul_of_nonneg_right hqp (hc _ _)) ?_)⟩
  rcases le_total k M with km | mk
  · exact small.le.trans (mul_le_mul_of_nonneg_right (pow_le_pow_of_le_one rp.le h.le km) hd.le)
  calc
    _ ≤ t^k := root.trans (pow_le_pow_of_le_one tp.le (tr.trans h).le (by omega))
    _ = r^k * (t/r)^k := by rw [div_pow, mul_div_cancel₀ _ (pow_pos rp k).ne']
    _ ≤ _ := mul_le_mul_of_nonneg_left (hM k mk).le (pow_pos rp k).le

end
end Underhand
