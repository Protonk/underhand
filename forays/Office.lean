import Underhand.Finite.Join
import Underhand.Finite.Office
open Underhand.Circuit Underhand.Office

-- The office stands one place before the first join.
def street (a b : Bool) := (together [a,b]).rotateLeft 1
#eval returns (street true true) 2
#eval returns (street true false) 2

-- Try changing just the last number. Which values could be right?
#eval recover [1, 4, 20]
#eval recover [1, 4, 32]
