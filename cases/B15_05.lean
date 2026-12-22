/-!
You may hire an untrained carer to nurse Grandma, but the carer can be fined
Provisions: Nurses and Midwives Act 1999, ss 26(2), 27(1), (4), (6) and 28(1), (4).
Assumptions: the work is a real "act of nursing"; no regulation under s 27(6)(c) covers home carers
(regulations were not available to us); the due diligence defence in s 28(5) is not needed.
-/
namespace B15_05

/-- One engagement of a carer. -/
structure Job where
  actOfNursing : Bool
  paid : Bool
  qualifiedNurse : Bool
  medicalPractitioner : Bool
  emergency : Bool
  supervisedStudent : Bool
  prescribedCarer : Bool
  prescribedHire : Bool
  /-- the patient is the employer, or the employer's family member, relative or friend -/
  patientIsOwn : Bool

/-- s 27(1), less the exceptions in s 27(4) and (6): the carer's offence. -/
def carerOffends (j : Job) : Bool :=
  j.actOfNursing && j.paid && !j.qualifiedNurse &&
    !(j.supervisedStudent || j.medicalPractitioner || j.emergency || j.prescribedCarer)

/-- s 28(1), less the exceptions in s 28(4): the employer's offence. -/
def employerOffends (j : Job) : Bool :=
  j.actOfNursing && !j.qualifiedNurse &&
    !(j.medicalPractitioner || j.patientIsOwn || j.prescribedHire)

/-- Whatever the facts, the family exception clears the employer of the s 28 offence (abetment under the
Penal Code is not modelled). -/
theorem family_always_cleared (j : Job) : employerOffends { j with patientIsOwn := true } = false := by
  simp [employerOffends]

/-- Whatever the facts, it makes no difference to the carer. -/
theorem family_exception_never_helps_carer (j : Job) (b : Bool) :
    carerOffends { j with patientIsOwn := b } = carerOffends j := rfl

/-- Whenever a carer is guilty (and no regulation covers the hiring), the employer is guilty too
exactly when the patient is a stranger to the employer. -/
theorem employer_guilty_iff_stranger (j : Job) (hc : carerOffends j = true)
    (hp : j.prescribedHire = false) : employerOffends j = !j.patientIsOwn := by
  simp [carerOffends] at hc
  simp [employerOffends, hc, hp]

/-- Maria, not a nurse, paid to do an act of nursing for the family's grandmother. -/
def maria : Job := ⟨true, true, false, false, false, false, false, false, true⟩

/-- Maria offends and the family does not; hired for a stranger, both offend. -/
theorem maria_alone :
    carerOffends maria = true ∧ employerOffends maria = false ∧
    carerOffends { maria with patientIsOwn := false } = true ∧
    employerOffends { maria with patientIsOwn := false } = true := by decide

#print axioms family_always_cleared
#print axioms family_exception_never_helps_carer
#print axioms employer_guilty_iff_stranger
#print axioms maria_alone
end B15_05
