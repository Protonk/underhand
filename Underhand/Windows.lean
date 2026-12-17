import Underhand.Differences

/-!
# A comparison that survives reversal of a five-reading window

A window beginning at n has a reflected start m. The last legal start is
K = n + m. The last curvature is at K + 2. One agreement at the two starts
suffices. The two distances must escape together.
-/

namespace Underhand

open Filter Topology
open scoped InnerProductSpace
noncomputable section

/-- At price q the two outside curvatures pay for the middle one. -/
def margin (q : ℝ) (x : ℕ → ℝ) (i : ℕ) : ℝ :=
  q * (x i + x (i+2)) - (1 + q^2) * x (i+1)

/-- Three successive samples cancel a common offset and linear drift. -/
def curvature (c : ℕ → ℝ) (i : ℕ) : ℝ := c i - 2 * c (i+1) + c (i+2)

/-- The signed test on five raw numbers, in chronological or reversed order. -/
def five (q a b c d e : ℝ) : ℝ :=
  q * ((a - 2*b + c) + (c - 2*d + e)) - (1 + q^2) * (b - 2*c + d)

theorem margin_curvature (q : ℝ) (c : ℕ → ℝ) (i : ℕ) :
    margin q (curvature c) i = five q (c i) (c (i+1)) (c (i+2)) (c (i+3)) (c (i+4)) :=
  rfl

theorem five_reverse (q a b c d e : ℝ) : five q e d c b a = five q a b c d e := by
  unfold five
  ring

theorem five_calibration (q g u v a b c d e : ℝ) :
    five q (g*a+u) (g*b+u+v) (g*c+u+2*v) (g*d+u+3*v) (g*e+u+4*v) =
      g * five q a b c d e := by
  unfold five
  ring

/-- Only dates through K + 2 are used on the time circle of length K + 4. -/
def folded (x : ℕ → ℝ) (K i : ℕ) : ℝ := x i + x (K+2-i)

theorem margin_folded (q : ℝ) (x : ℕ → ℝ) (n m : ℕ) :
    margin q (folded x (n+m)) n = margin q x n + margin q x m := by
  simp only [margin, folded, show n+m+2-n = m+2 by omega,
    show n+m+2-(n+1) = m+1 by omega, show n+m+2-(n+2) = m by omega]
  ring

/-- The forward part of a reflected record at one price. -/
structure Forward (q : ℝ) (x : ℕ → ℝ) : Prop where
  nonneg : ∀ i, 0 ≤ x i
  decreasing : Antitone x
  step : ∀ i, margin q x (i+1) ≤ q * margin q x i

variable {q ε : ℝ} {x : ℕ → ℝ}

/-- Each forward component may include the multiplier zero at date zero. -/
theorem forward_mixture {I : Type*} [Fintype I] (w t : I → ℝ)
    (hw : ∀ a, 0 ≤ w a) (ht : ∀ a, 0 ≤ t a) (hu : ∀ a, t a ≤ 1)
    (hq : 0 ≤ q) (huq : q ≤ 1) :
    Forward q (fun i => ∑ a, w a * t a ^ i) := by
  refine ⟨fun i => Finset.sum_nonneg fun a _ => mul_nonneg (hw a) (pow_nonneg (ht a) i),
    antitone_nat_of_succ_le fun i => Finset.sum_le_sum fun a _ => ?_, fun i => ?_⟩
  · rw [pow_succ]
    exact mul_le_mul_of_nonneg_left (mul_le_of_le_one_right
      (pow_nonneg (ht a) _) (hu a)) (hw a)
  simp only [margin, ← Finset.sum_add_distrib, Finset.mul_sum, ← Finset.sum_sub_distrib]
  refine Finset.sum_le_sum fun a _ => sub_nonneg.mp ?_
  -- For one mode the surplus is w t^i (q-t)^2 (1-qt).
  have h := mul_nonneg (mul_nonneg (mul_nonneg (hw a) (pow_nonneg (ht a) i))
    (sq_nonneg (q - t a))) (sub_nonneg.mpr ((mul_le_of_le_one_right hq (hu a)).trans huq))
  simp only [pow_succ]
  linarith only [h]

theorem Forward.transport (hx : Forward q x) (hq : 0 ≤ q) (i d : ℕ) :
    margin q x (i+d) ≤ q^d * margin q x i := by
  induction d with
  | zero => simp
  | succ d ih =>
    rw [pow_succ', mul_assoc]
    exact (hx.step _).trans (mul_le_mul_of_nonneg_left ih hq)

theorem Forward.prefix (hx : Forward q x) (hq : 0 < q) (hu : q ≤ 1)
    {n m : ℕ} (order : n ≤ m) (he : 0 ≤ ε)
    (pass : -(q^n * ε) ≤ margin q (folded x (n+m)) n)
    {i : ℕ} (hi : i ≤ n) : -ε ≤ margin q x i := by
  rw [margin_folded] at pass
  have back : -(q^n * ε) ≤ margin q x n := by
    rcases le_total (margin q x n) 0 with hn | hn
    · have later := hx.transport hq.le n (m-n)
      rw [Nat.add_sub_of_le order] at later
      exact pass.trans (add_le_of_nonpos_right (later.trans
        (mul_nonpos_of_nonneg_of_nonpos (pow_nonneg hq.le _) hn)))
    exact (neg_nonpos.mpr (mul_nonneg (pow_nonneg hq.le _) he)).trans hn
  have earlier := hx.transport hq.le i (n-i)
  rw [Nat.add_sub_of_le hi] at earlier
  apply le_of_mul_le_mul_left _ (pow_pos hq (n-i))
  rw [mul_neg]
  apply le_trans _ (back.trans earlier)
  exact neg_le_neg (mul_le_mul_of_nonneg_right (pow_le_pow_of_le_one hq.le hu
    (Nat.sub_le n i)) he)

private theorem telescope (hq : 0 ≤ q) (hu : q ≤ 1) (he : 0 ≤ ε) (k d : ℕ)
    (ok : ∀ i, i < k+d → -ε ≤ margin q x i) :
    x (k+d) - q * x (k+d+1) ≤ q^d * (x k - q * x (k+1)) + d * ε := by
  induction d with
  | zero => simp
  | succ d ih =>
    have h := ok (k+d) (by omega)
    unfold margin at h
    have b := mul_le_mul_of_nonneg_left (ih fun i hi => ok i (by omega)) hq
    have err := mul_le_of_le_one_left (mul_nonneg (Nat.cast_nonneg d) he) hu
    rw [pow_succ', Nat.cast_succ, ← Nat.add_assoc]
    linarith only [h, b, err]

/-- A single coordinated comparison gives a finite bound on every earlier
folded reading. Here n is the nearer start and k+d ≤ n. -/
theorem Forward.earlier (hx : Forward q x) (hq : 0 < q) (hu : q ≤ 1)
    {n m : ℕ} (order : n ≤ m) (he : 0 ≤ ε)
    (pass : -(q^n * ε) ≤ margin q (folded x (n+m)) n)
    {k d : ℕ} (early : k+d ≤ n) :
    (1-q) * folded x (n+m) (k+d) ≤ 2 * (q^d * folded x (n+m) k + d * ε) := by
  have z := telescope hq.le hu he k d
    (fun _ hi => hx.prefix hq hu order he pass (hi.le.trans early))
  have far := hx.decreasing (show k+d ≤ n+m+2-(k+d) by omega)
  have drop := mul_le_mul_of_nonneg_left (hx.decreasing (Nat.le_succ (k+d))) hq.le
  have begin_le : x k - q * x (k+1) ≤ folded x (n+m) k :=
    (sub_le_self _ (mul_nonneg hq.le (hx.nonneg _))).trans (le_add_of_nonneg_right (hx.nonneg _))
  have first := mul_le_mul_of_nonneg_left begin_le (pow_nonneg hq.le d)
  have end_le : folded x (n+m) (k+d) ≤ 2 * x (k+d) := by
    unfold folded
    linarith only [far]
  linarith only [z, drop, first, mul_le_mul_of_nonneg_left end_le (sub_nonneg.mpr hu)]

/-- The fixed-date limits are for the sums. Only successful stages require
the forward inequalities and the comparison. The allowed shortfall is
scaled by the distance to the nearer end. -/
def WindowTests (q : ℝ) (s : ℕ → ℝ) : Prop :=
  ∃ (K : ℕ → ℕ) (u : ℕ → ℕ → ℝ) (err : ℕ → ℝ),
    (∀ k, 0 < k → Tendsto (fun j => folded (u j) (K j) k) atTop (𝓝 (s k))) ∧
    Tendsto err atTop (𝓝 0) ∧
    ∀ D : ℕ, ∃ᶠ j in atTop, Forward q (u j) ∧ 0 ≤ err j ∧
      ∃ n m, D ≤ n ∧ n ≤ m ∧ K j = n+m ∧
        -(q^n * err j) ≤ margin q (folded (u j) (K j)) n

theorem WindowTests.decay {s : ℕ → ℝ} (tests : WindowTests q s)
    (hq : 0 < q) (hu : q < 1) (d : ℕ) :
    s (d+1) ≤ (2 * s 1 / (1-q)) * q^d := by
  obtain ⟨K, u, err, conv, small, tests⟩ := tests
  have bound : (1-q) * s (1+d) ≤ 2 * (q^d * s 1 + (d : ℝ) * 0) := by
    apply le_of_tendsto_of_tendsto_of_frequently
      ((conv (1+d) (by omega)).const_mul (1-q))
      ((((conv 1 (by decide)).const_mul (q^d)).add (small.const_mul (d : ℝ))).const_mul 2)
    apply (tests (1+d)).mono
    rintro j ⟨hx, he, n, m, hn, hnm, len, pass⟩
    rw [len] at pass ⊢
    exact hx.earlier hq hu.le hnm he pass hn
  rw [div_mul_eq_mul_div, le_div_iff₀ (sub_pos.mpr hu), Nat.add_comm d 1]
  linarith only [bound]

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]
    (A : E →L[ℂ] E) (hA : A.toLinearMap.IsSymmetric)
    {D : Set E} (dense : Dense (Submodule.span ℂ D : Set E))

include hA dense in
/-- A common majorant can serve both members of an adjoint pair. Only
the folded readings have to converge. No contractivity bound is assumed
for the limiting transfer. -/
theorem bound_of_windows (hq : 0 < q) (hu : q < 1)
    (tests : ∀ v ∈ D, ∃ s, WindowTests q s ∧ ∀ k, 0 < k → secondDifference A v k ≤ s k)
    (v : E) (off : ∀ y : E, (A * A) y = y → ⟪y, v⟫_ℂ = 0) :
    ‖(A * A) v‖ ≤ q * ‖v‖ := by
  apply bound_off_fixed_space A hA dense hq.le _ v off
  intro w hw
  obtain ⟨s, ok, major⟩ := tests w hw
  refine ⟨2 * s 1 / (1-q), fun d => ?_⟩
  rw [reading_of_difference A hA]
  exact (major (d+1) (Nat.succ_pos _)).trans (ok.decay hq hu d)

include hA dense in
/-- The tested prices can approach the target from above. The stages and
dates may depend on both the preparation and the price. -/
theorem bound_of_relaxed_windows (hq : 0 ≤ q) (hu : q < 1)
    (tests : ∀ r, q < r → r < 1 → ∀ v ∈ D,
      ∃ s, WindowTests r s ∧ ∀ k, 0 < k → secondDifference A v k ≤ s k)
    (v : E) (off : ∀ y : E, (A * A) y = y → ⟪y, v⟫_ℂ = 0) :
    ‖(A * A) v‖ ≤ q * ‖v‖ := by
  have lim : Tendsto (fun r : ℝ => r * ‖v‖) (𝓝[>] q) (𝓝 (q * ‖v‖)) :=
    (tendsto_nhdsWithin_of_tendsto_nhds tendsto_id).mul_const _
  apply ge_of_tendsto lim
  filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (gt_mem_nhds hu)] with r hr hr'
  exact bound_of_windows A hA dense (hq.trans_lt hr) hr' (tests r hr hr') v off

end
end Underhand
