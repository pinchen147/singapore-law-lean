/-!
# One dollar of market value can double the cap on a new-listing tax rebate

Income Tax Act 1947, new s 92K(10)(a) and (12), inserted by the Finance (Income Taxes) Act 2025, s 42.

Assumptions: an approved company with a primary listing for the whole of each basis period, so the
rate is 20%; no listing conversion; no nominated subsidiaries. Amounts are in whole dollars and the
rebate is rounded down to the dollar.
-/
namespace B04_11

/-- s 92K(12): the yearly cap depends on market capitalisation on the listing date. -/
def cap (marketValue : Nat) : Nat := if 1000000000 ≤ marketValue then 6000000 else 3000000

/-- s 92K(10)(a) and (12): 20% of tax payable, up to the cap. -/
def rebate (marketValue tax : Nat) : Nat := min (tax / 5) (cap marketValue)

theorem cap_at : cap 1000000000 = 6000000 := by decide
theorem cap_below : cap 999999999 = 3000000 := by decide

/-- The last dollar of market value never costs more than $3m a year, and costs exactly that for every
company paying $30m or more of tax. -/
theorem last_dollar (tax : Nat) :
    rebate 1000000000 tax ≤ rebate 999999999 tax + 3000000 ∧
    (30000000 ≤ tax → rebate 1000000000 tax = rebate 999999999 tax + 3000000) := by
  simp only [rebate, cap_at, cap_below]
  omega

/-- The dollar matters exactly when 20% of the tax is above $3m. -/
theorem matters_iff (tax : Nat) :
    rebate 999999999 tax < rebate 1000000000 tax ↔ 3000000 < tax / 5 := by
  simp only [rebate, cap_at, cap_below]
  omega

/-- $30m of tax in each of five full years: the dollar is worth $15m. -/
theorem example_five_years :
    5 * rebate 1000000000 30000000 - 5 * rebate 999999999 30000000 = 15000000 := by decide

#print axioms last_dollar
#print axioms matters_iff
#print axioms example_five_years

end B04_11
