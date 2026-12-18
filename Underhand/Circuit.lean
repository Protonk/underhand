import Underhand.Finite.Join
import Mathlib.Data.Nat.ModEq

namespace Underhand.Circuit

theorem Move.short_tick {x y : Bool × Row} (h : Move x y) :
    inv y.2 + 1 ≡ inv x.2 [MOD x.2.length] := by
  rw [h.account]
  split <;> simp [Nat.ModEq, Nat.add_mod_right]

theorem Move.long_tick {x y : Bool × Row} (h : Move x y) :
    hand y + 1 ≡ hand x [MOD x.2.length + x.2.length] := by
  have hi := h.account
  have hl := h.preserved.1
  have hcases : hand y + 1 = hand x ∨ hand y + 1 = hand x + (x.2.length + x.2.length) := by
    unfold hand
    cases hx : x.1 <;> cases hy : y.1 <;> simp [hx, hy] at hi ⊢ <;> omega
  rcases hcases with e | e
  · rw [e]
  · rw [e]
    exact Nat.add_mod_right ..

/-- Moving the cut one switch advances the reading by the total number
of occupied places, even if the two switches disagree. -/
theorem shift (s a : Bool) (w : Row) :
    hand (s ^^ a, w ++ [a]) ≡ hand (s, a :: w) + (a :: w).count true
      [MOD (w.length + 1) + (w.length + 1)] := by
  have ht := tally w
  let z := hand (s, a :: w) + (a :: w).count true
  let z' := hand (s ^^ a, w ++ [a])
  have h : z = z' ∨ z = z' + ((w.length + 1) + (w.length + 1)) := by
    cases s <;> cases a <;> simp [z, z', hand, inv_append, inv] <;> omega
  change z' ≡ z [MOD _]
  rcases h with e | e
  · rw [e]
  · rw [e]
    exact (Nat.add_mod_right ..).symm

/-- A reading for every configuration of a given length and weight.
No restrictions on the clock's implementation. -/
def Ticks (n k d : ℕ) (f : Bool × Row → ℕ) : Prop :=
  ∀ {x y}, Move x y → x.2.length = n → x.2.count true = k →
    f y + 1 ≡ f x [MOD d]

theorem Ticks.walk {n k d m f x y} (hf : Ticks n k d f)
    (p : Walk m x y) (len : x.2.length = n) (wt : x.2.count true = k) :
    f y + m ≡ f x [MOD d] := by
  induction p with
  | stay => simp [Nat.ModEq]
  | next h _ ih =>
    have t := ih (h.preserved.1.symm.trans len) (h.preserved.2.symm.trans wt)
    rw [← Nat.add_assoc]
    exact (t.add_right 1).trans (hf h len wt)

/-- A witness row with one occupation and one vacancy flanking an
arbitrary interior. Thus every mixed sector is covered. -/
theorem short_bound (w : Row) {d : ℕ} {f : Row → ℕ}
    (h : Ticks (w.length+2) (w.count true+1) d (fun x => f x.2)) :
    d ∣ w.length + 2 := by
  have t := h.walk (turn false w) (by simp) (by simp)
  simpa using t

theorem long_bound (w : Row) {d : ℕ} {f : Bool × Row → ℕ}
    (h : Ticks (w.length+2) (w.count true+1) d f) :
    d ∣ (w.length + 2) + (w.length + 2) := by
  have t := h.walk (turn false w) (by simp) (by simp)
  have u := h.walk (turn true w) (by simp) (by simp)
  have r := (u.add_right (w.length+2)).trans t
  rw [Nat.add_assoc] at r
  simpa using r

end Underhand.Circuit
