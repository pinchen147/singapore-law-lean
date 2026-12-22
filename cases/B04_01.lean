/-!
# For the self-employed, $1 of expenses can unlock a tax deduction of up to $10,000

Income Tax Act 1947, new s 14ZL(1), (3), (4), (5), inserted by the Finance (Income Taxes) Act 2026, s 13.

Assumptions: an individual sole trader with one trade; not a partner; not a trade under s 14ZA, 14ZB
or 14ZH; the 20% and $50,000 figures have not been changed by rules.
Gross income and expenses are whole dollars. Deductions are in cents, so 20% is exact.
-/
namespace B04_01

/-- s 14ZL(1): there must be some deductible expense. s 14ZL(4): gross must not exceed $50,000. -/
def flatApplies (gross expense : Nat) : Prop := 0 < expense ∧ gross ≤ 50000

instance (g e : Nat) : Decidable (flatApplies g e) := inferInstanceAs (Decidable (_ ∧ _))

/-- s 14ZL(3): 20% of gross replaces the expenses; otherwise only the actual expenses count. Cents. -/
def deduction (gross expense : Nat) : Nat :=
  if flatApplies gross expense then 20 * gross else 100 * expense

/-- s 14ZL(5): the individual may elect out, so gets whichever deduction is larger. Cents. -/
def bestDeduction (gross expense : Nat) : Nat := max (deduction gross expense) (100 * expense)

/-- With no expenses the deduction is zero at every income, even with the election. -/
theorem no_expense_no_deduction (g : Nat) : bestDeduction g 0 = 0 := by
  simp [bestDeduction, deduction, flatApplies]

/-- Up to the ceiling, the first dollar of expense brings the full 20%, whatever the income. -/
theorem first_dollar (g : Nat) (h : g ≤ 50000) : deduction g 1 = 20 * g := by
  simp [deduction, flatApplies, h]

/-- After the first dollar, more spending does not change the flat deduction. -/
theorem later_dollars_add_nothing (g e : Nat) (h : g ≤ 50000) (he : 0 < e) :
    deduction g e = deduction g 1 := by
  simp [deduction, flatApplies, h, he]

/-- For any gross of $6 to $50,000, the first dollar of expense removes more than a dollar of income. -/
theorem first_dollar_pays_for_itself (g : Nat) (lo : 6 ≤ g) (h : g ≤ 50000) :
    bestDeduction g 1 > bestDeduction g 0 + 100 := by
  rw [no_expense_no_deduction]
  unfold bestDeduction
  rw [first_dollar g h]
  omega

/-- $50,000 gross: no expenses gives $0, one dollar gives $10,000. -/
theorem example_50000 : bestDeduction 50000 0 = 0 ∧ bestDeduction 50000 1 = 1000000 := by decide

#print axioms no_expense_no_deduction
#print axioms first_dollar
#print axioms later_dollars_add_nothing
#print axioms first_dollar_pays_for_itself
#print axioms example_50000

end B04_01
