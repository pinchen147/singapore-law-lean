/-!
# As written, park law forbids swatting a mosquito in the Botanic Gardens

Provisions: Parks and Trees Act 2005, ss 2 ("animal"), 9(2), 9(5); Penal Code 1871, ss 40(2), 95.

Assumptions: swatting is an "activity"; the person knows it will kill the insect; no order under s 58 exempts it.
The general "slight harm" exception in the Penal Code reaches offences under other Acts, so it is an input here.
-/
namespace B27_05

inductive Creature
  | man | otherMammal | bird | reptile | amphibian | fish | insect | otherCreature
  deriving DecidableEq

/-- Section 2: any living creature, vertebrate or invertebrate, other than man. -/
def IsAnimal (c : Creature) : Prop := c ≠ .man

structure Act where
  inParkOrReserve : Prop
  target : Creature
  knowsItKills : Prop
  hasApproval : Prop         -- section 12 approval
  onDuty : Prop              -- section 9(5): officers and their helpers on duty
  harmTooSlight : Prop       -- Penal Code s 95

/-- Section 9(2). Unlike subsections (1) and (3), it has no "except with the approval of the Commissioner". -/
def Forbidden (a : Act) : Prop :=
  a.inParkOrReserve ∧ IsAnimal a.target ∧ a.knowsItKills ∧ ¬ a.onDuty

/-- An offence, once the general exception is counted. -/
def Offence (a : Act) : Prop := Forbidden a ∧ ¬ a.harmTooSlight

/-- A visitor in the park who knowingly kills any creature but a human breaks s 9(2), with or without approval. -/
theorem every_creature_covered (c : Creature) (h : c ≠ .man) (approval slight : Prop) :
    Forbidden ⟨True, c, True, approval, False, slight⟩ := by
  simp [Forbidden, IsAnimal, h]

/-- The same swat outside the park is not covered. -/
theorem outside_not_covered (c : Creature) (approval slight : Prop) :
    ¬ Forbidden ⟨False, c, True, approval, False, slight⟩ := by simp [Forbidden]

/-- For a visitor swatting a mosquito in the park, the only way out is the "slight harm" exception. -/
theorem only_slight_harm_saves (approval slight : Prop) :
    Offence ⟨True, .insect, True, approval, False, slight⟩ ↔ ¬ slight := by
  simp [Offence, Forbidden, IsAnimal]

#print axioms every_creature_covered
#print axioms outside_not_covered
#print axioms only_slight_harm_saves

end B27_05
