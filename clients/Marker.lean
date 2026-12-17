import Underhand

/-!
# Dating a turn from a live record

Start with a convergent p/b and upper neighbour r/s with br - ps = 1.
The continuation m+u, with 1/2 < u < 1 irrational, gives
p/b + 1/(b (b(m+u)+s)). The next two denominators are bm+s and
bm+s+b. The calculation below starts at this explicit family of slopes
and prescribed dates. The continued-fraction interpretation is separate.
-/

namespace Marker

noncomputable section

/-- The shared time at which we inspect the marker. -/
def cut (N b s : ℕ) := 2*N*b+s

/-- The turn after the next one. -/
def due (b s m : ℕ) := 2*(b*m+s)+b

def period (b s m : ℕ) (u : ℝ) : ℝ := b * (m + u) + s

def count (p b s m : ℕ) (u : ℝ) (n : ℕ) : ℕ :=
  ⌊(p * (n:ℝ) + n / period b s m u) / b⌋₊

variable {N p b s D : ℕ} {u : ℝ}

/-- On a full interval of dates even the cumulative counts coincide. -/
theorem same_count (hb : 0 < b) (p s m : ℕ) (u : ℝ) {n : ℕ}
    (lo : period b s m u ≤ n) (hi : (n:ℝ) < 2 * period b s m u) :
    count p b s m u n = (p*n+1) / b := by
  have nb : 0 < (b:ℝ) := by exact_mod_cast hb
  have rp : 0 < period b s m u := by linarith
  have below := (one_le_div rp).mpr lo
  have above := (div_lt_iff₀ rp).mpr hi
  have L := Nat.div_mul_le_self (p*n+1) b
  have U : p*n+1+1 ≤ (p*n+1)/b * b + b := Nat.lt_div_mul_add hb
  have low : (↑((p*n+1)/b) : ℝ) * b ≤ p * (n:ℝ) + 1 := by exact_mod_cast L
  have high : p * (n:ℝ) + 1 + 1 ≤ (↑((p*n+1)/b) : ℝ) * b + b := by exact_mod_cast U
  apply (Nat.floor_eq_iff (div_nonneg (by positivity) nb.le)).mpr
  rw [le_div_iff₀ nb, div_lt_iff₀ nb]
  constructor <;> linarith

theorem shared (p : ℕ) (hb : D < b) (hu : u < 1)
    (wide : (b:ℝ) + D < 2*b*u) {m n : ℕ} (hm : m < 2*N)
    (start : cut N b s ≤ n) (stop : n ≤ due b s m + D) :
    count p b s m u n = (p*n+1)/b := by
  have bp : 0 < b := by omega
  apply same_count bp
  · unfold period
    have h : (m:ℝ) + 1 ≤ 2*N := by exact_mod_cast (show m+1 ≤ 2*N by omega)
    have st : 2 * (N:ℝ) * b + s ≤ n := by exact_mod_cast start
    linarith only [mul_le_mul_of_nonneg_left (show (m:ℝ)+u ≤ 2*N by linarith)
      (Nat.cast_nonneg b), st]
  · unfold period
    have en : (n:ℝ) ≤ 2*(b*(m:ℝ)+s)+b+D := by exact_mod_cast stop
    linarith

/-- Causality across the cut. Equal states and the same subsequent counts
through t must give the same announcement at t. Absolute time is free.
Earlier outputs can only be consulted through the state. -/
def Causal {M : Type*} (N p b s : ℕ) (u : ℝ) (state : ℕ → M)
    (bell : ℕ → ℕ → Prop) : Prop :=
  ∀ i j, N ≤ i → i < 2*N → N ≤ j → j < 2*N → state i = state j →
    ∀ t, cut N b s ≤ t →
    (∀ n, cut N b s ≤ n → n ≤ t → count p b s i u n = count p b s j u n) →
    (bell i t ↔ bell j t)

/-- The earlier turn is due by the cut. After allowing D ticks for it, the
next bell cannot come before its own turn and must ring within D ticks. -/
def OnTime (N b s D : ℕ) (bell : ℕ → ℕ → Prop) : Prop :=
  ∀ i, N ≤ i → i < 2*N →
    (∃ t, due b s i ≤ t ∧ t ≤ due b s i + D ∧ bell i t) ∧
    (∀ t, cut N b s + D < t → bell i t → due b s i ≤ t)

theorem distinct {M : Type*} (hb : D < b) (hu : u < 1)
    (wide : (b:ℝ) + D < 2*b*u) {state : ℕ → M} {bell : ℕ → ℕ → Prop}
    (causal : Causal N p b s u state bell) (ok : OnTime N b s D bell)
    {i j : ℕ} (hi : N ≤ i) (ij : i < j) (hj : j < 2*N) : state i ≠ state j := by
  intro eq
  obtain ⟨t, past, soon, ring⟩ := (ok i hi (ij.trans hj)).1
  have late : cut N b s + D < t := by
    unfold cut
    unfold due at past
    nlinarith [Nat.mul_le_mul_left b hi]
  have gap : due b s i + D < due b s j := by
    unfold due
    nlinarith [Nat.mul_le_mul_left b (show i+1 ≤ j from ij)]
  have same := causal i j hi (ij.trans hj) (by omega) hj eq t (by omega) fun n hn le =>
    (shared p hb hu wide (ij.trans hj) hn (le.trans soon)).trans
      (shared p hb hu wide hj hn (by omega)).symm
  have early := (ok j (by omega) hj).2 t late (same.mp ring)
  omega

theorem states {M : Type*} [Fintype M] (hb : D < b) (hu : u < 1)
    (wide : (b:ℝ) + D < 2*b*u) {state : ℕ → M} {bell : ℕ → ℕ → Prop}
    (causal : Causal N p b s u state bell) (ok : OnTime N b s D bell) :
    N ≤ Fintype.card M := by
  let f (i : Fin N) := state (N + i.val)
  have inj : Function.Injective f := by
    intro i j h
    unfold f at h
    rcases lt_trichotomy i.val j.val with lt | eq | gt
    · exact (distinct hb hu wide causal ok (by omega) (by omega) (by omega) h).elim
    · exact Fin.ext eq
    · exact (distinct hb hu wide causal ok (by omega) (by omega) (by omega) h.symm).elim
  simpa using Fintype.card_le_of_injective f inj

end
end Marker
