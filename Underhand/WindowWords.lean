import Underhand.Arithmetic
import Underhand.Windows

/-!
# Paying for the middle reading in binary

The inputs are three exact curvatures in common units. Their log convexity
comes from the problem. The price is given by its surcharge u/v.
-/

namespace Underhand.Word

variable {p : ℕ}

private theorem base_le {x y z : ℕ} (curve : y^2 ≤ x*z) : y+y ≤ x+z := by
  by_contra! h
  have prod := Nat.mul_lt_mul_of_lt_of_lt h h
  nlinarith [sq_nonneg ((x:ℤ)-z)]

/-- The constant is attained at x = 2y, z = y/2. -/
theorem outside {x y z : ℕ} (curve : y^2 ≤ x*z) (far : y+y ≤ x) :
    y ≤ (x+z-(y+y)) + (x+z-(y+y)) := by
  have convex : (y:ℤ)^2 ≤ x*(z:ℤ) := by exact_mod_cast curve
  have order : (y:ℤ)+y ≤ x := by exact_mod_cast far
  have bound : 5*y ≤ 2*(x+z) := by
    rcases Nat.eq_zero_or_pos x with h | h
    · omega
    have pos : (0:ℤ) < x := by exact_mod_cast h
    have goal : 5*(y:ℤ) ≤ 2*(x+(z:ℤ)) := by
      apply le_of_mul_le_mul_left _ pos
      nlinarith [mul_nonneg (show 0 ≤ 2*(x:ℤ) - y by omega)
        (show 0 ≤ (x:ℤ)-2*y by omega)]
    exact_mod_cast goal
  omega

/-- When the twice-middle word is longest, use the triangle with that
base. Never form the sum of the outside words in the computation. -/
def excess (x y z : Word p) (curve : y.val^2 ≤ x.val*z.val)
    (left : x.val ≤ (twice y).val) (right : z.val ≤ (twice y).val) : Word p :=
  if h : z.val ≤ x.val then detour (twice y) x z left h (base_le curve)
  else detour (twice y) z x right (le_of_not_ge h) (by rw [Nat.add_comm]; exact base_le curve)

theorem excess_val (x y z : Word p) (curve : y.val^2 ≤ x.val*z.val)
    (left : x.val ≤ (twice y).val) (right : z.val ≤ (twice y).val) :
    (excess x y z curve left right).val = x.val+z.val-(y.val+y.val) := by
  unfold excess
  split <;> simp only [detour, twice, sub] <;> simp only [twice] at * <;> omega

/-- Positive denominator and log convexity are supplied as proofs.
The caller's price must satisfy 2u ≤ v for the outside shortcut. -/
def window (x y z u v : Word p) (hv : 0 < v.val) (curve : y.val^2 ≤ x.val*z.val)
    (_budget : u.val+u.val ≤ v.val) : Bool :=
  if h : (twice y).val ≤ x.val ∨ (twice y).val ≤ z.val then true
  else
    let w := excess x y z curve (by omega) (by omega)
    leRatio u v w y hv (by simp only [twice] at h; omega)

theorem window_iff (x y z u v : Word p) (hv : 0 < v.val) (curve : y.val^2 ≤ x.val*z.val)
    (budget : u.val+u.val ≤ v.val) :
    window x y z u v hv curve budget = true ↔
      u.val * y.val ≤ (x.val+z.val-(y.val+y.val)) * v.val := by
  unfold window
  split
  · rename_i h
    have far : y.val ≤ (x.val+z.val-(y.val+y.val)) + (x.val+z.val-(y.val+y.val)) := by
      rcases h with a | a
      · exact outside curve a
      rw [Nat.add_comm x.val]
      exact outside (by rw [Nat.mul_comm]; exact curve) a
    simp only [true_iff]
    exact (Nat.mul_le_mul_left u.val far).trans (by
      rw [Nat.mul_add, Nat.mul_comm u.val, ← Nat.mul_add]
      exact Nat.mul_le_mul_left _ budget)
  · rw [leRatio_iff, excess_val]

/-- The unit is common to the three numbers and otherwise arbitrary.
Only the ratio u/v must fit as a pair. The rate q need not be rational. -/
theorem window_margin (x y z u v : Word p) (hv : 0 < v.val) (curve : y.val^2 ≤ x.val*z.val)
    (budget : u.val+u.val ≤ v.val) {q unit : ℝ} (hq : 0 < q) (hu : 0 < unit)
    (price : (u.val:ℝ)*q = (1-q)^2*v.val) (f : ℕ → ℝ) (i : ℕ)
    (hx : f i = unit*x.val) (hy : f (i+1) = unit*y.val) (hz : f (i+2) = unit*z.val) :
    window x y z u v hv curve budget = true ↔ 0 ≤ margin q f i := by
  rw [window_iff, margin, hx, hy, hz]
  have den : (0:ℝ) < v.val := by exact_mod_cast hv
  have cast : u.val*y.val ≤ (x.val+z.val-(y.val+y.val))*v.val ↔
      (u.val:ℝ)*y.val ≤ ((x.val:ℝ)+z.val-(y.val+y.val))*v.val := by
    rw [← Nat.cast_add, ← Nat.cast_add, ← Nat.cast_sub (base_le curve)]
    norm_cast
  rw [cast, ← mul_le_mul_iff_right₀ (mul_pos hu hq)]
  conv_rhs => rw [← mul_le_mul_iff_right₀ den, mul_zero]
  have eq := congrArg (fun r : ℝ => unit*y.val*r) price
  constructor <;> intro h <;> linarith only [eq, h]

/-- Extract the discrete hypothesis from exact common-unit readings. -/
theorem curve_of_scale (x y z : Word p) {unit : ℝ} (hu : 0 < unit)
    (convex : (unit*y.val)^2 ≤ (unit*x.val)*(unit*z.val)) :
    y.val^2 ≤ x.val * z.val := by
  rw [mul_pow, mul_mul_mul_comm, ← sq] at convex
  exact_mod_cast (le_of_mul_le_mul_left convex (pow_pos hu 2))

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    (A : E →L[ℂ] E) (hA : A.toLinearMap.IsSymmetric) (w : E)

include hA in
theorem curvature_reading (k : ℕ) :
    curvature (reading A w) k = reading A ((A*A - 1) w) k := by
  rw [reading_of_difference A hA]
  unfold difference curvature
  ring

include hA in
/-- On an operator record the geometry follows from symmetry. The three
input words must already give the exact curvatures in the agreed unit. -/
theorem curve_of_reading (i : ℕ)
    (x y z : Word p) {unit : ℝ} (hu : 0 < unit)
    (hx : curvature (reading A w) i = unit*x.val)
    (hy : curvature (reading A w) (i+1) = unit*y.val)
    (hz : curvature (reading A w) (i+2) = unit*z.val) :
    y.val^2 ≤ x.val * z.val := by
  have curve := reading_logConvex A hA ((A*A - 1) w) i
  simp only [← curvature_reading A hA, hx, hy, hz] at curve
  exact curve_of_scale x y z hu curve

include hA in
/-- In the triangle the exact square for the twice-differenced preparation
fits a word. The result uses the original unit. -/
theorem excess_reading (i : ℕ) (x y z : Word p) {unit : ℝ} (hu : 0 < unit)
    (hx : curvature (reading A w) i = unit*x.val)
    (hy : curvature (reading A w) (i+1) = unit*y.val)
    (hz : curvature (reading A w) (i+2) = unit*z.val)
    (left : x.val ≤ (twice y).val) (right : z.val ≤ (twice y).val) :
    unit * (excess x y z (curve_of_reading A hA w i x y z hu hx hy hz) left right).val =
      reading A ((A*A - 1) ((A*A - 1) w)) i := by
  have curve := curve_of_reading A hA w i x y z hu hx hy hz
  rw [excess_val, Nat.cast_sub (base_le curve), ← curvature_reading A hA]
  simp only [curvature, Nat.cast_add]
  rw [← curvature_reading A hA w, ← curvature_reading A hA w,
    ← curvature_reading A hA w, hx, hy, hz]
  ring

end Underhand.Word
