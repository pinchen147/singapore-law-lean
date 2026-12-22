/-!
# Married at 18, you can choose sterilisation alone; unmarried at 20, you cannot

Provisions: Voluntary Sterilisation Act 1974, s 3(2)(a), (b) and (c).
Assumptions: everyone has mental capacity, so s 3(2)(d) and (e) are out; the marriage is valid;
the explanation and certificate in s 3(3) are given.
-/
namespace B29_09

structure Patient where
  age : Nat
  married : Bool
  consents : Bool
  parentConsents : Bool

/-- s 3(2)(a), (b) and (c). -/
def Lawful (p : Patient) : Prop :=
  if p.age ≥ 21 then p.consents = true
  else if p.married = true then p.consents = true
  else p.consents = true ∧ p.parentConsents = true

instance (p : Patient) : Decidable (Lawful p) := by unfold Lawful; infer_instance

/-- For a married person the answer is the same at every age. -/
theorem married_needs_only_own_consent (p : Patient) (h : p.married = true) :
    Lawful p ↔ p.consents = true := by
  simp [Lawful, h]

/-- With own consent and no parent's, only the unmarried under 21 are refused. -/
theorem refused_iff_unmarried_under_21 (p : Patient) (hc : p.consents = true)
    (hp : p.parentConsents = false) : ¬ Lawful p ↔ (p.age < 21 ∧ p.married = false) := by
  cases hm : p.married <;> simp [Lawful, hc, hp, hm]

theorem example_18_and_20 :
    Lawful ⟨18, true, true, false⟩ ∧ ¬ Lawful ⟨20, false, true, false⟩ ∧
    Lawful ⟨21, false, true, false⟩ := by decide

#print axioms married_needs_only_own_consent
#print axioms refused_iff_unmarried_under_21
#print axioms example_18_and_20
end B29_09
