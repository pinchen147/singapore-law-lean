/-!
Never-married daughters can claim from a parent's estate at 45; able sons only under 21
Provisions: Inheritance (Family Provision) Act 1966, s 3(1)(b), (c), (d) and s 3(2)(c).
Assumptions: "infant" means under 21, as s 3(2)(c) indicates; age is taken at
the death of the parent; "disabled" means unable to maintain oneself; the two-thirds proviso in s 3(1) and the
time limit in s 4 do not stop the claim. Being able to apply does not mean being awarded anything.
-/
namespace B15_07

inductive Sex where
  | daughter | son
deriving DecidableEq

structure Child where
  sex : Sex
  age : Nat
  everMarried : Bool
  disabled : Bool

/-- s 3(1): the children who may apply. -/
def mayApply (c : Child) : Prop :=
  match c.sex with
  | .daughter => c.everMarried = false ∨ c.disabled = true
  | .son => c.age < 21 ∨ c.disabled = true

instance (c : Child) : Decidable (mayApply c) := by
  unfold mayApply; split <;> infer_instance

/-- From 21 on, at every age: the single healthy daughter may apply and the single healthy son may not. -/
theorem single_adults_differ (age : Nat) (h : 21 ≤ age) :
    mayApply ⟨.daughter, age, false, false⟩ ∧ ¬ mayApply ⟨.son, age, false, false⟩ := by
  simp [mayApply]; omega

/-- Below 21, once married, it is the other way round. -/
theorem married_minors_reversed (age : Nat) (h : age < 21) :
    ¬ mayApply ⟨.daughter, age, true, false⟩ ∧ mayApply ⟨.son, age, true, false⟩ := by
  simp [mayApply]; omega

/-- A healthy brother and sister of the same age and marital status are treated alike only when both
are single and under 21, or both have married and are 21 or older. -/
theorem treated_alike_iff (age : Nat) (m : Bool) :
    (mayApply ⟨.daughter, age, m, false⟩ ↔ mayApply ⟨.son, age, m, false⟩) ↔
      (m = false ∧ age < 21) ∨ (m = true ∧ 21 ≤ age) := by
  cases m <;> simp [mayApply]

/-- The four children in the example. -/
theorem four_children :
    mayApply ⟨.daughter, 45, false, false⟩ ∧ ¬ mayApply ⟨.son, 45, false, false⟩ ∧
    ¬ mayApply ⟨.daughter, 20, true, false⟩ ∧ mayApply ⟨.son, 20, true, false⟩ := by decide

#print axioms single_adults_differ
#print axioms married_minors_reversed
#print axioms treated_alike_iff
#print axioms four_children
end B15_07
