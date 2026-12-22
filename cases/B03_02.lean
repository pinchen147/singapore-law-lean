/-!
# As written, one tax rule spares disabled children who work; another does not

Provisions: Income Tax Act 1947, Fifth Schedule para 3 (as replaced by Act 33 of 2022 s 45(j)), para 3B
(inserted by Act 35 of 2024 s 34), para 5(1A)(c); s 39(2)(e) provisos (v) and (vi).

Assumptions: year of assessment 2025 or later; paras 3 and 3B are separate bars and para 3 has no year
limit, as none is stated; the child is a citizen, the first eligible child, and dated on or before
31 December 2023; the $80,000 and $50,000 caps are not reached.
-/
namespace B03_02

structure Child where
  income : Nat           -- dollars in the preceding year
  worked : Bool
  incapacitated : Bool

/-- Para 3: no deduction for any child who was engaged in any employment. -/
def Para3 (c : Child) : Prop := c.worked = true

/-- Para 3B: not incapacitated, and income above $8,000 or engaged in any employment. -/
def Para3B (c : Child) : Prop :=
  c.incapacitated = false ∧ (c.income > 8000 ∨ c.worked = true)

instance (c : Child) : Decidable (Para3 c) := by unfold Para3; infer_instance
instance (c : Child) : Decidable (Para3B c) := by unfold Para3B; infer_instance

/-- Every disabled child who works is spared by para 3B and caught by para 3. -/
theorem paragraphs_disagree (income : Nat) :
    ¬ Para3B ⟨income, true, true⟩ ∧ Para3 ⟨income, true, true⟩ := by
  simp [Para3, Para3B]

/-- The two paragraphs disagree about a working child exactly when the child is incapacitated. -/
theorem disagree_only_on_disability (c : Child) (h : c.worked = true) :
    (Para3 c ∧ ¬ Para3B c) ↔ c.incapacitated = true := by
  obtain ⟨i, w, d⟩ := c
  cases d <;> simp_all [Para3, Para3B]

/-- With both in force, the disability exception only ever helps a child who does not work. -/
theorem combined_rule (c : Child) :
    (Para3 c ∨ Para3B c) ↔ (c.worked = true ∨ (c.incapacitated = false ∧ c.income > 8000)) := by
  obtain ⟨i, w, d⟩ := c
  cases d <;> cases w <;> simp [Para3, Para3B]

/-- Mother's total for an incapacitated child: $7,500 either way (provisos (v), (vi)), plus 15% of her
earnings if the Schedule does not bar the child. -/
def total (earned : Nat) (barred : Bool) : Nat :=
  7500 + if barred then 0 else earned * 15 / 100

/-- Mother earns $80,000: $19,500 under para 3B alone, $7,500 once para 3 is applied. -/
theorem example_workshop :
    total 80000 (decide (Para3B ⟨500, true, true⟩)) = 19500 ∧
    total 80000 (decide (Para3 ⟨500, true, true⟩ ∨ Para3B ⟨500, true, true⟩)) = 7500 := by decide

#print axioms paragraphs_disagree
#print axioms disagree_only_on_disability
#print axioms combined_rule
#print axioms example_workshop
end B03_02
