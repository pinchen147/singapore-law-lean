/-!
# On its words, the 2022 EV charger law never makes a repeat inspection late

Provisions: Electric Vehicles Charging Act 2022, s 25(2)(b) as passed ("at intervals of not less than a prescribed
period"); s 25(2) as replaced by Act 26 of 2026, s 37 ("on or before the date of expiry of the prescribed period").

The 2026 replacement starts by Gazette notice; none was found as at 22 December 2026.

Assumptions: regulations add no separate deadline; the prescribed period is `period` months. The 12 months in
the example is for illustration only.
-/
namespace B22_15

/-- s 25(2)(b) as passed: a re-check `gap` months after the last one. -/
def oldRuleMet (period gap : Nat) : Prop := gap ≥ period

/-- The replacement s 25(2). -/
def newRuleMet (period gap : Nat) : Prop := gap ≤ period

/-- Name any deadline: under the 2022 words a later re-check still complies. -/
theorem old_rule_never_late (period deadline : Nat) : ∃ gap, gap > deadline ∧ oldRuleMet period gap := by
  refine ⟨deadline + period + 1, ?_, ?_⟩
  · omega
  · unfold oldRuleMet; omega

/-- Under the 2022 words every early re-check fails; under the 2026 words every early one passes. -/
theorem early_check_flips (period gap : Nat) (h : gap < period) :
    ¬ oldRuleMet period gap ∧ newRuleMet period gap := by
  unfold oldRuleMet newRuleMet; omega

/-- The two versions agree on a passing re-check only on the very day the period ends. -/
theorem both_met_iff_exact (period gap : Nat) :
    (oldRuleMet period gap ∧ newRuleMet period gap) ↔ gap = period := by
  unfold oldRuleMet newRuleMet; omega

/-- A 12-month period: month 11 fails and month 60 passes; under the 2026 words, the reverse. -/
theorem example_numbers :
    ¬ oldRuleMet 12 11 ∧ oldRuleMet 12 60 ∧ newRuleMet 12 11 ∧ ¬ newRuleMet 12 60 := by
  unfold oldRuleMet newRuleMet; decide

#print axioms old_rule_never_late
#print axioms early_check_flips
#print axioms both_met_iff_exact
#print axioms example_numbers
end B22_15
