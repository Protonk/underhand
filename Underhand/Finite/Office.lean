/-!
# The account at the office, §17

A width is true for two roads, false for one. The street starts at house
zero. The count at 2n moves uses only its first n widths.
-/

namespace Underhand.Office

/-- Send one copy along each road. The street ends after the last width. -/
def step (widths : List Bool) (letters : List Nat) : List Nat :=
  let along := fun i k =>
    (if widths[i]?.getD false then 2 else 1) * letters[k]?.getD 0
  (List.range (widths.length + 1)).map fun i =>
    (if i = 0 then 0 else along (i-1) (i-1)) +
    (if i = widths.length then 0 else along i (i+1))

/-- One count at the office at each of 0, 2, …, 2n moves.
For n greater than the supplied length this counts the stopped street. -/
def returns (widths : List Bool) (n : Nat) : List Nat :=
  let twice (v : List Nat) (_ : Nat) := step widths (step widths v)
  ((List.range n).scanl twice [1]).map fun v => v.headD 0

/-- The next count is the stopped count plus the square of the product
of widths to date, multiplied by one or four. Reject impossible counts. -/
def extend (known : List Bool) (count : Nat) : Option (List Bool) :=
  let stopped := (returns known (known.length + 1)).getLast?.getD 0
  let straight := 4 ^ known.count true
  if count = stopped + straight then some (known ++ [false])
  else if count = stopped + 4 * straight then some (known ++ [true])
  else none

/-- Recover one width per further reading. Include the opening letter. -/
def recover : List Nat → Option (List Bool)
  | 1 :: counts => counts.foldlM extend []
  | _ => none

end Underhand.Office
