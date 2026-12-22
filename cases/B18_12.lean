/-!
# Under a 2025 Act not yet started, employer silence can halve your time to complain of hiring bias

Provisions: Workplace Fairness Act 2025, ss 5(3)(a), 5(4), 36E(2) (inserted by Act 22 of 2025, ss 3, 4).

Assumptions: the employer never replies and takes no step that counts as hiring; the presumption is
not rebutted; no order under s 36E(7) and no late acceptance under s 36F(1)(a). Dates are counted in
whole months.
-/
namespace B18_12

/-- How the applicant came to have a decision against them. -/
inductive Notice where
  | given (month : Nat)    -- a real notice, or one deemed by s 5(4)
  | none

/-- s 36E(2): last month for a mediation request about a decision made in month `decision`. -/
def deadline (decision : Nat) : Notice → Nat
  | .given m => m + 1
  | .none => decision + 2

/-- s 5(3)(a): with silence, the decision is presumed one month after the application. -/
def presumedDecision (applied : Nat) : Nat := applied + 1

/-- s 5(4): and notice is deemed given on that same date. -/
def silentNotice (applied : Nat) : Notice := .given (presumedDecision applied)

/-- For every application date, the deemed notice moves the deadline one month earlier than for a
decision of the same date without notice. -/
theorem silence_costs_a_month (applied : Nat) :
    deadline (presumedDecision applied) (silentNotice applied) + 1
      = deadline (presumedDecision applied) .none := by
  simp only [deadline, silentNotice]

/-- Measured from the decision, the time is exactly half. -/
theorem half_the_time (applied : Nat) :
    2 * (deadline (presumedDecision applied) (silentNotice applied) - presumedDecision applied)
      = deadline (presumedDecision applied) .none - presumedDecision applied := by
  simp only [deadline, silentNotice]
  omega

/-- Apply in March (3): due by May (5), not June (6). -/
theorem march_application :
    deadline (presumedDecision 3) (silentNotice 3) = 5 ∧
    deadline (presumedDecision 3) .none = 6 := by decide

#print axioms silence_costs_a_month
#print axioms half_the_time
#print axioms march_application
end B18_12
