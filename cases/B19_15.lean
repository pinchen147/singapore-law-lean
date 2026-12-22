/-!
# Accused of an offence? Giving your true address abroad can be enough for arrest

Provisions: Criminal Procedure Code 2010, s 65(1) and (2), and the same subsections as amended by the
Criminal Procedure (Miscellaneous Amendments) Act 2024, s 8.

Assumptions: the person is accused of, or seen committing, a non-arrestable offence; no other power of
arrest applies.
-/
namespace B19_15

structure Answer where
  /-- gave everything the officer asked for -/
  complete : Bool
  addressAbroad : Bool
  /-- the officer has reason to believe some of it is false -/
  suspectedFalse : Bool
  /-- what was said is in fact true -/
  isTrue : Bool

/-- s 65(1) and (2). The 2024 change adds an identification number to what must be given and may not
be suspected false; the address limb is the same. -/
def MayArrest (a : Answer) : Prop :=
  a.complete = false ∨ a.addressAbroad = true ∨ a.suspectedFalse = true

theorem honest_foreign_address (a : Answer) (h : a.addressAbroad = true) :
    MayArrest a := Or.inr (Or.inl h)

/-- For a complete answer nobody doubts, only where the home is decides. -/
theorem only_the_address_decides (a : Answer) (hc : a.complete = true)
    (hs : a.suspectedFalse = false) : MayArrest a ↔ a.addressAbroad = true := by
  simp [MayArrest, hc, hs]

theorem truth_is_not_tested (a : Answer) (t : Bool) :
    MayArrest { a with isTrue := t } ↔ MayArrest a := Iff.rfl

/-- An honest tourist may be arrested; a local whose lie is not suspected may not. -/
theorem example_tourist_and_liar :
    MayArrest ⟨true, true, false, true⟩ ∧ ¬ MayArrest ⟨true, false, false, false⟩ := by
  simp [MayArrest]

#print axioms honest_foreign_address
#print axioms only_the_address_decides
#print axioms truth_is_not_tested
#print axioms example_tourist_and_liar
end B19_15
