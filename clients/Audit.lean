import Underhand.Finite
import Underhand.Lengths
import Underhand.Circuit
import TwoReadings
import Deadlines
import Handoff
import Marker
import Sheets
import Lean.Util.CollectAxioms

#check Underhand.delayed_iff
#check Underhand.norm_le_of_cutoffs
#check Underhand.TestsFrom.of_deadlines
#check Underhand.lateUpper_iff
#check Underhand.bound_of_second_differences
#check Underhand.bound_of_differences
#check Underhand.bound_of_windows
#check Underhand.bound_of_relaxed_windows
#check Periodic.tests_of_periodic
#check Handoff.realized
#check Handoff.distinct_transcripts
#check Appointments.from_enclosures
#check Appointments.witness
#check Marker.states
#check Underhand.Word.leRatio_iff
#check Underhand.Word.detour_balance
#check Underhand.Word.window_margin
#check Underhand.Word.excess_reading
#check Underhand.two_lifts
#check Underhand.triangle_lift
#check Underhand.Circuit.two_need_comparison
#check Underhand.Circuit.three_need_no_comparison
#check Underhand.LastPlace.proposal_alone
#check Underhand.Lengths.report_fits
#check Underhand.Lengths.Grid.least_matched
#check Underhand.Semicircles.folded
#check Underhand.Semicircles.identify
#check Underhand.Circuit.Move.account
#check Underhand.Circuit.Move.long_tick
#check Underhand.Circuit.shift
#check Underhand.Circuit.short_bound
#check Underhand.Circuit.long_bound
#check Underhand.Circuit.quiet_iff
#check Underhand.Circuit.Walk.more
#check Sheets.reflected
#check Sheets.opposite
#check Sheets.fixed_bill
#check Sheets.rounded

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
    ``Underhand.margin_curvature, ``Underhand.five_reverse, ``Underhand.five_calibration,
    ``Underhand.margin_folded, ``Underhand.forward_mixture,
    ``Underhand.Forward.transport, ``Underhand.Forward.prefix, ``Underhand.Forward.earlier,
    ``Underhand.WindowTests.decay, ``Underhand.bound_of_windows,
    ``Underhand.bound_of_relaxed_windows,
    ``Underhand.Fits.small, ``Underhand.Fits.twice, ``Underhand.Fits.on_grid,
    ``Underhand.Fits.sub, ``Underhand.Fits.remainder, ``Underhand.Fits.triangle,
    ``Underhand.Fits.on_three, ``Underhand.Word.detour_balance, ``Underhand.Word.leRatio_iff,
    ``Underhand.Word.outside, ``Underhand.Word.excess_val, ``Underhand.Word.window_iff,
    ``Underhand.Word.window_margin, ``Underhand.Word.curve_of_scale,
    ``Underhand.Word.curvature_reading, ``Underhand.Word.curve_of_reading,
    ``Underhand.Word.excess_reading, ``Underhand.two_lifts, ``Underhand.triangle_lift,
    ``Underhand.Observation.conflict, ``Underhand.Observation.mem_compatible,
    ``Underhand.Circuit.moving_iff, ``Underhand.Circuit.places_atB,
    ``Underhand.Circuit.cut_atB, ``Underhand.Circuit.forced,
    ``Underhand.Circuit.same_tape, ``Underhand.Circuit.join_atB,
    ``Underhand.Circuit.two_places, ``Underhand.Circuit.two_move,
    ``Underhand.Circuit.two_need_comparison, ``Underhand.Circuit.three_need_no_comparison,
    ``Underhand.LastPlace.proposal_alone, ``Underhand.Lengths.correct,
    ``Underhand.Lengths.separates, ``Underhand.Semicircles.folded,
    ``Underhand.Semicircles.Fits.exact, ``Underhand.Semicircles.Fits.above,
    ``Underhand.Semicircles.Fits.below, ``Underhand.Semicircles.identify,
    ``Underhand.Lengths.report_fits, ``Underhand.Lengths.Grid.lower,
    ``Underhand.Lengths.Grid.least, ``Underhand.Lengths.Grid.attain,
    ``Underhand.Lengths.Grid.same_residue, ``Underhand.Lengths.Grid.least_matched,
    ``Underhand.Lengths.Grid.attain_matched,
    ``Underhand.Circuit.same_differences, ``Underhand.Circuit.change,
    ``Underhand.Circuit.Move.preserved, ``Underhand.Circuit.Move.account,
    ``Underhand.Circuit.Move.short_tick, ``Underhand.Circuit.Move.long_tick,
    ``Underhand.Circuit.shift, ``Underhand.Circuit.live, ``Underhand.Circuit.Walk.more,
    ``Underhand.Circuit.quiet_iff, ``Underhand.Circuit.turn, ``Underhand.Circuit.short_bound, ``Underhand.Circuit.long_bound,
    ``Sheets.erased, ``Sheets.reflected, ``Sheets.four, ``Sheets.opposite, ``Sheets.fixed_bill,
    ``Sheets.fit, ``Sheets.rounded,
    ``Periodic.curvature_modes, ``Periodic.curvature_folded, ``Periodic.margin_add,
    ``Periodic.margin_at_start, ``Periodic.tests_of_periodic,
    ``Handoff.positive, ``Handoff.unit_root, ``Handoff.column_power, ``Handoff.realized,
    ``Handoff.five_samples, ``Handoff.decision, ``Handoff.distinct_transcripts,
    ``Marker.same_count, ``Marker.shared, ``Marker.distinct, ``Marker.states,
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
