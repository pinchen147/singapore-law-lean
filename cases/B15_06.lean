/-!
Cut out of a will: court can award a lump sum at $50,000, not $50,001
Provisions: Inheritance (Family Provision) Act 1966, ss 2 ("annual income") and 3(2), (3), (4).
Assumptions: the court uses its full power; the expected yield is a whole number of percent a year.
Estates in dollars, payments in cents.
-/
namespace B15_06

/-- s 3(4): a lump sum is possible only if the net estate does not exceed $50,000.
Largest lump sum in cents. -/
def maxLumpSum (estate : Nat) : Nat := if estate ≤ 50000 then 100 * estate else 0

/-- s 3(3): periodical payments in a year may not exceed the estate's expected yearly income.
`estate` dollars at `pct` percent is `estate * pct` cents. -/
def maxPeriodical (estate pct years : Nat) : Nat := estate * pct * years

/-- No estate above $50,000, however large, can be ordered to pay a lump sum. -/
theorem no_lump_sum_above (e : Nat) (h : 50000 < e) : maxLumpSum e = 0 := by
  have : ¬ e ≤ 50000 := by omega
  simp [maxLumpSum, this]

/-- At a 2% yield, ten years of payments from any estate between $50,001 and $249,999 stay below
the lump sum available at once from a $50,000 estate. -/
theorem ten_years_below_lump_sum (e : Nat) (h : e < 250000) :
    maxPeriodical e 2 10 < maxLumpSum 50000 := by
  have k : maxLumpSum 50000 = 5000000 := by decide
  rw [k]; unfold maxPeriodical; omega

/-- $250,000 is where ten years of payments catch up. -/
theorem catches_up_at_250000 : maxPeriodical 250000 2 10 = maxLumpSum 50000 := by decide

/-- One extra dollar: up to $50,000 at once becomes at most $1,000.02 a year. -/
theorem one_dollar_more :
    maxLumpSum 50000 = 5000000 ∧ maxLumpSum 50001 = 0 ∧ maxPeriodical 50001 2 1 = 100002 := by decide

#print axioms no_lump_sum_above
#print axioms ten_years_below_lump_sum
#print axioms catches_up_at_250000
#print axioms one_dollar_more
end B15_06
