import Periodic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.IntervalCases

/-!
# Two private endpoints of one legal periodic window

One fixed list of multipliers realizes a whole rectangle. Every record has
the same middle three samples. A deterministic transcript computed before
the final decision must separate every point on the decision boundary.
-/

namespace Handoff

open Underhand Periodic
noncomputable section

def allowed := Set.Icc (-(1:ℝ)/16) (1/16)

/-- The entries of t^(6-k) + t^(k-6) as polynomials in s = t + 1/t. -/
def column (s : ℝ) : ℕ → ℝ
  | 2 => s^4 - 4*s^2 + 2
  | 3 => s^3 - 3*s
  | 4 => s^2 - 2
  | 5 => s
  | 6 => 2
  | _ => 0

def weights (a b : ℝ) : Fin 5 → ℝ :=
  ![10 + a/24 + 151*b/12, 4 - 4*a/24 - 454*b/12, 3 + 6*a/24 + 552*b/12,
    4 - 4*a/24 - 310*b/12, 2 + a/24 + 67*b/12]

def sample (a b : ℝ) (k : ℕ) : ℝ :=
  ∑ i : Fin 5, weights a b i * column (i.val + (2 : ℝ)) k

theorem positive {a b : ℝ} (ha : a ∈ allowed) (hb : b ∈ allowed) (i : Fin 5) :
    7/64 ≤ weights a b i := by
  obtain ⟨ha₁, ha₂⟩ := ha
  obtain ⟨hb₁, hb₂⟩ := hb
  fin_cases i <;> norm_num [weights] <;> linarith

theorem unit_root {s : ℝ} (hs : 2 ≤ s) : ∃ t : ℝ, 0 < t ∧ t ≤ 1 ∧ s = t + 1/t := by
  let f (t : ℝ) := t^2 - s*t + 1
  have cont : Continuous f :=
    ((continuous_id.pow 2).sub (continuous_const.mul continuous_id)).add continuous_const
  have zero : (0:ℝ) ∈ Set.Icc (f 1) (f 0) := by
    constructor <;> unfold f <;> linarith
  obtain ⟨t, ⟨ht, hu⟩, root⟩ := intermediate_value_Icc' zero_le_one cont.continuousOn zero
  unfold f at root
  have hp : 0 < t := ht.lt_of_ne (by rintro rfl; norm_num at root)
  refine ⟨t, hp, hu, ?_⟩
  field_simp
  linarith

theorem column_power {t : ℝ} (ht : 0 < t) {k : ℕ} (lo : 2 ≤ k) (hi : k ≤ 6) :
    column (t + 1/t) k = (t^k + t^(12-k)) / t^6 := by
  interval_cases k <;> norm_num [column] <;> field_simp <;> ring

/-- On dates two through six these are actual positive reflected mixtures
with period twelve. The multipliers precede both choices. -/
theorem realized :
    ∃ t : Fin 5 → ℝ, (∀ i, 0 < t i ∧ t i ≤ 1) ∧
      ∀ a ∈ allowed, ∀ b ∈ allowed, ∃ w : Fin 5 → ℝ, (∀ i, 0 < w i) ∧
        ∀ k : ℕ, 2 ≤ k → k ≤ 6 → sample a b k = folded (modes w t) 10 k := by
  have roots (i : Fin 5) := unit_root (show 2 ≤ i.val + (2:ℝ) from
    le_add_of_nonneg_left (Nat.cast_nonneg _))
  choose t ht hu eq using roots
  refine ⟨t, fun i => ⟨ht i, hu i⟩, fun a ha b hb =>
    ⟨fun i => weights a b i / t i ^ 6, fun i => ?_, fun k lo hi => ?_⟩⟩
  · exact div_pos (lt_of_lt_of_le (by norm_num) (positive ha hb i)) (pow_pos (ht i) _)
  -- The raw record ends at 12, two dates after the last curvature.
  simp only [sample, folded, modes, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  rw [eq i, column_power (ht i) lo hi]
  ring

theorem five_samples (a b : ℝ) :
    sample a b 2 = 5206 + a ∧ sample a b 3 = 1084 ∧ sample a b 4 = 250 ∧
      sample a b 5 = 76 ∧ sample a b 6 = 46 + b := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> norm_num [sample, Fin.sum_univ_succ, weights, column] <;> ring

theorem decision (a b : ℝ) :
    margin (1/5) (curvature (sample a b)) 2 = (a+b)/5 := by
  obtain ⟨e₂, e₃, e₄, e₅, e₆⟩ := five_samples a b
  rw [margin_curvature, e₂, e₃, e₄, e₅, e₆]
  unfold five
  ring

/-- Dido retains b. The rectangle property is automatic for one message from
Alice. It also holds for deterministic interactive protocols with public turns. -/
theorem distinct_transcripts {M : Type*} (log : ℝ → ℝ → M) (reply : M → ℝ → Prop)
    (rectangle : ∀ a ∈ allowed, ∀ b ∈ allowed, ∀ c ∈ allowed, ∀ d ∈ allowed,
      log a b = log c d → log a d = log c d)
    (correct : ∀ a ∈ allowed, ∀ b ∈ allowed,
      reply (log a b) b ↔ 0 ≤ margin (1/5) (curvature (sample a b)) 2) :
    Set.InjOn (fun a => log a (-a)) allowed := by
  have neg (x : ℝ) (hx : x ∈ allowed) : -x ∈ allowed := by
    obtain ⟨hl, hr⟩ := hx
    constructor <;> linarith
  have order (a c : ℝ) (ha : a ∈ allowed) (hc : c ∈ allowed)
      (same : log a (-a) = log c (-c)) : c ≤ a := by
    have ok := correct a ha (-c) (neg c hc)
    have cross := rectangle a ha _ (neg a ha) c hc _ (neg c hc) same
    rw [cross, correct c hc (-c) (neg c hc), decision, decision] at ok
    linarith only [ok.mp (by linarith)]
  intro a ha c hc same
  exact le_antisymm (order c a hc ha same.symm) (order a c ha hc same)

end
end Handoff
