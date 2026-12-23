/-!
# As written, a child's single paid day of work ends the parents' child relief

Provisions: Income Tax Act 1947, Fifth Schedule paras 1, 3B (inserted by Act 35 of 2024 s 34), 5(1A)(c)
and 6(2); Second Schedule Part A Table 3.

Assumptions: year of assessment 2025 or later; the resident mother is married, divorced or widowed and
maintained the child in the preceding year. The child is otherwise eligible, is a citizen, is the mother's
first eligible child, is not incapacitated, and is dated on or before 31 December 2023 (so the 15% rate
applies); one paid day in a shop counts as employment; the mother claims all the relief; the $80,000
cap in s 39A is not reached. Whole dollars, fractions of a dollar dropped.
-/
namespace B03_01

structure Child where
  -- Preceding year's income in dollars, excluding scholarships, bursaries and similar educational
  -- endowments under paragraph 3B(b)(i).
  countableIncome : Nat
  -- Employment other than under articles or indentures, or carrying on or exercising a trade,
  -- business, profession or vocation in that year under paragraph 3B(b)(ii).
  coveredWork : Bool
  incapacitated : Bool

/-- Para 3B: not incapacitated, and countable income above $8,000 or covered work (or both). -/
def Barred (c : Child) : Prop :=
  c.incapacitated = false ∧ (c.countableIncome > 8000 ∨ c.coveredWork = true)

instance (c : Child) : Decidable (Barred c) := by unfold Barred; infer_instance

/-- Paras 1, 5(1A)(c) and 6(2): $4,000 plus 15% of the mother's earnings, at most $50,000 per child. -/
def relief (earned : Nat) (c : Child) : Nat :=
  if Barred c then 0 else min 50000 (4000 + earned * 15 / 100)

/-- However small the pay, a child doing covered work brings no relief. -/
theorem any_job_removes_all_relief (earned pay : Nat) : relief earned ⟨pay, true, false⟩ = 0 := by
  simp [relief, Barred]

/-- A child with up to $8,000 of countable income and no covered work keeps the full relief. -/
theorem idle_income_keeps_relief (earned inc : Nat) (h : inc ≤ 8000) :
    relief earned ⟨inc, false, false⟩ = min 50000 (4000 + earned * 15 / 100) := by
  simp [relief, Barred, Nat.not_lt.mpr h]

/-- For every mother: covered work costs at least $4,000 in relief compared with $8,000 of passive income. -/
theorem poorer_working_child_is_worse (earned pay : Nat) :
    relief earned ⟨pay, true, false⟩ + 4000 ≤ relief earned ⟨8000, false, false⟩ := by
  rw [any_job_removes_all_relief, idle_income_keeps_relief _ _ (Nat.le_refl _)]
  omega

/-- Second Schedule Table 3 up to $160,000, in thousandths of a dollar. -/
def taxMilli (x : Nat) : Nat :=
  20 * (min x 30000 - 20000) + 35 * (min x 40000 - 30000) + 70 * (min x 80000 - 40000)
    + 115 * (min x 120000 - 80000) + 150 * (min x 160000 - 120000)

/-- Mother earns $120,000, chargeable income $115,000 before these reliefs: $22,000 of relief against
nothing, and $2,530 more tax because of a $60 job. -/
theorem example_sixty_dollar_job :
    relief 120000 ⟨8000, false, false⟩ = 22000 ∧ relief 120000 ⟨60, true, false⟩ = 0 ∧
    taxMilli (115000 - relief 120000 ⟨60, true, false⟩)
      = taxMilli (115000 - relief 120000 ⟨8000, false, false⟩) + 2530 * 1000 := by decide

#print axioms any_job_removes_all_relief
#print axioms idle_income_keeps_relief
#print axioms poorer_working_child_is_worse
#print axioms example_sixty_dollar_job
end B03_01
