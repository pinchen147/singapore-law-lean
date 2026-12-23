/-!
# Duties after a public path accident

Active Mobility Act 2017, s 23(1) and (3). The accident is due to the
presence of the driver's vehicle on a public path. Each question concerns
omitting one requirement in isolation. Other laws are outside the model.
-/
namespace B22_06

inductive Duty where
  | stop | assist | giveDetailsToVictim | giveDetailsToOfficer | reportInjury | reportPropertyDamage
deriving DecidableEq

structure Accident where
  /-- An individual was killed or injured. -/
  personHurt : Bool
  /-- Property, including an animal, was damaged or destroyed. -/
  propertyDamaged : Bool
  /-- The driver knew or ought reasonably to have known of both the accident and the human harm. -/
  knewPersonHurt : Bool
  /-- The injured person or a representative is present. -/
  injuredRecipient : Bool
  /-- The owner of the damaged property or a representative is present. -/
  ownerRecipient : Bool
  /-- A police officer, authorised officer or public path warden is present. -/
  officer : Bool
  /-- The circumstances permit compliance with this particular requirement. -/
  practicable : Duty → Bool

/-- Section 23(1)(a) to (f), with the common qualification applied to each duty. -/
def owed (a : Accident) (d : Duty) : Bool :=
  a.practicable d && (a.personHurt || a.propertyDamaged) &&
    match d with
    | .stop | .assist => true
    | .giveDetailsToVictim =>
        (a.personHurt && a.injuredRecipient) || (a.propertyDamaged && a.ownerRecipient)
    | .giveDetailsToOfficer => a.officer
    | .reportInjury => a.personHurt && !a.officer
    | .reportPropertyDamage => a.propertyDamaged && !a.ownerRecipient && !a.officer

/-- Section 23(3)(c) lists only paragraphs (a) to (e). -/
def listedInOffence : List Duty :=
  [.stop, .assist, .giveDetailsToVictim, .giveDetailsToOfficer, .reportInjury]

/-- Would omitting this requirement alone constitute the s 23(3) offence? -/
def offence (a : Accident) (d : Duty) : Bool :=
  a.personHurt && a.knewPersonHurt && owed a d && listedInOffence.contains d

theorem no_offence_when_nobody_hurt (a : Accident) (d : Duty) (h : a.personHurt = false) :
    offence a d = false := by simp [offence, h]

theorem property_report_never_enforced (a : Accident) : offence a .reportPropertyDamage = false := by
  have : listedInOffence.contains Duty.reportPropertyDamage = false := by decide
  simp only [offence, this, Bool.and_false]

def window : Accident := ⟨false, true, false, false, false, false, fun _ => true⟩
def child : Accident := ⟨true, false, true, true, false, false, fun _ => true⟩

theorem example_cases :
    owed window .stop = true ∧ offence window .stop = false ∧
    owed window .giveDetailsToVictim = false ∧ owed window .giveDetailsToOfficer = false ∧
    owed window .reportPropertyDamage = true ∧
    owed { window with ownerRecipient := true } .reportPropertyDamage = false ∧
    owed { window with officer := true } .reportPropertyDamage = false ∧
    offence child .stop = true ∧
    offence { child with knewPersonHurt := false } .stop = false ∧
    offence { child with practicable := fun d => d != .stop } .stop = false := by decide

#print axioms no_offence_when_nobody_hurt
#print axioms property_report_never_enforced
#print axioms example_cases
end B22_06
