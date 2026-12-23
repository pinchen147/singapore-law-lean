/-!
# Born just after midnight, 2024: mother's yearly tax relief can change by thousands

Provisions: Income Tax Act 1947, Fifth Schedule paras 5(1A)(c), (1AA), (1AB)(c), (1AC) and 5(3), as amended by
Act 30 of 2023 s 53; Second Schedule Part A Table 3.

Assumptions: a resident mother maintains her only child, born to married parents and a citizen by birth.
The child otherwise qualifies. The year of assessment is 2025 or later. The $80,000 and $50,000 limits
do not reduce relief. Earnings are in whole dollars. Relief is in cents and tax is before rebates.
-/
namespace B03_05

/-- Relief in cents for a mother earning `e` whole dollars. `day` counts from 31 December 2023 = 0.
Born on or before day 0: 15% of earnings. Born later: the lower of $8,000 and her earned income under paragraph 5(3). -/
def reliefCents (day : Int) (e : Nat) : Nat :=
  if day ≤ 0 then e * 15 else min 800000 (100 * e)

/-- The earlier birth is worth more exactly when the mother earns $53,334 or more. -/
theorem earlier_birth_better_iff (e : Nat) :
    reliefCents 1 e < reliefCents 0 e ↔ 53334 ≤ e := by
  simp [reliefCents]; omega

/-- The later birth is worth more exactly when she earns from $1 to $53,333. -/
theorem later_birth_better_iff (e : Nat) :
    reliefCents 0 e < reliefCents 1 e ↔ 0 < e ∧ e ≤ 53333 := by
  simp [reliefCents]; omega

/-- From $8,000 of earnings, each extra dollar earned adds 15 cents of relief for the earlier birth
and none for the later one. -/
theorem raise_counts_only_for_earlier_birth (e x : Nat) (h : 8000 ≤ e) :
    reliefCents 0 (e + x) = reliefCents 0 e + 15 * x ∧ reliefCents 1 (e + x) = reliefCents 1 e := by
  simp [reliefCents]; omega

/-- Second Schedule Table 3 up to $160,000, in thousandths of a dollar. -/
def taxMilli (x : Nat) : Nat :=
  20 * (min x 30000 - 20000) + 35 * (min x 40000 - 30000) + 70 * (min x 80000 - 40000)
    + 115 * (min x 120000 - 80000) + 150 * (min x 160000 - 120000)

/-- Earning $150,000 with $145,000 chargeable before this relief: $22,500 against $8,000, or $2,175 of tax
a year. Earning $40,000: $6,000 against $8,000. -/
theorem example_two_births :
    reliefCents 0 150000 = 2250000 ∧ reliefCents 1 150000 = 800000 ∧
    taxMilli (145000 - 8000) = taxMilli (145000 - 22500) + 2175 * 1000 ∧
    reliefCents 0 40000 = 600000 ∧ reliefCents 1 40000 = 800000 := by decide

#print axioms earlier_birth_better_iff
#print axioms later_birth_better_iff
#print axioms raise_counts_only_for_earlier_birth
#print axioms example_two_births
end B03_05
