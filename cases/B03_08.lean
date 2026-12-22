/-!
# Withholding tax but forgetting the notice can be punished harder than never withholding

Provisions: Income Tax Act 1947, ss 45(3), (4), (5) and 94(2).

Assumptions: maximum sums are compared; the first payer paid the tax over on time and missed only the notice;
the second is prosecuted at most under s 94; the Comptroller neither compounds nor remits. Amounts are in
cents, on top of the tax itself.
-/
namespace B03_08

/-- s 45(5): three times the tax deducted, plus a fine up to $10,000. -/
def forgotNotice (taxCents : Nat) : Nat := 3 * taxCents + 1000000

/-- s 45(4), in hundredths of a cent: 5%, then 1% a completed month up to 15%. -/
def lateCharge (taxCents months : Nat) : Nat := taxCents * (5 + min months 15)

/-- s 45(4) charge plus the s 94(2) fine up to $5,000, in hundredths of a cent. -/
def neverWithheld (taxCents months : Nat) : Nat := lateCharge taxCents months + 500000 * 100

/-- For any tax and any delay, the payer who forgot the notice faces the higher ceiling. -/
theorem forgetting_notice_costs_more (taxCents months : Nat) :
    neverWithheld taxCents months < forgotNotice taxCents * 100 := by
  have h : taxCents * (5 + min months 15) ≤ taxCents * 20 :=
    Nat.mul_le_mul_left _ (by omega)
  unfold neverWithheld lateCharge forgotNotice
  omega

/-- The late charge never passes 20% of the tax, while the notice penalty alone is 300%. -/
theorem late_charge_at_most_a_fifth (taxCents months : Nat) :
    lateCharge taxCents months ≤ taxCents * 20 :=
  Nat.mul_le_mul_left _ (by omega)

/-- Tax of $1,500: at most $14,500 for the forgotten notice, $5,300 for never withholding. -/
theorem example_fay_and_gus :
    forgotNotice 150000 = 1450000 ∧ neverWithheld 150000 24 = 530000 * 100 := by decide

#print axioms forgetting_notice_costs_more
#print axioms late_charge_at_most_a_fifth
#print axioms example_fay_and_gus
end B03_08
