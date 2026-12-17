import TwoReadings
import Deadlines
import Lean.Util.CollectAxioms

#check Underhand.delayed_iff
#check Underhand.norm_le_of_cutoffs
#check Underhand.TestsFrom.of_deadlines
#check Underhand.lateUpper_iff
#check Underhand.bound_of_second_differences
#check Underhand.bound_of_differences
#check Appointments.from_enclosures
#check Appointments.witness

open Lean in
run_cmd
  let targets := #[``Underhand.reading_eq_pair, ``Underhand.reading_logConvex,
    ``Underhand.first_of_later, ``Underhand.all_of_norm, ``Underhand.delayed_iff,
    ``Underhand.defect_eq_sq, ``Underhand.defect_step, ``Underhand.defect_delayed,
    ``Underhand.timed_error, ``Underhand.TestsFrom.of_deadlines,
    ``Underhand.comparison_of_cutoffs, ``Underhand.norm_le_of_cutoffs,
    ``Underhand.decay_on_span, ``Underhand.decay_of_comparisons, ``Underhand.comparison_of_decay,
    ``Underhand.norm_le_of_decay, ``Underhand.norm_le_of_late_tests,
    ``Underhand.LateUpper.testsFrom, ``Underhand.lateUpper_iff,
    ``Underhand.reading_of_difference, ``Underhand.full_step_of_decay,
    ``Underhand.bound_off_fixed_space, ``Underhand.bound_of_second_differences,
    ``Underhand.bound_of_differences,
    ``Deadlines.budget_of_norm, ``Deadlines.norm_of_bounded_dates,
    ``Deadlines.norm_of_unrestricted_dates, ``Deadlines.norm_of_deadlines,
    ``Appointments.from_enclosures, ``Appointments.witness,
    ``TwoReadings.halfStep_apply, ``TwoReadings.symmetric,
    ``TwoReadings.span_formula, ``TwoReadings.two_pass,
    ``TwoReadings.difference_fails, ``TwoReadings.full_bound_fails]
  for name in targets do
    let deps ← collectAxioms name
    logInfo m!"{name} depends on {deps}"
    for dep in deps do
      unless #[`propext, `Classical.choice, `Quot.sound].contains dep do
        throwError "{name} depends on unexpected axiom {dep}"
