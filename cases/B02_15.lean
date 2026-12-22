/-!
History: $4,999 of productivity spending earned no cash bonus; $5,000 earned $5,000.
Provisions: Income Tax Act 1947, s 37H(1)(a) and (2) (years of assessment 2013 to 2015).
Assumptions: a business in Singapore with at least 3 local employees; no bonus for another year;
nothing sold or leased out within a year; other tax benefits of the scheme are left out.
Money in whole dollars.
-/
namespace B02_15

/-- s 37H(1)(a) and (2): nothing below $5,000, then the lower of the spending and $15,000. -/
def bonus (spent : Nat) : Nat := if spent ≥ 5000 then min spent 15000 else 0

/-- What the spending costs the firm after the bonus. -/
def net (spent : Nat) : Nat := spent - bonus spent

/-- From $5,000 to $15,000 of spending, the bonus repays everything. -/
theorem free_in_band (s : Nat) (h1 : 5000 ≤ s) (h2 : s ≤ 15000) : net s = 0 := by
  simp only [net, bonus, h1, ite_true]; omega

/-- Below $5,000 the firm bears every dollar, so any such spending costs more than spending
anywhere from $5,000 to $15,000. -/
theorem less_costs_more (a b : Nat) (ha : 0 < a) (ha' : a < 5000) (hb : 5000 ≤ b)
    (hb' : b ≤ 15000) : net b < net a := by
  rw [free_in_band b hb hb']
  have : ¬ a ≥ 5000 := by omega
  simp only [net, bonus, this, ite_false]; omega

/-- $4,999 spent costs $4,999; $5,000 spent costs nothing. -/
theorem example_dollar : net 4999 = 4999 ∧ net 5000 = 0 := by decide

#print axioms free_in_band
#print axioms less_costs_more
#print axioms example_dollar
end B02_15
