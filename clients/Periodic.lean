import Underhand

/-!
# An exact sign from a periodic record

Use a finite positive sum of forward powers and its reflection. A constant
background is allowed by taking a multiplier equal to one. No division by
a multiplier, slope or curvature is required.
-/

namespace Periodic

open Underhand Filter Topology

noncomputable section

/-- A forward sum before reflection. -/
def modes {I : Type*} [Fintype I] (w t : I → ℝ) (k : ℕ) : ℝ :=
  ∑ a, w a * t a ^ k

theorem curvature_modes {I : Type*} [Fintype I] (w t : I → ℝ) :
    curvature (modes w t) = modes (fun a => w a * (1 - t a)^2) t := by
  funext k
  simp only [curvature, modes, Finset.mul_sum, ← Finset.sum_sub_distrib,
    ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro a _
  rw [pow_add, pow_succ]
  ring

theorem curvature_folded (x : ℕ → ℝ) {K i : ℕ} (hi : i ≤ K+2) :
    curvature (folded x (K+2)) i = folded (curvature x) K i := by
  simp only [curvature, folded, show K+2+2-i = K+2-i+2 by omega,
    show K+2+2-(i+1) = K+2-i+1 by omega, show K+2+2-(i+2) = K+2-i by omega]
  ring

/-- A pair must be added at the same start if one uses the sign of the sum. -/
theorem margin_add (q : ℝ) (f g : ℕ → ℝ) (i : ℕ) :
    margin q (curvature (fun k => f k + g k)) i =
      margin q (curvature f) i + margin q (curvature g) i := by
  unfold margin curvature
  ring

theorem margin_at_start (q : ℝ) (x : ℕ → ℝ) (n m : ℕ) :
    margin q (curvature (folded x (n+m+2))) n =
      margin q (curvature x) n + margin q (curvature x) m := by
  rw [← margin_folded]
  unfold margin
  rw [curvature_folded x (K := n+m) (i := n) (by omega),
    curvature_folded x (K := n+m) (i := n+2) (by omega),
    curvature_folded x (K := n+m) (i := n+1) (by omega)]

/-- One certified bit per successful window. The proof of fixed-date
convergence and the choice of successful windows are separate inputs. -/
theorem tests_of_periodic {I : ℕ → Type*} [∀ j, Fintype (I j)]
    (w t : ∀ j, I j → ℝ) (K : ℕ → ℕ)
    (hw : ∀ j a, 0 ≤ w j a) (ht : ∀ j a, 0 ≤ t j a) (hu : ∀ j a, t j a ≤ 1)
    {q : ℝ} (hq : 0 < q) (huq : q < 1) (large : Tendsto K atTop atTop)
    {s : ℕ → ℝ}
    (conv : ∀ k, 0 < k → Tendsto
      (fun j => curvature (folded (modes (w j) (t j)) (K j + 2)) k) atTop (𝓝 (s k)))
    (ok : ∀ D : ℕ, ∃ᶠ j in atTop, ∃ n m, D ≤ n ∧ D ≤ m ∧ K j = n+m ∧
      0 ≤ margin q (curvature (folded (modes (w j) (t j)) (K j + 2))) n) :
    WindowTests q s := by
  refine ⟨K, fun j => curvature (modes (w j) (t j)), fun _ => 0, ?_,
    tendsto_const_nhds, fun D => (ok D).mono ?_⟩
  · intro k hk
    apply (conv k hk).congr'
    filter_upwards [large.eventually (eventually_ge_atTop k)] with j hj
    exact curvature_folded _ (by omega)
  rintro j ⟨n, m, hn, hm, len, pass⟩
  refine ⟨?_, le_rfl, ?_⟩
  · simp only [curvature_modes]
    exact forward_mixture _ _ (fun a => mul_nonneg (hw j a) (sq_nonneg _))
      (ht j) (hu j) hq.le huq.le
  rw [len, margin_at_start] at pass
  rcases le_total n m with order | order
  · refine ⟨n, m, hn, order, len, ?_⟩
    rwa [len, margin_folded, mul_zero, neg_zero]
  · rw [Nat.add_comm] at len
    refine ⟨m, n, hm, order, len, ?_⟩
    rwa [len, margin_folded, mul_zero, neg_zero, add_comm]

end
end Periodic
