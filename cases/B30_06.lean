/-!
These sections had not started, as far as we could find, in December 2026; the model shows what they will do.
Not checking where a password borrower is raises the presumption of reasonable grounds to believe in
criminal use.
Provisions: Miscellaneous Offences (Public Order and Nuisance) Act 1906, new s 39GA(1), (2), (3)
and new s 39A(4)(a), inserted by Act 21 of 2026.
Assumptions: the account is a designated online account and the password gives control of it; the
charge is the "reasonable grounds to believe" kind under s 39GA(1)(b)(i).
-/
namespace B30_06

/-- The facts of one lending. -/
structure Lending where
  /-- s 39GA(2)(a): done for any gain. -/
  gain : Bool
  /-- Reasonable steps taken to ascertain the borrower's identity. -/
  checkedIdentity : Bool
  /-- Reasonable steps taken to ascertain the borrower's physical location. -/
  checkedLocation : Bool
  /-- s 39GA(2)(b)(ii): reasonable steps taken to ascertain the purpose. -/
  checkedPurpose : Bool

/-- s 39GA(2): the presumption arises for any gain, or if reasonable steps were not taken on
identity and physical location, or on purpose. -/
def presumed (l : Lending) : Bool :=
  l.gain || !(l.checkedIdentity && l.checkedLocation) || !l.checkedPurpose

/-- The offence when no contrary proof is offered: presumed, and no reasonable grounds to believe
the purpose was lawful (s 39GA(3)). -/
def offence (l : Lending) (lawfulGrounds : Bool) : Bool := presumed l && !lawfulGrounds

/-- Skipping the location check alone triggers the presumption, whatever else was done. -/
theorem location_alone_enough (g i p : Bool) : presumed ⟨g, i, false, p⟩ = true := by
  cases g <;> cases i <;> cases p <;> rfl

/-- The only way to avoid the presumption: no gain, and all three checks. -/
theorem escape_iff (l : Lending) :
    presumed l = false ↔ l.gain = false ∧ l.checkedIdentity = true ∧ l.checkedLocation = true
      ∧ l.checkedPurpose = true := by
  rcases l with ⟨g, i, c, p⟩
  cases g <;> cases i <;> cases c <;> cases p <;> simp [presumed]

/-- The safety valve: reasonable grounds to believe the purpose was lawful defeat the charge. -/
theorem lawful_grounds_save (l : Lending) : offence l true = false := by simp [offence]

#print axioms location_alone_enough
#print axioms escape_iff
#print axioms lawful_grounds_save
end B30_06
