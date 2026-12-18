import Underhand.Finite.Grid
open Underhand.Lengths Underhand.Lengths.Grid

-- In §8 take h = 2 and k = 1. Where would we put half a cell?
def best (n : Nat) (p q : Journey) (matchFirst : Bool) : Option Nat :=
  let rs (j : Journey) := (List.range n).map fun t : Nat => report n j t
  ((rs p).flatMap fun a => (rs q).filterMap fun b =>
    if !matchFirst || a.1 == b.1 then some (gap a b) else none).min?

#eval report 64 (8,4) (-2)
#eval report 64 (6,3) 3
#eval best 64 (8,4) (6,3) false
#eval best 64 (8,4) (6,3) true
