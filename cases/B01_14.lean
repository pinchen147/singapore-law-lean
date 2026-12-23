/-!
# History: one $10 million house escaped estate duty, two $500,000 houses did not

Provisions: Estate Duty Act 1929, s 14(2)(a), (5), (8)(b), (9), ss 5(c), 6(3), 27 and the Third and Eighth Schedules.

Assumptions: death from 1 April 1982 to 31 March 1984; the estate holds only one or two dwelling houses, none
used for business and none excluded by s 14(6). Each home is in Singapore and wholly owned by the deceased.
No other relief, debts, charges on the property or deductible funeral expenses.
Values in whole dollars, duty and remission in hundredths of a cent.
-/
namespace B01_14

/-- s 14(8)(b): the amount prescribed. -/
def prescribed : Nat := 600000

/-- s 14(2)(a), (9): a house worth more than the amount prescribed is relieved at its full value (the greater
one if there are two); otherwise the houses together are relieved up to the amount prescribed. -/
def relief (a b : Nat) : Nat := if max a b > prescribed then max a b else min (a + b) prescribed

/-- Value of one house left to be taxed. -/
def dutiableOne (a : Nat) : Nat := a - relief a 0

/-- Value left to be taxed for two houses, neither above the amount prescribed. s 14(5) denies the excess the
$100,000 general relief. -/
def dutiableTwo (a b : Nat) : Nat := a + b - relief a b

/-- Rates are in parts per thousand. Keep one extra decimal place for remission. -/
def band (x lo width rate : Nat) : Nat := min (x - lo) width * rate * 10

/-- Third Schedule duty before remission. -/
def duty (x : Nat) : Nat :=
  band x 0 15000 50 + band x 15000 25000 75 + band x 40000 25000 100 + band x 65000 25000 125 +
  band x 90000 50000 150 + band x 140000 50000 200 + band x 190000 100000 250 +
  band x 290000 100000 300 + band x 390000 100000 350 + band x 490000 250000 400 +
  band x 740000 250000 450 + band x 990000 1000000 500 + band x 1990000 2000000 550 +
  (x - 3990000) * 600 * 10

theorem one_house_of_any_value_is_free (a : Nat) : dutiableOne a = 0 := by
  simp only [dutiableOne, relief, prescribed]
  by_cases h : max a 0 > 600000 <;> simp only [h, ite_true, ite_false] <;> omega

theorem two_modest_houses_are_taxed (a b : Nat) (ha : a ≤ 600000) (hb : b ≤ 600000) (h : a + b > 600000) :
    dutiableTwo a b = a + b - 600000 ∧ dutiableTwo a b > 0 := by
  have hm : ¬ max a b > 600000 := by omega
  simp only [dutiableTwo, relief, prescribed, hm, ite_false]; omega

/-- Duty on the part of the estate in a $20,000 band starting at lo. -/
def bandDuty (x lo : Nat) : Nat :=
  duty (min x (lo + 20000)) - duty (min x lo)

/-- Section 6(3) and Eighth Schedule. Apply 90% to 10% of the duty on successive bands. -/
def remission (x : Nat) : Nat :=
  (9 * bandDuty x 0 + 8 * bandDuty x 20000 + 7 * bandDuty x 40000 +
   6 * bandDuty x 60000 + 5 * bandDuty x 80000 + 4 * bandDuty x 100000 +
   3 * bandDuty x 120000 + 2 * bandDuty x 140000 + bandDuty x 160000) / 10

def payable (x : Nat) : Nat := duty x - remission x

/-- One $10,000,000 house owes nothing. Two $500,000 houses leave $400,000 dutiable.
The $9,712.50 remission reduces $84,250 to $74,537.50. -/
theorem example_numbers :
    payable (dutiableOne 10000000) = 0 ∧ dutiableTwo 500000 500000 = 400000 ∧
    duty (dutiableTwo 500000 500000) = 842500000 ∧
    remission (dutiableTwo 500000 500000) = 97125000 ∧
    payable (dutiableTwo 500000 500000) = 745375000 := by decide

#print axioms one_house_of_any_value_is_free
#print axioms two_modest_houses_are_taxed
#print axioms example_numbers
end B01_14
