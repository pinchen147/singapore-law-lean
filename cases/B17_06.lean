/-!
# 24 missed $100 maintenance payments can mean 24 months in jail, a $1 million lump sum six

Provisions: Women's Charter 1961, ss 81, 91B(1)(b) and 91P, inserted by the Family Justice
Reform Act 2023, s 24.

Assumptions
* One Part 9 enforcement application with a breach found and no consent order.
* Arrears are measured when the application is made.
* The court imposes any s 91P sentence on or before the date of the show-payment order.
* Only the maximum for the breach itself is compared. Separate s 91O sentences are excluded.
* A monthly order requires the same positive amount every month.
Units: whole dollars and months.
-/
namespace B17_06

/-- s 91P(1)(a) and (2): one month for each month's worth of arrears "or any part thereof". -/
def monthlyLimit (arrears perMonth : Nat) : Nat := (arrears + perMonth - 1) / perMonth

/-- s 91P(1)(b): a lump sum order carries 6 months, whatever the arrears. -/
def lumpLimit (_arrears : Nat) : Nat := 6

/-- Missing n whole payments carries n months, however small the payment. -/
theorem missed_payments (n m : Nat) (h : 0 < m) : monthlyLimit (n * m) m = n := by
  unfold monthlyLimit
  have h1 : n * m + m - 1 = (m - 1) + m * n := by
    rw [Nat.mul_comm n m]; omega
  rw [h1, Nat.add_mul_div_left _ _ h, Nat.div_eq_of_lt (by omega)]
  omega

/-- Seven missed payments of any size outrank any unpaid lump sum of any size. -/
theorem seven_beats_any_lump (n m lump : Nat) (h : 0 < m) (h7 : 7 ≤ n) :
    lumpLimit lump < monthlyLimit (n * m) m := by
  rw [missed_payments n m h]
  unfold lumpLimit
  omega

/-- 24 payments of $100 ($2,400): 24 months. A $1,000,000 lump sum: 6 months. -/
theorem example_terms : monthlyLimit 2400 100 = 24 ∧ lumpLimit 1000000 = 6 := by decide

/-- One dollar into a further month adds another month. -/
theorem example_part_month : monthlyLimit 600 100 = 6 ∧ monthlyLimit 601 100 = 7 := by decide

#print axioms missed_payments
#print axioms seven_beats_any_lump
#print axioms example_terms
#print axioms example_part_month
end B17_06
