import Mathlib.Data.Nat.ModEq

/-!
# Counting exchanges on a circle

Read a row starting just after a chosen switch. A place is occupied
when its two neighbours disagree. The left endpoint of the row and
the row together determine every setting. A traversal of the cut is
the only exchange which changes that endpoint.
-/

namespace Underhand.Circuit

abbrev Row := List Bool

/-- The first switch is supplied separately. Include the endpoint
again at the end of the list to read a closed circuit. -/
def differences (s : Bool) : Row → Row
  | [] => []
  | t :: u => (s ^^ t) :: differences t u

theorem same_differences (s t : Bool) (u v : Row) :
    differences s u = differences t v ↔ v = u.map (fun b => (s ^^ t) ^^ b) := by
  induction u generalizing s t v with
  | nil => cases v <;> simp [differences]
  | cons a u ih =>
    cases v with
    | nil => simp [differences]
    | cons b v =>
      simp only [differences, List.cons.injEq, List.map_cons, ih]
      cases s <;> cases t <;> cases a <;> cases b <;> simp

/-- Local form of the stage rule, with the predecessor on the left. -/
def update (a b c : Bool) : Bool := if a = c then b else a

theorem change (a b c : Bool) :
    update a b c ≠ b ↔
      ((a ^^ b), (b ^^ c)) = (true, false) ∧
      ((a ^^ update a b c), (update a b c ^^ c)) = (false, true) := by
  decide +revert

def inv : Row → ℕ
  | [] => 0
  | false :: xs => inv xs
  | true :: xs => inv xs + xs.count false

theorem tally (w : Row) : w.count false + w.count true = w.length := by
  induction w with
  | nil => rfl
  | cons a w ih => cases a <;> simp <;> omega

theorem inv_append (u v : Row) :
    inv (u ++ v) = inv u + inv v + u.count true * v.count false := by
  induction u with
  | nil => simp [inv]
  | cons a u ih =>
    cases a <;> simp [inv, ih, Nat.add_mul]
    omega

/-- A legal exchange read from a fixed cut. The rules extend to arbitrary
rows. The clock identities therefore also hold on the even rows obtained
by reading a circle of switches. -/
inductive Move : Bool × Row → Bool × Row → Prop
  | inside (s : Bool) (l r : Row) :
      Move (s, l ++ true :: false :: r) (s, l ++ false :: true :: r)
  | across (s : Bool) (w : Row) :
      Move (s, false :: (w ++ [true])) (!s, true :: (w ++ [false]))

def hand (x : Bool × Row) := inv x.2 + if x.1 then x.2.length else 0

theorem Move.preserved {x y : Bool × Row} (h : Move x y) :
    x.2.length = y.2.length ∧ x.2.count true = y.2.count true := by
  cases h <;> simp

/-- The dissenting clerk's exceptional increase is exactly one turn
more than the ordinary change. -/
theorem Move.account {x y : Bool × Row} (h : Move x y) :
    inv y.2 + 1 = inv x.2 + if x.1 = y.1 then 0 else x.2.length := by
  cases h with
  | inside s l r => simp [inv_append, inv]; omega
  | across s w =>
    have := tally w
    cases s <;> simp [inv, inv_append] <;> omega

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

/-- Count single changes, allowing any order of enabled changes. -/
inductive Walk : ℕ → Bool × Row → Bool × Row → Prop
  | stay (x) : Walk 0 x x
  | next {m x y z} : Move x y → Walk m y z → Walk (m+1) x z

theorem Walk.concat {m x y z} (p : Walk m x y) (h : Move y z) : Walk (m+1) x z := by
  induction p with
  | stay => exact .next h (.stay _)
  | next e _ ih => exact .next e (ih h)

/-- Without an interior exchange the opened row is already sorted. -/
private theorem ordered (u : Row) (h : ∀ l r : Row, u ≠ l ++ true :: false :: r) :
    ∃ a b : ℕ, u = List.replicate a false ++ List.replicate b true := by
  induction u with
  | nil => exact ⟨0, 0, rfl⟩
  | cons p t ih =>
    obtain ⟨a, b, rfl⟩ := ih fun l r e => h (p :: l) r (by rw [e]; rfl)
    cases p with
    | false => exact ⟨a + 1, b, by rw [List.replicate_succ]; rfl⟩
    | true =>
      cases a with
      | zero => exact ⟨0, b + 1, by simp [List.replicate_succ]⟩
      | succ a =>
        exact (h [] (List.replicate a false ++ List.replicate b true)
          (by rw [List.replicate_succ]; rfl)).elim

/-- A legal sequence of m actual changes, none at the chosen door. -/
inductive Quiet : ℕ → Bool × Row → Prop
  | stop (x) : Quiet 0 x
  | next {m x y} : Move x y → x.1 = y.1 → Quiet m y → Quiet (m+1) x

private theorem inv_constant (n : ℕ) (b : Bool) : inv (List.replicate n b) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => cases b <;> simp [List.replicate_succ, inv, ih, List.count_replicate]

/-- Exactly the current inversion count can be spent without changing
the chosen switch. No assumption about fairness of scheduling is needed. -/
theorem quiet_iff (m : ℕ) (x : Bool × Row) : Quiet m x ↔ m ≤ inv x.2 := by
  induction m generalizing x with
  | zero => exact ⟨fun _ => Nat.zero_le _, fun _ => .stop _⟩
  | succ m ih =>
    constructor
    · intro q
      cases q with
      | @next _ x y h e rest =>
        have a := h.account
        rw [if_pos e] at a
        have := (ih y).mp rest
        omega
    · rcases x with ⟨s, u⟩
      intro pos
      by_cases h : ∀ l r : Row, u ≠ l ++ true :: false :: r
      · obtain ⟨a, b, rfl⟩ := ordered u h
        simp [inv_append, inv_constant, List.count_replicate] at pos
      · simp only [not_forall, not_not] at h
        obtain ⟨l, r, rfl⟩ := h
        have a := (Move.inside s l r).account
        apply Quiet.next (.inside s l r) rfl
        apply (ih _).mpr
        simp at a
        dsimp at pos ⊢
        omega

/-- The sole obstruction to proceeding is a constant row of places. -/
theorem live (x : Bool × Row) :
    (∃ y, Move x y) ↔ 0 < x.2.count true ∧ x.2.count true < x.2.length := by
  constructor
  · rintro ⟨y, m⟩
    cases m with
    | inside s l r =>
      have := tally l
      have := tally r
      simp
      omega
    | across s w =>
      have := tally w
      simp
      omega
  · rcases x with ⟨s, u⟩
    intro pos
    by_cases h : ∀ l r : Row, u ≠ l ++ true :: false :: r
    · obtain ⟨a, b, rfl⟩ := ordered u h
      cases a with
      | zero => simp at pos
      | succ a =>
        cases b with
        | zero => simp at pos
        | succ b =>
          rw [List.replicate_succ, List.replicate_succ']
          simp only [List.cons_append, ← List.append_assoc]
          exact ⟨_, .across s _⟩
    · simp only [not_forall, not_not] at h
      obtain ⟨l, r, rfl⟩ := h
      exact ⟨_, .inside s l r⟩

/-- Every finite continuation of a moving row admits another exchange. -/
theorem Walk.more {m x y} (p : Walk m x y) (h : ∃ z, Move x z) : ∃ z, Move y z := by
  induction p with
  | stay => exact h
  | next e _ ih =>
    apply ih
    rw [live, ← e.preserved.1, ← e.preserved.2]
    exact (live _).mp h

/-- With an occupation on the left and a vacancy on the right, pass once
across each intervening switch. The interior is restored in the process. -/
theorem pass (s : Bool) (l w : Row) :
    Walk (w.length+1) (s, l ++ true :: (w ++ [false])) (s, l ++ false :: (w ++ [true])) := by
  induction w generalizing l with
  | nil => exact .next (.inside s l []) (.stay _)
  | cons a w ih =>
    cases a
    · apply Walk.next (.inside s l (w ++ [false]))
      simpa using ih (l ++ [false])
    · apply Walk.concat _ (.inside s l (w ++ [true]))
      simpa using ih (l ++ [true])

/-- With the cut between a vacancy and an occupation, one passage at
each switch restores the row and complements the setting at the cut. -/
theorem turn (s : Bool) (w : Row) :
    Walk (w.length+2) (s, true :: (w ++ [false])) (!s, true :: (w ++ [false])) :=
  (pass s [] w).concat (.across s w)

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
