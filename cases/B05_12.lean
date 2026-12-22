/-!
An under-18 widow gets her CPF nomination paid directly; an under-18 widower does not.
Provisions: Central Provident Fund Act 1953, s 25(3)(a); Interpretation Act 1965, s 2(1) (gender).
Assumptions: the spouse validly married before 18 and was nominated after the wedding for direct payment.
-/
namespace B05_12

inductive Sex where
  | male | female
deriving DecidableEq

inductive Gender where
  | masculine | feminine

/-- Interpretation Act s 2(1): "words importing the masculine gender include females".
Nothing there makes a feminine word include males. -/
def covers : Gender → Sex → Bool
  | .masculine, _ => true
  | .feminine, .female => true
  | .feminine, .male => false

inductive Recipient where
  | theSpouse | publicTrustee
deriving DecidableEq

/-- Section 25(3)(a) for a nominated surviving spouse: the Public Trustee receives the money if
"that person (not being a widow of the deceased member) is below 18". "Widow" is feminine. -/
def paidTo (s : Sex) (age : Nat) : Recipient :=
  if covers .feminine s = false ∧ age < 18 then .publicTrustee else .theSpouse

/-- At every age: husband and wife are treated differently exactly when below 18. -/
theorem differ_iff_under_18 (age : Nat) : paidTo .male age ≠ paidTo .female age ↔ age < 18 := by
  by_cases h : age < 18 <;> simp [paidTo, covers, h]

/-- A widow is paid directly at any age. -/
theorem widow_always_direct (age : Nat) : paidTo .female age = .theSpouse := by
  simp [paidTo, covers]

/-- Two spouses aged 17. -/
theorem both_seventeen :
    paidTo .female 17 = .theSpouse ∧ paidTo .male 17 = .publicTrustee := by decide

#print axioms differ_iff_under_18
#print axioms widow_always_direct
#print axioms both_seventeen
end B05_12
