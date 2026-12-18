import Underhand.Finite.Observation
import Std

/-!
# The last place, §12a

One integer unit is one unit of the last place. A proposal is rational.
Both schedules use the same write rule.
-/

namespace Underhand.LastPlace

def proposal (centre other : Int) : Rat :=
  centre + (24/25 : Rat) * ((other : Rat) - centre)

/-- Truncate the proposed change towards zero. -/
def write (old : Int) (target : Rat) : Int :=
  let change := target - old
  old + change.num.tdiv change.den

/-- With the old entry erased, the comparison bit selects the endpoint. -/
def withBit (above : Bool) (target : Rat) : Int :=
  if above then target.ceil else target.floor

/-- In a simultaneous sweep the second clerk reads the old x. -/
def sweep (simultaneous : Bool) (centre : Int) (pair : Int × Int) : Int × Int :=
  let (x,y) := pair
  let u := write x (proposal centre y)
  (u, write y (proposal centre (if simultaneous then x else u)))

/-- Both clerks can be handed the very same exact proposal. -/
theorem proposal_alone :
    ¬ ∃ f, Observation.Answers (fun _ : Int => proposal 2500 2490)
      (fun x => write x (proposal 2500 2490)) f := by
  exact Observation.conflict (h := 2510) (k := 2490) rfl (by decide +kernel)

end Underhand.LastPlace
