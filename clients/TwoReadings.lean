import Appointments
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Tactic.NormNum

/-! The two named preparations span the space. Testing them separately can miss a slow mode. -/
namespace TwoReadings
noncomputable section

open Underhand
abbrev Plane := EuclideanSpace ℂ (Fin 2)

def pair (a b : ℂ) : Plane := WithLp.toLp 2 ![a, b]

def halfStep : Plane →L[ℂ] Plane :=
  LinearMap.toContinuousLinearMap {
    toFun := fun x => pair (x 0 / 2) (3 * x 1 / 4)
    map_add' := by
      intro x y
      apply PiLp.ext
      intro i
      fin_cases i <;> simp [pair] <;> ring
    map_smul' := by
      intro c x
      apply PiLp.ext
      intro i
      fin_cases i <;> simp [pair] <;> ring
  }

theorem halfStep_apply (x : Plane) : halfStep x = pair (x 0 / 2) (3 * x 1 / 4) := rfl

theorem symmetric : halfStep.toLinearMap.IsSymmetric := by
  intro x y
  norm_num [PiLp.inner_apply, Fin.sum_univ_two, halfStep_apply, pair, RCLike.inner_apply, map_ofNat]
  ring

def plus : Plane := pair 1 1
def minus : Plane := pair 1 (-1)

theorem span_formula (x : Plane) :
    x = ((x 0 + x 1)/2) • plus + ((x 0 - x 1)/2) • minus := by
  apply PiLp.ext
  intro i
  fin_cases i <;> simp [plus, minus, pair] <;> ring

def passes (v : Plane) (n : ℕ) : Prop :=
  reading halfStep v (n+1) ≤ 1/2 * reading halfStep v n

theorem two_pass : passes plus 1 ∧ passes minus 1 := by
  norm_num [passes, reading, pow_succ' halfStep, mul_apply_eq_comp,
    EuclideanSpace.norm_sq_eq, Fin.sum_univ_two, halfStep_apply, plus, minus, pair,
    Complex.sq_norm, Complex.normSq_apply]

theorem difference_fails : ¬ passes (plus - minus) 1 := by
  norm_num [passes, reading, pow_succ' halfStep, mul_apply_eq_comp,
    EuclideanSpace.norm_sq_eq, Fin.sum_univ_two, halfStep_apply, plus, minus, pair,
    Complex.sq_norm, Complex.normSq_apply]

theorem full_bound_fails : 1/2 < ‖halfStep * halfStep‖ := by
  apply lt_of_not_ge
  exact fun h => difference_fails (all_of_norm halfStep symmetric h (plus - minus) 1)

end
end TwoReadings
