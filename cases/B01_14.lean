/-!
# History: one $10 million house escaped estate duty, two $500,000 houses did not

Provisions: Estate Duty Act 1929, s 14(2)(a), (5), (8)(b), (9), s 5(c) and the Third Schedule.

Assumptions: death from 1 April 1982 to 31 March 1984; the estate holds only one or two dwelling houses, none
used for business and none excluded by s 14(6). Values in whole dollars, duty in tenths of a cent.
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

def band (x lo width rate : Nat) : Nat := min (x - lo) width * rate

/-- Third Schedule. -/
def duty (x : Nat) : Nat :=
  band x 0 15000 50 + band x 15000 25000 75 + band x 40000 25000 100 + band x 65000 25000 125 +
  band x 90000 50000 150 + band x 140000 50000 200 + band x 190000 100000 250 +
  band x 290000 100000 300 + band x 390000 100000 350 + band x 490000 250000 400 +
  band x 740000 250000 450 + band x 990000 1000000 500 + band x 1990000 2000000 550 +
  (x - 3990000) * 600

theorem one_house_of_any_value_is_free (a : Nat) : dutiableOne a = 0 := by
  simp only [dutiableOne, relief, prescribed]
  by_cases h : max a 0 > 600000 <;> simp only [h, ite_true, ite_false] <;> omega

theorem two_modest_houses_are_taxed (a b : Nat) (ha : a ≤ 600000) (hb : b ≤ 600000) (h : a + b > 600000) :
    dutiableTwo a b = a + b - 600000 ∧ dutiableTwo a b > 0 := by
  have hm : ¬ max a b > 600000 := by omega
  simp only [dutiableTwo, relief, prescribed, hm, ite_false]; omega

/-- One $10,000,000 house: no duty. Two $500,000 houses: $400,000 dutiable, $84,250 of duty. -/
theorem example_numbers :
    duty (dutiableOne 10000000) = 0 ∧ dutiableTwo 500000 500000 = 400000 ∧
    duty (dutiableTwo 500000 500000) = 1000 * 84250 := by decide

#print axioms one_house_of_any_value_is_free
#print axioms two_modest_houses_are_taxed
#print axioms example_numbers
end B01_14
