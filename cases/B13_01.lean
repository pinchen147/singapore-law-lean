/-!
# While a patient can still answer, the doctor may neither ask about a directive nor look it up

Provisions: Advance Medical Directive Act 1996, ss 6(3), 9(1), 15(1).

Assumptions: the doctor is responsible for the patient's treatment; the patient is 21 or older and not
mentally disordered; the doctor certifies only what the doctor has reason to believe. The patient may
still volunteer the answer, or authorise someone in writing to see the register.
-/
namespace B13_01

/-- The facts that ss 6(3) and 9(1) look at. -/
structure Patient where
  terminallyIll : Bool
  needsLifeSustaining : Bool
  /-- unconscious or incapable of exercising rational judgment, s 9(1)(c) -/
  cannotDecide : Bool
  /-- written authority given by the patient, s 6(3)(a) -/
  authorisedDoctor : Bool

/-- s 9(1): the certificate needs all three conditions. -/
def certificate (p : Patient) : Bool :=
  p.terminallyIll && p.needsLifeSustaining && p.cannotDecide

/-- s 6(3)(a), (c): when the register may be opened to the treating doctor. -/
def registerOpen (p : Patient) : Bool := p.authorisedDoctor || certificate p

/-- The two ways a doctor could take the initiative. -/
inductive Route | askPatient | searchRegister

/-- s 15(1) bans asking, whatever the patient's condition; s 6(3) controls the register. -/
def allowed (p : Patient) : Route → Bool
  | .askPatient => false
  | .searchRegister => registerOpen p

/-- For every patient who can still decide and has authorised nobody, no route is lawful,
however ill the patient is. -/
theorem no_route_while_patient_can_answer (p : Patient)
    (hc : p.cannotDecide = false) (ha : p.authorisedDoctor = false) (r : Route) :
    allowed p r = false := by
  cases r <;> simp [allowed, registerOpen, certificate, hc, ha]

/-- Without the patient's authority, an open register means the patient can no longer decide. -/
theorem register_opens_only_too_late_to_ask (p : Patient)
    (ha : p.authorisedDoctor = false) (h : allowed p .searchRegister = true) :
    p.cannotDecide = true := by
  simp [allowed, registerOpen, certificate, ha] at h
  exact h.2

#print axioms no_route_while_patient_can_answer
#print axioms register_opens_only_too_late_to_ask
end B13_01
