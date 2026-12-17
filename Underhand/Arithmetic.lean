import Mathlib.Data.Nat.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Exact steps on binary words

Numbers here are nonnegative multiples of a common unit. Width counts
significant bits. The unit, exponent range and control state are separate.
Lean evaluates natural numbers. The types certify representability of the
arithmetic writes, without claiming a space bound for the Lean evaluator.
-/

namespace Underhand

/-- A natural count on some binary grid with fewer than 2^p steps. -/
def Fits (p x : ℕ) : Prop :=
  ∃ e : ℕ, 2^e ∣ x ∧ x < 2^p * 2^e

namespace Fits

variable {p x y z : ℕ}

theorem small (h : x < 2^p) : Fits p x := ⟨0, by simp, by simpa⟩

theorem twice (hx : Fits p x) : Fits p (x+x) := by
  obtain ⟨e, ha, hb⟩ := hx
  refine ⟨e+1, ?_, ?_⟩
  · rw [pow_succ, ← mul_two]
    exact Nat.mul_dvd_mul_right ha 2
  · rw [pow_succ, ← mul_assoc]
    omega

/-- The smaller grid divides z and one of the inputs bounds its size. -/
theorem on_grid (hx : Fits p x) (hy : Fits p y) (lx : z ≤ x) (ly : z ≤ y)
    (common : ∀ k : ℕ, k ∣ x → k ∣ y → k ∣ z) : Fits p z := by
  obtain ⟨e, ex, bx⟩ := hx
  obtain ⟨f, fy, by'⟩ := hy
  rcases le_total e f with h | h
  · exact ⟨e, common _ ex ((pow_dvd_pow 2 h).trans fy), lx.trans_lt bx⟩
  · exact ⟨f, common _ ((pow_dvd_pow 2 h).trans ex) fy, ly.trans_lt by'⟩

/-- The nonnegative case of exact close subtraction. -/
theorem sub (hx : Fits p x) (hy : Fits p y) (near : x ≤ y+y) : Fits p (x-y) :=
  on_grid hx hy (Nat.sub_le ..) (by omega) (fun _ => Nat.dvd_sub)

/-- No bound on the quotient is required. -/
theorem remainder (hx : Fits p x) (hy : Fits p y) : Fits p (x%y) := by
  rcases Nat.eq_zero_or_pos y with zero | pos
  · simpa [zero] using hx
  exact on_grid hx hy (Nat.mod_le ..) (Nat.mod_lt x pos).le
    (fun _ h k => (Nat.dvd_mod_iff k).mpr h)

/-- The third length pays for the difference of the first two. -/
theorem triangle (hx : Fits p x) (hy : Fits p y)
    (smallest : z ≤ y) (valid : x ≤ y+z) : Fits p (x-y) :=
  hx.sub hy (by omega)

/-- Any small common-grid result fits, even when two of the input grids
would give too little information to justify the last subtraction. -/
theorem on_three {w : ℕ} (hx : Fits p x) (hy : Fits p y) (hz : Fits p z)
    (lx : w ≤ x) (ly : w ≤ y) (lz : w ≤ z)
    (common : ∀ k : ℕ, k ∣ x → k ∣ y → k ∣ z → k ∣ w) : Fits p w := by
  obtain ⟨e, ex, bx⟩ := hx
  obtain ⟨f, fy, by'⟩ := hy
  obtain ⟨g, gz, bz⟩ := hz
  let i := min e (min f g)
  refine ⟨i, common _ ((pow_dvd_pow 2 (show i ≤ e by omega)).trans ex)
    ((pow_dvd_pow 2 (show i ≤ f by omega)).trans fy)
    ((pow_dvd_pow 2 (show i ≤ g by omega)).trans gz), ?_⟩
  have least : i = e ∨ i = f ∨ i = g := by omega
  rcases least with h|h|h <;> rw [h] <;> omega

end Fits

/-- A represented count. Each ratio may use its own common unit. -/
abbrev Word (p : ℕ) := {x : ℕ // Fits p x}

namespace Word

variable {p : ℕ}

def twice (x : Word p) : Word p := ⟨x.val+x.val, x.property.twice⟩

def sub (x y : Word p) (_order : y.val ≤ x.val) (near : x.val ≤ (twice y).val) :
    Word p :=
  ⟨x.val-y.val, x.property.sub y.property near⟩

/-- The excess paid for going by the third point, in the original unit.
Equivalently the marginal half-perimeter, in half units. -/
def detour (a b c : Word p) (ab : b.val ≤ a.val) (bc : c.val ≤ b.val)
    (tri : a.val ≤ b.val+c.val) : Word p :=
  let gap := sub a b ab (by simp only [twice]; omega)
  ⟨c.val - gap.val, by
    simp only [gap, sub]
    apply Fits.on_three a.property b.property c.property <;> try omega
    exact fun _ da db dc => Nat.dvd_sub dc (Nat.dvd_sub da db)⟩

theorem detour_balance (a b c : Word p) (ab : b.val ≤ a.val) (bc : c.val ≤ b.val)
    (tri : a.val ≤ b.val+c.val) :
    (detour a b c ab bc tri).val + a.val = b.val+c.val := by
  simp only [detour, sub]
  omega

/-- The two enlarged divisors still stand in the original proportion.
At least one dividend is less than twice its enlarged divisor. -/
private structure Block (a b c d : Word p) where
  x : Word p
  y : Word p
  hx : 0 < x.val
  hy : 0 < y.val
  left : x.val ≤ a.val
  right : y.val ≤ c.val
  stop : a.val < (twice x).val ∨ c.val < (twice y).val
  balance : x.val * d.val = y.val * b.val

/-- Double both divisors together. The product comparison is only in the proof. -/
private def align (a b c d : Word p) (hb : 0 < b.val) (hd : 0 < d.val)
    (left : b.val ≤ a.val) (right : d.val ≤ c.val) : Block a b c d :=
  if h : (twice b).val ≤ a.val ∧ (twice d).val ≤ c.val then
    let z := align a (twice b) c (twice d) (by simp [twice]; omega)
      (by simp [twice]; omega) h.1 h.2
    ⟨z.x, z.y, z.hx, z.hy, z.left, z.right, z.stop, by
      have same := z.balance
      simp only [twice, Nat.mul_add] at same
      omega⟩
  else
    ⟨b, d, hb, hd, left, right, by omega, Nat.mul_comm ..⟩
termination_by a.val - b.val
decreasing_by simp only [twice] at *; omega

/-- Compare a/b with c/d. When both quotients are below one, invert and
exchange. Otherwise remove a common leading power of two or decide now.
Only word comparisons, doubling, exact subtraction and branching execute. -/
private def compareRatios (a b c d : Word p) (hb : 0 < b.val) (hd : 0 < d.val) :
    Decidable (a.val * d.val ≤ c.val * b.val) :=
  if ha : a.val = 0 then isTrue (by simp [ha])
  else if hc : c.val = 0 then isFalse (by simp [hc, ha, hd.ne'])
  else if left : a.val < b.val then
    if right : c.val < d.val then
      match compareRatios d c b a (Nat.pos_of_ne_zero hc) (Nat.pos_of_ne_zero ha) with
      | isTrue yes => isTrue (by rwa [Nat.mul_comm a.val, Nat.mul_comm c.val])
      | isFalse no => isFalse (by rwa [Nat.mul_comm a.val, Nat.mul_comm c.val])
    else isTrue (by nlinarith)
  else if right : c.val < d.val then isFalse (by nlinarith)
  else
    let z := align a b c d hb hd (by omega) (by omega)
    if h : a.val < (twice z.x).val then
      if k : c.val < (twice z.y).val then
        let l := sub a z.x z.left h.le
        let r := sub c z.y z.right k.le
        have same : l.val * d.val ≤ r.val * b.val ↔ a.val * d.val ≤ c.val * b.val := by
          have eq := z.balance
          have ea : l.val + z.x.val = a.val := Nat.sub_add_cancel z.left
          have ec : r.val + z.y.val = c.val := Nat.sub_add_cancel z.right
          rw [← ea, ← ec, Nat.add_mul, Nat.add_mul, eq]
          omega
        match compareRatios l b r d hb hd with
        | isTrue yes => isTrue (same.mp yes)
        | isFalse no => isFalse (mt same.mpr no)
      else isTrue (by
        have eq := z.balance
        simp only [twice] at h k
        nlinarith)
    else isFalse (by
      have k := z.stop.resolve_left h
      have eq := z.balance
      simp only [twice] at h k
      nlinarith)
termination_by 2 * (a.val+b.val+c.val+d.val) + if a.val < b.val then 1 else 0
decreasing_by
  · split_ifs <;> omega
  · have h₁ := z.hx
    have h₂ := z.left
    change 2 * ((a.val-z.x.val)+b.val+(c.val-z.y.val)+d.val) +
      (if a.val-z.x.val < b.val then 1 else 0) < _
    split_ifs <;> omega

def leRatio (a b c d : Word p) (hb : 0 < b.val) (hd : 0 < d.val) : Bool :=
  @decide _ (compareRatios a b c d hb hd)

theorem leRatio_iff (a b c d : Word p) (hb : 0 < b.val) (hd : 0 < d.val) :
    leRatio a b c d hb hd = true ↔ a.val * d.val ≤ c.val * b.val :=
  @decide_eq_true_iff _ (compareRatios a b c d hb hd)

end Word
end Underhand
