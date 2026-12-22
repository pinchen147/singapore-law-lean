/-!
# Debt collection: a late staff notice can mean more jail than an unapproved collector

Provisions: Debt Collection Act 2022, ss 18(1)-(2) and 28(1), (3).
Assumptions: the licensee is a person who can be jailed; stated maximums are compared;
"days late" counts from the prescribed time in s 28(1).
Fines are in whole dollars and jail terms in months.
-/
namespace B29_13

/-- s 18(2): (a) first offence, (b) repeat offender. -/
def unapprovedCollector (repeatOffender : Bool) : Nat × Nat :=
  if repeatOffender then (20000, 24) else (10000, 12)

/-- s 28(1), (3): any delay past the prescribed time, with no first-offence tier. -/
def lateNotice (daysLate : Nat) : Nat × Nat := if daysLate = 0 then (0, 0) else (10000, 24)

theorem any_delay_doubles_first_offence_jail (d : Nat) (h : d > 0) :
    (lateNotice d).2 = 2 * (unapprovedCollector false).2 ∧
    (lateNotice d).1 = (unapprovedCollector false).1 := by
  have : d ≠ 0 := by omega
  simp [lateNotice, unapprovedCollector, this]

theorem no_offence_of_deploying_is_jailed_longer (d : Nat) (h : d > 0) (r : Bool) :
    (unapprovedCollector r).2 ≤ (lateNotice d).2 := by
  have : d ≠ 0 := by omega
  cases r <;> simp [lateNotice, unapprovedCollector, this]

theorem example_one_day_late :
    lateNotice 1 = (10000, 24) ∧ unapprovedCollector false = (10000, 12) := by decide

#print axioms any_delay_doubles_first_offence_jail
#print axioms no_offence_of_deploying_is_jailed_longer
#print axioms example_one_day_late
end B29_13
