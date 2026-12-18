import Std

/-!
# Rational experiments on the motion of §§1–4

Use true for + and false for −. The input is the list of σ's in (1),
starting at frequency one. All intervals include both ends. The analytic
bounds (3) justifying bisection and the test for the tail are in the paper.
-/

namespace Underhand.Shear

inductive Graduation where
  | equalDifferences
  | equalRatios

/-- At address j of depth d, does the sine at frequency n vanish?
For the second graduation use the odd-factor argument of §1, footnote 20. -/
def vanishes (scale : Graduation) (d j n : Nat) : Option Bool :=
  if j ≥ 2^d then none else
  match scale with
  | .equalDifferences => some ((2*n*j) % 2^d == 0)
  | .equalRatios => some (j == 0 || n == 0)

/-- Frequencies n paired with the *relative* signs ε in (2). -/
def terms (signs : List Bool) : List (Nat × Bool) :=
  signs.zipIdx.map fun (s,i) =>
    (2^i, (s == signs.headD false) ^^ (i % 2 == 1))

abbrev Bounds := Rat × Rat

/-- F(q) divided by c. The common irrational factor is kept outside. -/
def series (signs : List Bool) (q : Rat) : Rat :=
  (terms signs).foldl (fun total (n,pos) =>
    let term := q^(n*n) / 2^n
    if pos then total + term else total - term) 0

private def bisect (below : Rat → Bool) (hi : Rat) (steps : Nat) : Bounds :=
  (List.range steps).foldl (fun (l,r) _ =>
    let m := (l+r)/2
    if below m then (m,r) else (l,m)) (0,hi)

/-- Bracket the appointment F(q) = a on [0,1/4]. Both sides are positive
at every midpoint, so comparing squares is exact. -/
def appointment (signs : List Bool) (a : Rat) (steps : Nat) : Option Bounds :=
  if signs.isEmpty || a ≤ 0 || a > 1/32 then none else
  some (bisect (fun q => 3 * series signs q ^ 2 < 4*a^2) (1/4) steps)

/-- Integral between two bracketed appointments, with c still outside.
A minus sign interchanges the lower and upper contributions. -/
def integral (signs : List Bool) (start stop : Bounds) : Bounds :=
  (terms signs).foldl (fun (lo,hi) (n,pos) =>
    let p := n*n
    let denom : Rat := p * 2^n
    let l := (start.1^p - stop.2^p) / denom
    let h := (start.2^p - stop.1^p) / denom
    if pos then (lo+l,hi+h) else (lo-h,hi-l)) (0,0)

/-- Enclose D_a for a finite polynomial. Recompute both appointments
when the polynomial changes. Even a very coarse interval may include zero. -/
def arc (signs : List Bool) (a : Rat) (steps : Nat) : Option Bounds := do
  let start ← appointment signs a steps
  let stop ← appointment signs (a/2) steps
  let (lo,hi) := integral signs start stop
  let (l,h) := bisect (fun x => 4*x^2 < 3) 1 steps
  return (min (l*lo) (h*lo), max (l*hi) (h*hi))

end Underhand.Shear
