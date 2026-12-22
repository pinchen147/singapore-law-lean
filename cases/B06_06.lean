/-!
# Loan shark's taped-up note can mean compulsory caning; a phoned death threat alone doesn't

Provisions: Moneylenders Act 2008, s 47(3), (4) and (7).

Assumptions: conviction under s 47(1) or (2); an offender who can be caned (Criminal Procedure Code 2010,
s 325(1)); the note is found to deface the property.
-/
namespace B06_06

/-- A range of cane strokes. `min = 0` means the court need not order any. -/
structure Strokes where
  min : Nat
  max : Nat
  deriving DecidableEq

/-- s 47(3): strokes by whether it is a repeat conviction, hurt was caused, and property was damaged. -/
def s47 : (repeated hurt damage : Bool) → Strokes
  | false, false, false => ⟨0, 6⟩
  | false, false, true => ⟨3, 6⟩
  | false, true, false => ⟨5, 8⟩
  | false, true, true => ⟨6, 12⟩
  | true, false, false => ⟨0, 12⟩
  | true, false, true => ⟨5, 10⟩
  | true, true, false => ⟨6, 12⟩
  | true, true, true => ⟨9, 18⟩

/-- What a collector does. Threats carry how grave the threat is, which s 47(3) never asks about. -/
inductive Act where
  | phoneThreat (gravity : Nat)
  | writtenThreat (gravity : Nat)
  | notice
  | pen
  | paintCoffeeOrSoyaSauce
  | fire

/-- s 47(7): acts deemed to damage property when they deface or damage it. -/
def deemedDamage : Act → Bool
  | .phoneThreat _ | .writtenThreat _ => false
  | .notice | .pen | .paintCoffeeOrSoyaSauce | .fire => true

/-- Strokes when nobody is hurt and nothing else is damaged. -/
def strokes (repeated : Bool) (a : Act) : Strokes := s47 repeated false (deemedDamage a)

/-- However grave the threat, caning stays optional, for first and repeat offenders. -/
theorem threat_never_compulsory (r : Bool) (g : Nat) : (strokes r (.phoneThreat g)).min = 0 := by
  cases r <;> rfl

/-- Proven damage always brings a compulsory minimum of at least 3 strokes. -/
theorem damage_always_compulsory (r h : Bool) : 3 ≤ (s47 r h true).min := by
  cases r <;> cases h <;> decide

/-- The note has a higher minimum than any threat, however grave. -/
theorem note_beats_every_threat (r : Bool) (g : Nat) :
    (strokes r (.phoneThreat g)).min < (strokes r .notice).min := by
  cases r <;> exact Nat.zero_lt_succ _

theorem first_offence_numbers (g : Nat) :
    strokes false (.phoneThreat g) = ⟨0, 6⟩ ∧ strokes false .notice = ⟨3, 6⟩ := ⟨rfl, rfl⟩

#print axioms threat_never_compulsory
#print axioms damage_always_compulsory
#print axioms note_beats_every_threat
#print axioms first_offence_numbers
end B06_06
