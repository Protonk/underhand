import Handoff

/-!
# Two nearby multipliers, two consecutive appointments

In each of the two modes the multiplier complements the other. A common
gain makes the four curvatures integer counts. With rate one half the
first window passes by one count and the second fails by one count.
-/

namespace Sheets
open Underhand

noncomputable section

/-- After truncating (1,t,t²) to (1,t,0), the last two entries alone
exclude every symmetric half-step, however small t is. -/
theorem erased {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    (A : E →L[ℂ] E) (hA : A.toLinearMap.IsSymmetric) (w : E) (i : ℕ)
    {t : ℝ} (ht : 0 < t) (middle : reading A w (i+1) = t) :
    reading A w (i+2) ≠ 0 := by
  intro last
  have h := reading_logConvex A hA w i
  rw [middle, last, mul_zero] at h
  exact (pow_pos ht 2).not_ge h

/-- A pair of origins for the same three-bit residue. The four-step
reflected record consists of one forward power and its reflection. -/
theorem reflected {y : ℝ} (hy : 0 < y) (small : y < 6) :
    ∃ t g : ℝ, 0 < t ∧ t < 1 ∧ 0 < g ∧
      let c := curvature (folded (fun i => g*t^i) 2)
      c 0 = 6 ∧ c 1 = y ∧ c 2 = 6 ∧ margin (1/2) c 0 = 6 - 5*y/4 := by
  have high : 2 < 12/y := (lt_div_iff₀ hy).mpr (by linarith)
  obtain ⟨t, ht, le, eq⟩ := Handoff.unit_root high.le
  have lt : t < 1 := le.lt_of_ne (by
    rintro rfl
    norm_num at eq
    linarith)
  have id : y * (1+t^2) = 12*t := by
    field_simp at eq
    linarith
  let g := y / (2*t*(1-t)^2)
  have den : 0 < 2*t*(1-t)^2 := by
    have : 0 < 1-t := by linarith
    positivity
  refine ⟨t, g, ht, lt, div_pos hy den, ?_⟩
  have paid : g * (2*t*(1-t)^2) = y := div_mul_cancel₀ _ den.ne'
  have outer : g * (1-t)^2 * (1+t^2) = 6 := by
    apply mul_right_cancel₀ ht.ne'
    rw [← paid] at id
    linarith only [id]
  let c := curvature (folded (fun i => g*t^i) 2)
  have a : c 0 = 6 := by norm_num [c, curvature, folded]; linarith only [outer]
  have b : c 1 = y := by norm_num [c, curvature, folded]; linarith only [paid]
  have d : c 2 = 6 := by norm_num [c, curvature, folded]; linarith only [outer]
  refine ⟨a, b, d, ?_⟩
  change 1/2 * (c 0 + c 2) - (1+(1/2)^2) * c 1 = _
  rw [a, b, d]
  ring

/-- The same positive weight on both modes. -/
def record (b g : ℝ) (k : ℕ) : ℝ :=
  g * ((1/2 - b)^k + (1/2 + b)^k)

theorem four {b g r : ℝ} (dist : 4*r*b^2 = 1) (scale : g*(1/4-b^2)^2 = 4*r) :
    let c := curvature (record b g)
    c 2 = 8*r ∧ c 3 = 4*r ∧ c 4 = 2*r+2 ∧ c 5 = r+3 := by
  have shape (k : ℕ) :
      curvature (record b g) (2+k) = 4*r*((1/2-b)^k + (1/2+b)^k) := by
    rw [← scale]
    simp only [curvature, record, pow_add]
    ring
  have a := shape 0
  have b' := shape 1
  have c := shape 2
  have d := shape 3
  norm_num at a b' c d
  dsimp only
  exact ⟨by linarith only [a], by linarith only [b'],
    by linarith only [c, dist], by linarith only [d, dist]⟩

theorem opposite {b g r : ℝ} (dist : 4*r*b^2 = 1) (scale : g*(1/4-b^2)^2 = 4*r) :
    margin (1/2) (curvature (record b g)) 2 = 1 ∧
    margin (1/2) (curvature (record b g)) 3 = -1 := by
  obtain ⟨a, b', c, d⟩ := four dist scale
  norm_num [margin, a, b', c, d]
  constructor <;> ring

/-- A second realization, with the same three multipliers in every run.
A contribution a to the curvature at date 3 needs weight a/(t^3*(1-t)^2).
Use d = 0 for the miss and d = 1 for a true tie. All weights are positive
for those two choices when r ≥ 16. -/
def fixed (r d : ℝ) (k : ℕ) : ℝ :=
  let mode := fun a t : ℝ => a / (t^3*(1-t)^2) * t^k
  mode (4+16*d) (1/4) + mode (4*r-16-32*d) (1/2) + mode (12+16*d) (3/4)

theorem fixed_bill (r d : ℝ) :
    let c := curvature (fixed r d)
    c 3 = 4*r ∧ c 4 = 2*r+2 ∧ c 5 = r+3+2*d ∧ margin (1/2) c 3 = d-1 := by
  norm_num [margin, curvature, fixed]
  all_goals repeat' first | constructor | ring

end

theorem fit {n r : ℕ} (width : r = 2^n) (hr : 4 ≤ r) :
    Fits (n+1) (8*r) ∧ Fits (n+1) (4*r) ∧ Fits (n+1) (2*r+2) ∧ Fits (n+1) (r+3) := by
  have fits (m : ℕ) (h : m < 2*r) : Fits (n+1) m :=
    Fits.small (by rw [pow_succ, ← width]; omega)
  have f := fits r (by omega)
  have g := fits (r+1) (by omega)
  exact ⟨by convert f.twice.twice.twice using 1; omega,
    by convert f.twice.twice using 1; omega,
    by convert g.twice using 1; omega, fits _ (by omega)⟩

/-- Round to a multiple of step, breaking a tie by the even quotient. -/
def nearest (step a : ℕ) : ℕ :=
  let k := a / step
  let t := 2*(a % step)
  if t < step ∨ (t = step ∧ k % 2 = 0) then step*k else step*(k+1)

/-- In doubled bill units the binade [4r,8r) has grid steps 4 and 2 at
p and p+1 bits respectively, where r = 2^(p-1). Both comparisons tie. -/
theorem rounded {r : ℕ} (hr : 4 ≤ r) (div : 4 ∣ r) :
    4*r ≤ 5*r+3 ∧ 5*r+5 < 8*r ∧
    ∀ step : ℕ, step = 4 ∨ step = 2 →
      nearest step (5*r+3) = 5*r+4 ∧ nearest step (5*r+5) = 5*r+4 := by
  obtain ⟨m, rfl⟩ := div
  refine ⟨by omega, by omega, ?_⟩
  rintro step (rfl | rfl) <;> simp only [nearest] <;> split_ifs <;> omega

private def three (n : ℕ) (h : n < 8) : Word 3 := ⟨n, Fits.small h⟩

private def verdict (y : Word 3) (h : y.val^2 ≤ 6*6) : Bool :=
  let e := three 6 (by decide)
  Word.window e y e (three 1 (by decide)) (three 2 (by decide)) (by decide) h (by decide)

#guard (6+6-2*1)%8 == (6+6-2*5)%8
#guard verdict (three 1 (by decide)) (by decide)
#guard !(verdict (three 5 (by decide)) (by decide))

/-- Five-bit run, b = 1/8 and r = 16. -/
private def small (n : ℕ) (h : n < 32) : Word 5 := ⟨n, Fits.small h⟩
private def x := (small 16 (by decide)).twice.twice
private def y := (small 17 (by decide)).twice
private def z := small 19 (by decide)
private def tie := small 21 (by decide)
private def u := small 1 (by decide)
private def v := small 2 (by decide)

#guard Word.window x.twice x y u v (by decide) (by decide) (by decide)
#guard !(Word.window x y z u v (by decide) (by decide) (by decide))
#guard Word.window x y tie u v (by decide) (by decide) (by decide)
#guard !(Word.window z y x u v (by decide) (by decide) (by decide))
#guard (Word.excess x y z (by decide) (by decide) (by decide)).val == 15

-- Large unequal exponents, an equal ratio in two units, a zero numerator,
-- and successive convergents whose cross products need extra bits.
#guard Word.leRatio x u x v (by decide) (by decide) == false
#guard Word.leRatio x.twice v x u (by decide) (by decide)
#guard Word.leRatio (small 0 (by decide)) x u v (by decide) (by decide)
#guard Word.leRatio (small 21 (by decide)) (small 13 (by decide))
  (small 13 (by decide)) (small 8 (by decide)) (by decide) (by decide)

end Sheets
