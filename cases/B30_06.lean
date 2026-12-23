/-!
Miscellaneous Offences (Public Order and Nuisance) Act 1906, ss 39A and 39GA
as amended by Act 21 of 2026 as passed. The lender supplies credentials that
give control of a designated account. Only s 39GA(1)(b)(i) is considered.
All checks and grounds for lawful use are assessed at the time of lending.
-/
namespace B30_06

/-- The facts of one lending. -/
structure Lending where
  /-- s 39GA(2)(a): done for any gain to anyone, even if unrealised (s 39A(2)). -/
  forGain : Bool
  /-- Reasonable steps taken to ascertain the borrower's identity. -/
  checkedIdentity : Bool
  /-- Reasonable steps taken to ascertain the borrower's physical location. -/
  checkedLocation : Bool
  /-- s 39GA(2)(b)(ii): reasonable steps taken to ascertain the purpose. -/
  checkedPurpose : Bool

/-- s 39GA(2): the presumption arises for any gain, or if reasonable steps were not taken on
identity and physical location, or on purpose. -/
def presumed (l : Lending) : Bool :=
  l.forGain || !(l.checkedIdentity && l.checkedLocation) || !l.checkedPurpose

/-- The presumption can be rebutted. Independent proof of knowledge or
reasonable grounds can establish the fault element without it. -/
structure Evidence where
  rebutted : Bool
  independentProof : Bool
  lawfulGrounds : Bool

def offence (l : Lending) (e : Evidence) : Bool :=
  (e.independentProof || (presumed l && !e.rebutted)) && !e.lawfulGrounds

/-- Skipping the location check alone triggers the presumption, whatever else was done. -/
theorem location_alone_enough (g i p : Bool) : presumed ⟨g, i, false, p⟩ = true := by
  cases g <;> cases i <;> cases p <;> rfl

/-- The only way to avoid the presumption: no purpose of gain, and all three checks. -/
theorem escape_iff (l : Lending) :
    presumed l = false ↔ l.forGain = false ∧ l.checkedIdentity = true ∧ l.checkedLocation = true
      ∧ l.checkedPurpose = true := by
  rcases l with ⟨g, i, c, p⟩
  cases g <;> cases i <;> cases c <;> cases p <;> simp [presumed]

theorem lawful_grounds_save (l : Lending) (rebutted independentProof : Bool) :
    offence l ⟨rebutted, independentProof, true⟩ = false := by simp [offence]

theorem rebuttal_without_other_proof (l : Lending) :
    offence l ⟨true, false, false⟩ = false := by simp [offence]

theorem independent_proof_suffices :
    let l : Lending := ⟨false, true, true, true⟩
    presumed l = false ∧ offence l ⟨false, true, false⟩ = true := by decide

#print axioms location_alone_enough
#print axioms escape_iff
#print axioms lawful_grounds_save
#print axioms rebuttal_without_other_proof
#print axioms independent_proof_suffices
end B30_06
