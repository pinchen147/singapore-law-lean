/-!
# Read literally, one unpaid day off can cost nearly three days' pay

Provisions: Employment Act 1968, s 20A(1) (pay = monthly gross rate x days actually worked / days
required to work), s 20A(2) (a day of 5 hours or less is half a day "in calculating the number of
days actually worked").

Assumptions: the half-day rule is applied only where s 20A(2) puts it, to days worked, and not to days
required. A month has `full` ordinary days and `half` days of 5 hours or less. Counts are kept in
half days so that everything is a whole number.
-/
namespace B14_05

/-- s 20A(1), bottom of the fraction, in half days: every required day counts as a day. -/
def requiredHalves (full half : Nat) : Nat := 2 * (full + half)

/-- s 20A(1) and (2), top of the fraction, in half days: a short day worked counts as half. -/
def workedHalves (fullWorked halfWorked : Nat) : Nat := 2 * fullWorked + halfWorked

/-- Salary due, for a monthly rate in cents (rounded down to a cent). -/
def salary (monthly full half fullWorked halfWorked : Nat) : Nat :=
  monthly * workedHalves fullWorked halfWorked / requiredHalves full half

/-- The same with short days counted as half on both sides. -/
def evenHanded (monthly full half fullWorked halfWorked : Nat) : Nat :=
  monthly * workedHalves fullWorked halfWorked / workedHalves full half

/-- Miss one full day: the lost share is one day plus half a day for every short day in the month,
although every short day was worked. -/
theorem lost_share (f h : Nat) :
    requiredHalves (f + 1) h - workedHalves f h = 2 + h := by
  simp only [requiredHalves, workedHalves]; omega

/-- For every schedule with at least one full and one short day, the literal loss (2 + half) /
required is a strictly bigger fraction of the month's pay than the even-handed loss (compared by
cross-multiplication). -/
theorem always_loses_more (f h : Nat) :
    (requiredHalves (f + 1) (h + 1) - workedHalves f (h + 1)) * workedHalves (f + 1) (h + 1) >
    (workedHalves (f + 1) (h + 1) - workedHalves f (h + 1)) * requiredHalves (f + 1) (h + 1) := by
  have e1 : requiredHalves (f + 1) (h + 1) - workedHalves f (h + 1) = h + 3 := by
    simp only [requiredHalves, workedHalves]; omega
  have e2 : workedHalves (f + 1) (h + 1) - workedHalves f (h + 1) = 2 := by
    simp only [workedHalves]; omega
  have e3 : workedHalves (f + 1) (h + 1) = 2 * f + h + 3 := by simp only [workedHalves]; omega
  have e4 : requiredHalves (f + 1) (h + 1) = 2 * f + 2 * h + 4 := by
    simp only [requiredHalves]; omega
  rw [e1, e2, e3, e4, Nat.add_mul]
  have k : h * 3 ≤ h * (2 * f + h + 3) := Nat.mul_le_mul_left h (by omega)
  omega

/-- $2,600 a month, 22 full days and 4 Saturday mornings. One full day off: $2,300.00 is due, a loss
of $300. Counting short days the same way on both sides gives $2,491.66 and a loss of $108.34. -/
theorem example_numbers :
    salary 260000 22 4 21 4 = 230000 ∧ evenHanded 260000 22 4 21 4 = 249166 := by decide

/-- With no short days in the month the two methods agree. -/
theorem no_short_days_no_problem (monthly full worked : Nat) :
    salary monthly full 0 worked 0 = evenHanded monthly full 0 worked 0 := by
  simp [salary, evenHanded, requiredHalves, workedHalves]

#print axioms lost_share
#print axioms always_loses_more
#print axioms example_numbers
#print axioms no_short_days_no_problem
end B14_05
