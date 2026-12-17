import Underhand.Cutoffs

/-!
# Late readings on generators

Waiting long enough at adequate precision buys the right to test a spanning
family separately. No cutoff vector for a linear combination is required.
-/

namespace Underhand

open Filter Topology
noncomputable section

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    (A : E →L[ℂ] E) (hA : A.toLinearMap.IsSymmetric)
    {F : ℕ → Type*} [∀ j, NormedAddCommGroup (F j)]
    [∀ j, InnerProductSpace ℂ (F j)]
    (B : ∀ j, F j →L[ℂ] F j) (sym : ∀ j, (B j).toLinearMap.IsSymmetric)
    {q : ℝ} {I : Type*} (v : I → E) (w : ∀ j, I → F j)

/-! ## From individual bounds to a closed span -/

/-- A bound with an arbitrary prefactor survives addition and scalar multiplication.
Only positive-time readings are used. -/
def Decays (q : ℝ) (x : E) : Prop :=
  ∃ C : ℝ, ∀ n : ℕ, reading A x (n+1) ≤ C * q^n

theorem decay_on_span {D : Set E} (h : ∀ v ∈ D, Decays A q v) :
    ∀ v ∈ Submodule.span ℂ D, Decays A q v := by
  intro x hx
  induction hx using Submodule.span_induction with
  | mem v hv => exact h v hv
  | zero => exact ⟨0, by simp [reading]⟩
  | add x y _ _ ihx ihy =>
    obtain ⟨C, hc⟩ := ihx
    obtain ⟨D, hd⟩ := ihy
    refine ⟨2 * (C+D), fun n => ?_⟩
    let u := (A^(n+1)) x
    let v := (A^(n+1)) y
    have a : ‖u‖^2 ≤ C * q^n := hc n
    have b : ‖v‖^2 ≤ D * q^n := hd n
    rw [reading, map_add]
    apply (pow_le_pow_left₀ (norm_nonneg _) (norm_add_le u v) 2).trans
    nlinarith only [a, b, sq_nonneg (‖u‖ - ‖v‖)]
  | smul a x _ ih =>
    obtain ⟨C, hc⟩ := ih
    refine ⟨‖a‖^2 * C, fun n => ?_⟩
    rw [reading, map_smul, norm_smul, mul_pow, mul_assoc]
    exact mul_le_mul_of_nonneg_left (hc n) (sq_nonneg _)

theorem decay_of_comparisons {x : E} (hq : 0 ≤ q)
    (h : ∀ n : ℕ, 0 < n → reading A x (n+1) ≤ q * reading A x n) :
    Decays A q x := by
  refine ⟨reading A x 1, ?_⟩
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
    exact (h (n+1) (Nat.succ_pos _)).trans
      ((mul_le_mul_of_nonneg_left ih hq).trans_eq (by ring))

include hA in
theorem comparison_of_decay {x : E} (hq : 0 ≤ q) (h : Decays A q x) {r : ℝ} (hr : q < r) :
    reading A x 2 ≤ r * reading A x 1 := by
  obtain ⟨C, hC⟩ := h
  have rp := hq.trans_lt hr
  have lim : Tendsto (fun m : ℕ => (q / r)^m * (C * q)) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (div_nonneg hq rp.le)
      ((div_lt_one rp).mpr hr)).mul_const (C * q)
  apply sub_nonpos.mp
  apply ge_of_tendsto lim
  refine Eventually.of_forall fun m => ?_
  apply le_of_mul_le_mul_left _ (pow_pos rp m)
  calc
    _ ≤ reading A x (1+m+1) - r * reading A x (1+m) :=
      defect_delayed A hA x 1 m rp.le
    _ ≤ reading A x (1+m+1) := sub_le_self _ (mul_nonneg rp.le (sq_nonneg _))
    _ ≤ C * q^(1+m) := hC (1+m)
    _ = _ := by
      rw [div_pow, ← mul_assoc, mul_div_cancel₀ _ (pow_pos rp m).ne', pow_add]
      ring

include hA in
/-- The labels here need only span a dense subspace. -/
theorem norm_le_of_decay {D : Set E} (dense : Dense (Submodule.span ℂ D : Set E))
    (hq : 0 ≤ q) (decay : ∀ x ∈ D, Decays A q x) :
    ‖A * A‖ ≤ q := by
  apply le_of_forall_gt_imp_ge_of_dense
  intro r hr
  apply (delayed_iff A hA dense (hq.trans hr.le)).mp
  intro x hx
  exact ⟨1, by decide, comparison_of_decay A hA hq (decay_on_span A decay x hx) hr⟩

include hA sym in
/-- Precision and lateness must occur together, separately for each label. -/
theorem norm_le_of_late_tests (dense : Dense (Submodule.span ℂ (Set.range v) : Set E))
    (hq : 0 ≤ q)
    (conv : ∀ i n, 0 < n → Tendsto (fun j => reading (B j) (w j i) n)
      atTop (𝓝 (reading A (v i) n)))
    (cert : ∀ i k, 0 < k → TestsFrom (fun j => reading (B j) (w j i)) q k) :
    ‖A * A‖ ≤ q := by
  apply norm_le_of_decay A hA dense hq
  rintro _ ⟨i, rfl⟩
  apply decay_of_comparisons A hq
  intro k hk
  exact comparison_of_cutoffs B sym (fun j => w j i) hq (conv i k hk)
    (conv i (k+1) (Nat.succ_pos _)) (cert i k hk)

/-- Arbitrarily far out in both indices, an upper bound at every rate
strictly above q. The same pair of indices has to do both jobs. -/
def LateUpper (c : ℕ → ℕ → ℝ) (q : ℝ) : Prop :=
  ∀ r : ℝ, q < r → ∀ N : ℕ, ∃ j n : ℕ, N ≤ j ∧ N ≤ n ∧ c j n ≤ r^n

/-- One reading can pay for the whole comparison. -/
theorem LateUpper.testsFrom {c : ℕ → ℕ → ℝ} (hc : ∀ j n, 0 ≤ c j n)
    (hq : 0 ≤ q) (bound : LateUpper c q) (k : ℕ) : TestsFrom c q k := by
  intro r hr δ hd
  obtain ⟨t, ht, tr⟩ := exists_between hr
  have tp := hq.trans_lt ht
  have lim : Tendsto (fun m : ℕ => (t / r)^m * t^(k+1)) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one
      (div_nonneg tp.le (tp.trans tr).le) ((div_lt_one (tp.trans tr)).mpr tr)).mul_const
        (t^(k+1))
  obtain ⟨M, hM⟩ := eventually_atTop.1 (lim.eventually_lt_const hd)
  apply frequently_atTop.2
  intro J
  obtain ⟨j, n, hj, hn, read⟩ := bound t ht (max J (k+M+1))
  have hJ := le_trans (le_max_left _ _) hj
  have hN := le_trans (le_max_right _ _) hn
  let m := n - (k+1)
  have he : n = k+m+1 := by dsimp [m]; omega
  have hm : M ≤ m := by dsimp [m]; omega
  refine ⟨j, hJ, m, ?_⟩
  rw [he] at read
  refine read.trans (le_add_of_nonneg_of_le (mul_nonneg hq (hc _ _)) ?_)
  have rp := tp.trans tr
  calc
    _ = r^m * ((t / r)^m * t^(k+1)) := by
      rw [div_pow, ← mul_assoc, mul_div_cancel₀ _ (pow_pos rp m).ne',
        show k+m+1 = m+(k+1) by omega, pow_add]
    _ ≤ _ := mul_le_mul_of_nonneg_left (hM m hm).le (pow_pos rp _).le

include hA sym in
/-- A late upper reading exists for each label if and only if the
limiting full step obeys the proposed bound. -/
theorem lateUpper_iff (dense : Dense (Submodule.span ℂ (Set.range v) : Set E))
    (hq : 0 ≤ q)
    (conv : ∀ i n, 0 < n → Tendsto (fun j => reading (B j) (w j i) n)
      atTop (𝓝 (reading A (v i) n))) :
    (∀ i, LateUpper (fun j => reading (B j) (w j i)) q) ↔ ‖A * A‖ ≤ q := by
  constructor
  · intro h
    apply norm_le_of_late_tests A hA B sym v w dense hq conv
    exact fun i k _ => (h i).testsFrom (fun _ _ => sq_nonneg _) hq k
  intro bound i r hr N
  have rp := hq.trans_lt hr
  obtain ⟨C, hC⟩ := decay_of_comparisons A (x := v i) hq
    (fun n _ => all_of_norm A hA bound (v i) n)
  have lim : Tendsto (fun m : ℕ => (q / r)^m * C) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (div_nonneg hq rp.le)
      ((div_lt_one rp).mpr hr)).mul_const C
  obtain ⟨m, hm, small⟩ := ((eventually_ge_atTop N).and (lim.eventually_lt_const rp)).exists
  have lt : reading A (v i) (m+1) < r^(m+1) := calc
    _ ≤ C * q^m := hC m
    _ = r^m * ((q / r)^m * C) := by
      rw [div_pow, ← mul_assoc, mul_div_cancel₀ _ (pow_pos rp m).ne', mul_comm]
    _ < _ := by rw [pow_succ]; exact mul_lt_mul_of_pos_left small (pow_pos rp m)
  obtain ⟨j, hj, stage⟩ := ((eventually_ge_atTop N).and
    ((conv i (m+1) (Nat.succ_pos _)).eventually_lt_const lt)).exists
  exact ⟨j, m+1, hj, hm.trans (Nat.le_succ _), stage.le⟩

end
end Underhand
