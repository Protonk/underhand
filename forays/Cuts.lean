import Underhand.Finite.Join
open Underhand.Circuit

def digits (w : Row) := String.ofList (w.map fun b => if b then '1' else '0')
def left := atB true
def right := atB false

-- The two rows of §15. Close the switches, then read the places.
def showJoin (pieces : List Row) := do
  let w ← join pieces
  return (digits w, digits (places w), (moves w).map Prod.fst)

#eval showJoin [left, left]
#eval showJoin [left, right]

-- Admit a third piece. Can you make the last list empty?
#eval showJoin [left, right, left]
#eval showJoin [left ++ right, left]

-- What would we get by joining the occupation rows instead?
#eval digits (places left ++ places right)
#eval digits (places (left ++ right))

example : Quiet 6 (true, together [true,true]) ∧ ¬ Quiet 7 (true, together [true,true]) := by
  rw [quiet_iff, quiet_iff]
  decide
