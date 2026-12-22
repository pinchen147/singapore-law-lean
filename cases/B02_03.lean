/-!
Drivers who spend $0 deduct nothing; spend $1 and deduct 60% of takings.
Provisions: Income Tax Act 1947, s 14ZA(2) (private hire cars and taxis) and s 14W(2) (rent).
Assumptions: licensed driver, not a partner; residential property let by an individual, and the
expense is not one under s 14(1)(a); no election out; no other percentages prescribed.
Units: gross income in dollars, expenses and deductions in cents.
-/
namespace B02_03

/-- "if there are any outgoings or expenses … there is to be deducted, in lieu": `pct` per cent
of gross income if there is any deductible expense, otherwise nothing. -/
def deduction (pct gross expense : Nat) : Nat := if expense > 0 then pct * gross else 0

/-- s 14ZA(2): 60% for drivers. -/
def driver := deduction 60
/-- s 14W(2): 15% for landlords. -/
def landlord := deduction 15

/-- For every positive income, the very first cent spent unlocks the whole flat deduction. -/
theorem first_cent_unlocks (pct gross : Nat) (hp : pct > 0) (hg : gross > 0) :
    deduction pct gross 0 = 0 ∧ deduction pct gross 1 = pct * gross ∧ pct * gross > 0 := by
  refine ⟨by simp [deduction], by simp [deduction], Nat.mul_pos hp hg⟩

/-- After the first cent, the amount actually spent makes no difference. -/
theorem amount_spent_irrelevant (pct gross a b : Nat) (ha : a > 0) (hb : b > 0) :
    deduction pct gross a = deduction pct gross b := by
  simp [deduction, ha, hb]

/-- Driver on $40,000: $0 spent gives $0, $1 spent gives $24,000.
Landlord on $30,000: $0 gives $0, $1 gives $4,500. -/
theorem examples :
    driver 40000 0 = 0 ∧ driver 40000 100 = 2400000 ∧
    landlord 30000 0 = 0 ∧ landlord 30000 100 = 450000 := by decide

#print axioms first_cent_unlocks
#print axioms amount_spent_irrelevant
#print axioms examples
end B02_03
