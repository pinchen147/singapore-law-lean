/-!
# A careless throw can cost your HDB flat. A murder conviction alone falls outside ground (m)

Provisions: Housing and Development Act 1959, s 63(1)(m); Penal Code 1871, ss 302(1), 304A, 323, 336, 337, 338.

Assumptions: the thrower is convicted only of the offence named; the thing came from an HDB property; the person
convicted is the owner, the spouse or an authorised occupier above 14; the conviction is on or after 1 March 1984.
The flat was sold subject to Part 4 and there is no exemption. The murder example
concerns an adult at the time of the offence, with no bar to the death penalty.
Only ground (m) is modelled. Other grounds in s 63(1), and re-entry under s 62, may still apply.
-/
namespace B25_01

/-- The Penal Code offences compared, by section. -/
inductive Offence
  | murder302 | hurt323
  | deathRash304A | deathNegligent304A | dangerRash336 | dangerNegligent336
  | hurtRash337 | hurtNegligent337 | grievousRash338 | grievousNegligent338
  deriving DecidableEq

open Offence

/-- The two unlisted convictions. Actual intent cannot be read off this classification (ss 26E and 26F). -/
def murderOrHurt323 : Offence → Bool
  | murder302 | hurt323 => true
  | _ => false

/-- The section each offence sits in (304 stands for 304A). -/
def sectionOf : Offence → Nat
  | murder302 => 302 | hurt323 => 323
  | deathRash304A | deathNegligent304A => 304
  | dangerRash336 | dangerNegligent336 => 336
  | hurtRash337 | hurtNegligent337 => 337
  | grievousRash338 | grievousNegligent338 => 338

/-- Section 63(1)(m): convicted "under section 304A, 336, 337 or 338" for throwing a thing from HDB property. -/
def groundM (o : Offence) (thrownFromHDB : Bool) : Bool :=
  thrownFromHDB && [304, 336, 337, 338].contains (sectionOf o)

inductive Punishment
  | prison (months : Nat)
  | death

/-- Heaviest punishment in the Penal Code for each offence, fines left out. -/
def heaviest : Offence → Punishment
  | murder302 => .death
  | hurt323 => .prison 36
  | deathRash304A => .prison 60 | deathNegligent304A => .prison 24
  | dangerRash336 => .prison 6 | dangerNegligent336 => .prison 3
  | hurtRash337 => .prison 12 | hurtNegligent337 => .prison 6
  | grievousRash338 => .prison 48 | grievousNegligent338 => .prison 24

def heavier : Punishment → Punishment → Bool
  | .death, .prison _ => true
  | .prison a, .prison b => decide (b < a)
  | _, .death => false

/-- For a throw from HDB property, only ss 302 and 323 fall outside the list among these convictions. -/
theorem ground_iff_listed (o : Offence) : groundM o true = !murderOrHurt323 o := by
  cases o <;> decide

/-- The maximum for murder is heavier than each listed maximum. -/
theorem murder_heavier_than_every_listed (o : Offence) (h : groundM o true = true) :
    heavier (heaviest murder302) (heaviest o) = true := by
  cases o <;> first | rfl | exact absurd h (by decide)

/-- Section 336(b) is listed. Section 323 has a higher maximum prison term and is absent. -/
theorem section336b_listed_323_excluded :
    groundM dangerNegligent336 true = true ∧ groundM hurt323 true = false ∧
    heavier (heaviest hurt323) (heaviest dangerNegligent336) = true := by decide

#print axioms ground_iff_listed
#print axioms murder_heavier_than_every_listed
#print axioms section336b_listed_323_excluded

end B25_01
