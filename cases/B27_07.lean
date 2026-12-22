/-!
# Under the spying law, base photos from aircraft lose a protection that ground photos get

Provisions: Official Secrets Act 1935, ss 3(2) and its proviso, 3(3).

Assumptions: the place in the picture is a "prohibited place"; the law of Singapore applies to the flight. "Proved"
means proved in court by the side named. Only s 3(2) is modelled. The harmful-purpose
offence in s 3(1) and the photography ban in the Infrastructure Protection Act 2017, s 29 are not; either may catch a
ground photo.
-/
namespace B27_07

inductive Vantage
  | insidePlace | outsideOnGround | aircraft
  deriving DecidableEq

structure Photo where
  vantage : Vantage
  permit : Prop              -- section 3(3)
  accusedProvesHarmless : Prop
  harmfulIntentProved : Prop

/-- The proviso: outside the place, no offence unless harmful intent is proved. It never covers aircraft. -/
def ProvisoProtects (p : Photo) : Prop :=
  p.vantage = .outsideOnGround ∧ ¬ p.harmfulIntentProved

/-- An offence under section 3(2) only. -/
def Offence (p : Photo) : Prop :=
  ¬ p.permit ∧ ¬ p.accusedProvesHarmless ∧ ¬ ProvisoProtects p

/-- With no evidence of intent either way, the ground photo is no offence and the aircraft photo is one. -/
theorem silence_decides :
    ¬ Offence ⟨.outsideOnGround, False, False, False⟩ ∧ Offence ⟨.aircraft, False, False, False⟩ := by
  simp [Offence, ProvisoProtects]

/-- From an aircraft, the prosecution's proof of intent is irrelevant: everything turns on the photographer's proof. -/
theorem aircraft_iff (harmless intent : Prop) :
    Offence ⟨.aircraft, False, harmless, intent⟩ ↔ ¬ harmless := by
  simp [Offence, ProvisoProtects]

/-- From the ground outside, there is no offence unless harmful intent is proved. -/
theorem ground_needs_intent (permit harmless intent : Prop)
    (h : Offence ⟨.outsideOnGround, permit, harmless, intent⟩) : intent := by
  simp [Offence, ProvisoProtects] at h; exact h.2.2

/-- An aircraft passenger is treated exactly like someone photographing from inside the base. -/
theorem aircraft_same_as_inside (permit harmless intent : Prop) :
    Offence ⟨.aircraft, permit, harmless, intent⟩ ↔ Offence ⟨.insidePlace, permit, harmless, intent⟩ := by
  simp [Offence, ProvisoProtects]

#print axioms silence_decides
#print axioms aircraft_iff
#print axioms ground_needs_intent
#print axioms aircraft_same_as_inside

end B27_07
