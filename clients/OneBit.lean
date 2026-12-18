import Underhand.Finite

/-! Regression examples. The editable forays have no expected answers to update. -/

section
open Underhand.Circuit

#guard places (atB true ++ atB true) == [true,true,false,true,true,false]
#guard (moves (atB true ++ atB true)).map Prod.fst == [2,5]
#guard moves (atB true ++ atB false) == []
#guard join [atB true ++ atB false, atB true] == none
#guard join [atB true, atB false, atB true] ==
  some (atB true ++ atB false ++ atB true)
#guard cut (frame true 1) 0 == none
#guard cut (frame true 1) 2 == some (atB false)
#guard cut [] 0 == none
#guard join [] == none
#guard join [[]] == none

-- Compare the executable rule at the switches with the two clock readings.
def rows : Nat → List Row
  | 0 => [[]]
  | n+1 => (rows n).flatMap fun r => [false :: r, true :: r]

def checkRow (w : Row) : Bool := Id.run do
  let some x := clerk w | return false
  let k := x.2.count true
  if moving x.2 != !(moves w).isEmpty then return false
  for (i,t) in moves w do
    let some y := clerk t | return false
    if y.2.count true != k || w.length != t.length then return false
    if (x.1 != y.1) != (i == 0) then return false
    if inv y.2 + 1 != inv x.2 + (if i == 0 then w.length else 0) then return false
    let period := 2*w.length
    if (hand y + 1) % period != hand x % period then return false
  return true

#guard ([3,4,5,6,7,8,9].flatMap rows).all checkRow
end

section
open Underhand.Lengths
#guard report 64 (8,4) (-12) == (24,8,24)
#guard report 64 (4,2) (-12) == (24,8,0)
#guard common 64 (8,4) (4,2) == []
#guard (common 64 (8,4) (7,5)).length == 2
#guard phases 64 (8,4) (30,2,18) == [49]
#guard phases 64 (7,5) (30,2,18) == [49]
#guard (List.range 64).all fun t =>
  let x := report 64 (8,4) t
  let y := report 64 (4,2) t
  margin x (8,4) == 0 && margin x (4,2) > 0 &&
    margin y (4,2) == 0 && margin y (8,4) < 0
end

section
open Underhand.Shear
#guard vanishes .equalDifferences 1 1 1 == some true
#guard vanishes .equalRatios 1 1 1 == some false
#guard vanishes .equalDifferences 1 2 1 == none
#guard arc [] (1/32) 8 == none
#guard arc [true] (1/31) 8 == none
#guard arc [true] 0 8 == none
#guard terms [true,true,false,true] == terms [false,false,true,false]
#guard ((arc [true,true,false,true] (1/32) 72).map fun (l,h) =>
  ((l*10^18).floor,(h*10^18).floor)) == some (15629132819847416,15629132819847416)
#guard (List.range 16).all fun i =>
  (arc [true] (1/32) i).any fun (l,h) => l ≤ 1/64 && 1/64 ≤ h
end

section
open Underhand.LastPlace
#guard sweep false 2500 (2510,2490) == (2491,2491)
#guard sweep false 2500 (2490,2490) == (2490,2490)
#guard (List.range 21).all fun i =>
  let x := (i : Int) + 2490
  let z := proposal 2500 2490
  write x z == withBit (x > z) z
#guard (List.range 10).foldl (fun p _ => sweep true 2500 p) (2510,2490) == (2500,2500)
end

section
open Underhand.Office Underhand.Circuit
#guard returns ((together [true,true]).rotateLeft 1) 2 == [1,4,20]
#guard returns ((together [true,false]).rotateLeft 1) 2 == [1,4,32]
#guard recover [1,4,21] == none
#guard recover [] == none
#guard ((List.range 9).flatMap rows).all fun w =>
  recover (returns w w.length) == some w
end
