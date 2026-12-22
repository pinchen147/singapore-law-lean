/-!
Officer dies in an air crash; widow remarries; family's maximum pension can rise
Provisions: Pensions Act 1956, First Schedule, reg 21(1)(d), (e), (g), (2)(c), (5), (6).
Assumptions: maximum rates are granted; all children are under 18 and unmarried; no work injury
compensation; not a police officer; the hardship power to go beyond 6 children is not used; the
$240 and $60 a year minimums do not bite. Annual salary is 60 * u dollars, so all fractions are exact.
-/
namespace B15_03

/-- reg 21(2)(c): pensions for at most 6 children. -/
def paidChildren (n : Nat) : Nat := min n 6

/-- Air accident, widow unmarried: reg 21(6) gives 15/60 to her and 1/6 (10/60) to each child. -/
def airBefore (u n : Nat) : Nat := 15 * u + 10 * u * paidChildren n

/-- Air accident, widow dead or remarried: reg 21(1)(g) doubles each child's amount. -/
def airAfter (u n : Nat) : Nat := 2 * (10 * u) * paidChildren n

/-- Other duty deaths, widow unmarried: 10/60 to her and 1/30 (2/60) to each child. -/
def groundBefore (u n : Nat) : Nat := 10 * u + 2 * u * paidChildren n

/-- Other duty deaths, widow dead or remarried. -/
def groundAfter (u n : Nat) : Nat := 2 * (2 * u) * paidChildren n

theorem paid_cases (n : Nat) :
    (n < 2 ∧ (paidChildren n = 0 ∨ paidChildren n = 1)) ∨
    (2 ≤ n ∧ n < 6 ∧ (paidChildren n = 2 ∨ paidChildren n = 3 ∨ paidChildren n = 4 ∨
      paidChildren n = 5)) ∨ (6 ≤ n ∧ paidChildren n = 6) := by
  unfold paidChildren; omega

/-- For every salary, remarriage raises the family's air-crash maximum exactly when there are
two or more children. -/
theorem air_rises_iff_two_children (u n : Nat) (hu : 0 < u) :
    airBefore u n < airAfter u n ↔ 2 ≤ n := by
  unfold airBefore airAfter
  rcases paid_cases n with ⟨h, k | k⟩ | ⟨h, _, k | k | k | k⟩ | ⟨h, k⟩ <;> rw [k] <;> omega

/-- For any other death on duty it takes six children. -/
theorem ground_rises_iff_six_children (u n : Nat) (hu : 0 < u) :
    groundBefore u n < groundAfter u n ↔ 6 ≤ n := by
  unfold groundBefore groundAfter
  rcases paid_cases n with ⟨h, k | k⟩ | ⟨h, _, k | k | k | k⟩ | ⟨h, k⟩ <;> rw [k] <;> omega

/-- With six or more children the air-crash maximum after remarriage is twice the salary 60 * u. -/
theorem six_children_twice_salary (u n : Nat) (h : 6 ≤ n) : airAfter u n = 2 * (60 * u) := by
  have k : paidChildren n = 6 := by unfold paidChildren; omega
  unfold airAfter; rw [k]; omega

/-- Salary $60,000. Two children: $35,000 becomes $40,000. One child: $25,000 becomes $20,000.
Six children: $75,000 becomes $120,000. -/
theorem sixty_thousand_salary :
    airBefore 1000 2 = 35000 ∧ airAfter 1000 2 = 40000 ∧
    airBefore 1000 1 = 25000 ∧ airAfter 1000 1 = 20000 ∧
    airBefore 1000 6 = 75000 ∧ airAfter 1000 6 = 120000 := by decide

#print axioms air_rises_iff_two_children
#print axioms ground_rises_iff_six_children
#print axioms six_children_twice_salary
#print axioms sixty_thousand_salary
end B15_03
