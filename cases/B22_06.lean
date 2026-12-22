/-!
# The path hit-and-run offence covers injured people, not smashed property or killed animals

Provisions: Active Mobility Act 2017, s 23(1) (duties after an accident), s 23(3) (the offence).

Assumptions: only s 23 is modelled; the Act has no general penalty for breach of a duty; other laws are not
modelled, though Penal Code s 176 may reach a deliberate failure to report to the police; no officer and no owner is at the scene, which paragraphs (e) and (f) require.
-/
namespace B22_06

/-- The duties in s 23(1)(a) to (f). -/
inductive Duty where
  | stop | assist | giveDetailsToVictim | giveDetailsToOfficer | reportInjury | reportPropertyDamage
deriving DecidableEq

structure Accident where
  /-- someone was killed or hurt -/
  personHurt : Bool
  /-- property, including any animal, was damaged or destroyed -/
  propertyDamaged : Bool
  /-- the driver knew, or ought to have known, that someone was killed or hurt, s 23(3)(b) -/
  knewPersonHurt : Bool

/-- s 23(1): when the duties arise. Paragraphs (e) and (f) have their own triggers. -/
def owed (a : Accident) : Duty → Bool
  | .reportInjury => a.personHurt
  | .reportPropertyDamage => a.propertyDamaged
  | _ => a.personHurt || a.propertyDamaged

/-- s 23(3)(c) lists "subsection (1)(a), (b), (c), (d) or (e)". Paragraph (f) is not there. -/
def listedInOffence : List Duty := [.stop, .assist, .giveDetailsToVictim, .giveDetailsToOfficer, .reportInjury]

/-- s 23(3): is breaking duty `d` after accident `a` an offence? -/
def offence (a : Accident) (d : Duty) : Bool :=
  a.personHurt && a.knewPersonHurt && owed a d && listedInOffence.contains d

/-- If nobody is hurt, no breach of any duty is an offence. -/
theorem no_offence_when_nobody_hurt (a : Accident) (d : Duty) (h : a.personHurt = false) :
    offence a d = false := by simp [offence, h]

/-- Failing to report property damage is never an offence under s 23, in any accident. -/
theorem property_report_never_enforced (a : Accident) : offence a .reportPropertyDamage = false := by
  have : listedInOffence.contains Duty.reportPropertyDamage = false := by decide
  simp only [offence, this, Bool.and_false]

/-- A smashed window or a dead dog: the duty to stop is owed, and riding off is no offence. A hurt child: it is. -/
theorem example_cases :
    owed ⟨false, true, false⟩ .stop = true ∧ offence ⟨false, true, false⟩ .stop = false ∧
    offence ⟨true, false, true⟩ .stop = true := by decide

#print axioms no_offence_when_nobody_hurt
#print axioms property_report_never_enforced
#print axioms example_cases
end B22_06
