import TwoReadings
import Lean.Util.CollectAxioms

#check Underhand.delayed_iff
#check Appointments.from_enclosures
#check Appointments.witness

open Lean in
run_cmd
  let targets := #[``Underhand.reading_eq_pair, ``Underhand.reading_logConvex,
    ``Underhand.first_of_later, ``Underhand.all_of_norm, ``Underhand.delayed_iff,
    ``Appointments.from_enclosures, ``Appointments.witness,
    ``TwoReadings.symmetric, ``TwoReadings.span_formula, ``TwoReadings.two_pass,
    ``TwoReadings.difference_fails, ``TwoReadings.full_bound_fails]
  for name in targets do
    let deps ← collectAxioms name
    logInfo m!"{name} depends on {deps}"
    for dep in deps do
      unless #[`propext, `Classical.choice, `Quot.sound].contains dep do
        throwError "{name} depends on unexpected axiom {dep}"
