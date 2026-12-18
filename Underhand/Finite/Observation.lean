/-!
# A question asked of a record

Choose the histories first. Two histories can give the same record even
when an experimenter has different answers to the question about them.
-/

namespace Underhand.Observation

variable {H R A : Type}

/-- The answerer receives only the record. A proof can use the history. -/
def Answers (record : H → R) (question : H → A) (answer : R → A) : Prop :=
  ∀ h, answer (record h) = question h

theorem conflict {record : H → R} {question : H → A} {h k : H}
    (same : record h = record k) (different : question h ≠ question k) :
    ¬ ∃ answer, Answers record question answer := by
  rintro ⟨f, hf⟩
  exact different ((hf h).symm.trans ((congrArg f same).trans (hf k)))

/-- Keep all the possible explanations in a supplied list, including ties. -/
def compatible [DecidableEq R] (record : H → R) (histories : List H) (r : R) : List H :=
  histories.filter fun h => record h = r

theorem mem_compatible [DecidableEq R] (record : H → R) (histories : List H)
    (r : R) (h : H) :
    h ∈ compatible record histories r ↔ h ∈ histories ∧ record h = r := by
  simp [compatible]

end Underhand.Observation
