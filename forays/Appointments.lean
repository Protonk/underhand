import Underhand.Finite.Shear
open Underhand.Shear

-- The first two terms of (1). Try changing the second sign.
def motion := [true, false]
#eval terms motion

-- Keep the first harmonic's dates or keep the promised speeds?
-- Compare D/c in billionths, so the common factor c can be left out.
def journey (clock : List Bool) (flow : List Bool) := do
  let s ← appointment clock (1/32) 48
  let r ← appointment clock (1/64) 48
  let (l,h) := integral flow s r
  return ((l * 1000000000).floor, (h * 1000000000).ceil)

#eval journey [true] [true]
#eval journey [true] motion
#eval journey motion motion
