/-!
# Knowingly endangering people: up to 10 years with a drone, 5 with a manned aircraft

Provisions: Air Navigation Act 1966, s 39(1), (4), (5).

Assumptions: the act could endanger life or property; only s 39 is compared, not hijacking law or the Penal
Code. Statutory maximum jail in years. The fine ceiling is $100,000 in every case.
-/
namespace B22_07

/-- What the person knew about the danger. -/
inductive Mind where
  | noReasonToKnow | oughtToKnow | reckless | knew
deriving DecidableEq

/-- s 39(1) is broken if the person "knows or ought reasonably to know"; someone reckless is taken to be
someone who ought to know. -/
def guilty : Mind → Bool
  | .noReasonToKnow => false
  | _ => true

/-- s 39(5)(b). -/
def knowingOrReckless : Mind → Bool
  | .knew => true
  | .reckless => true
  | _ => false

/-- s 39(4), and s 39(5) "despite subsection (4)". -/
def maxYears (unmanned : Bool) (m : Mind) : Nat :=
  if guilty m then (if unmanned && knowingOrReckless m then 10 else 5) else 0

/-- For a manned aircraft a worse state of mind never raises the ceiling. -/
theorem manned_never_above_5 (m : Mind) : maxYears false m ≤ 5 := by cases m <;> decide

/-- The drone ceiling is double exactly when the danger was known or recklessly run. -/
theorem drone_doubles_iff (m : Mind) :
    maxYears true m = 2 * maxYears false m ∧ guilty m = true ↔ knowingOrReckless m = true := by
  cases m <;> decide

theorem example_numbers : maxYears false .knew = 5 ∧ maxYears true .knew = 10 := by decide

#print axioms manned_never_above_5
#print axioms drone_doubles_iff
#print axioms example_numbers
end B22_07
