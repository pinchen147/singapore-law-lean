/-!
For some old industrial leases, the final-year tax formula divides by zero.
Provisions: Income Tax Act 1947, s 14J(2) and the definition of "designated lease" in s 14J(9).
Assumptions: a designated lease with an upfront land premium; the buyer carries on a qualifying
activity in the building at the end of the basis period.
Units: money in dollars; a yearly deduction is a fraction `num / den` of dollars.
-/
namespace B02_05

/-- D in s 14J(2): remaining years of the term, "excluding any part of a year". -/
def wholeYears (months : Nat) : Nat := months / 12

/-- `num / den` is the yearly deduction C ÷ D, stated as (num / den) × D = C. -/
def IsDeduction (c months num den : Nat) : Prop := den > 0 ∧ num * wholeYears months = c * den

/-- With under 12 months left and any cost above zero, no amount satisfies the formula. -/
theorem no_answer_in_last_year (c months : Nat) (hc : c > 0) (hm : months < 12) :
    ¬ ∃ num den, IsDeduction c months num den := by
  rintro ⟨num, den, hd, h⟩
  have h0 : wholeYears months = 0 := by unfold wholeYears; omega
  rw [h0, Nat.mul_zero] at h
  have := Nat.mul_pos hc hd
  omega

/-- With 12 months or more left, the formula always has an answer. -/
theorem answer_before_last_year (c months : Nat) (hm : months ≥ 12) :
    ∃ num den, IsDeduction c months num den :=
  ⟨c, wholeYears months, by unfold wholeYears; omega, rfl⟩

/-- A $60,000 cost: $30,000 a year with 24 months left, $60,000 with 23, no answer with 11. -/
theorem example_lease :
    IsDeduction 60000 24 30000 1 ∧ IsDeduction 60000 23 60000 1 ∧
    ¬ ∃ num den, IsDeduction 60000 11 num den :=
  ⟨by unfold IsDeduction wholeYears; decide, by unfold IsDeduction wholeYears; decide,
   no_answer_in_last_year _ _ (by decide) (by decide)⟩

#print axioms no_answer_in_last_year
#print axioms answer_before_last_year
#print axioms example_lease
end B02_05
