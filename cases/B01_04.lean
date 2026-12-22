/-!
# A tax-exempt company's $1 side profit can be taxed as $5 million

Provisions: Economic Expansion Incentives (Relief from Income Tax) Act 1967, s 8(2) and (3);
Income Tax Act 1947, s 43(1)(a) (17%) and s 43(6B) (partial exemption of the first $200,000).

Assumptions: the Comptroller has set no rate below 5%; the second business is not incidental under s 8(4);
the company has no other taxable income or deductions. Sales and costs in whole dollars.
-/
namespace B01_04

/-- s 8(3): income of the second business, in cents. A profit under 5% of sales is deemed to be 5% of sales.
With no profit the subsection does not apply. -/
def deemedCents (sales costs : Nat) : Nat :=
  if costs < sales then
    if 100 * (sales - costs) < 5 * sales then 5 * sales else 100 * (sales - costs)
  else 0

/-- s 43(1)(a) and (6B): 17% tax, with only 25% of the first $10,000 and 50% of the next $190,000 taxed.
Input in cents. Output in units of 1/40000 of a dollar, so that nothing is rounded. -/
def tax (cents : Nat) : Nat :=
  17 * (4 * cents - 3 * min cents 1000000 - 2 * min (cents - 1000000) 19000000)

theorem thin_profit_is_taxed_on_sales (sales costs : Nat) (h : costs < sales)
    (thin : 100 * (sales - costs) < 5 * sales) : deemedCents sales costs = 5 * sales := by
  simp [deemedCents, h, thin]

theorem two_more_dollars_of_cost_wipe_it_out (sales : Nat) (h : sales > 20) :
    deemedCents sales (sales - 1) = 5 * sales ∧ deemedCents sales (sales + 1) = 0 := by
  constructor
  · exact thin_profit_is_taxed_on_sales sales (sales - 1) (by omega) (by omega)
  · have : ¬ sales + 1 < sales := by omega
    simp [deemedCents, this]

/-- $100 million of sales: a $1 profit is taxed as $5,000,000 and costs $832,575; a $1 loss costs nothing. -/
theorem example_numbers :
    deemedCents 100000000 99999999 = 100 * 5000000 ∧
    tax (deemedCents 100000000 99999999) = 40000 * 832575 ∧
    tax (deemedCents 100000000 100000001) = 0 := by decide

#print axioms thin_profit_is_taxed_on_sales
#print axioms two_more_dollars_of_cost_wipe_it_out
#print axioms example_numbers
end B01_04
