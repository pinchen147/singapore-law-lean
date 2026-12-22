/-!
# Until July 2025, one illegal gun could bring two very different sentences

Provisions: Arms and Explosives Act 1913, s 13(1)(a), (3); Arms Offences Act 1973, ss 2, 3(1), 11
(both in the 2020 Revised Edition).

Assumptions: one firearm that is a "gun" under the first Act and an "arm" under the second; no
exemption; no earlier scheduled offence; the accused can lawfully be caned. This is history: the Guns, Explosives and
Weapons Control Act 2021 replaced both rules on 1 July 2025. Terms in months.
-/
namespace B18_07

structure Possession where
  hasGun : Bool
  licensed : Bool

/-- s 13(1)(a), (3) of the 1913 Act. -/
def Offence1913 (p : Possession) : Prop := p.hasGun = true ∧ p.licensed = false

/-- s 2 of the 1973 Act: "possession or control contrary to the provisions of" the 1913 Act. -/
def Offence1973 (p : Possession) : Prop := p.hasGun = true ∧ Offence1913 p

structure Sentence where
  months : Nat
  strokes : Nat

/-- s 13(3): up to 3 years, no caning. -/
def Lawful1913 (s : Sentence) : Prop := s.months ≤ 36 ∧ s.strokes = 0

/-- s 3(1): 5 to 10 years and at least 6 strokes. -/
def Lawful1973 (s : Sentence) : Prop := 60 ≤ s.months ∧ s.months ≤ 120 ∧ 6 ≤ s.strokes

/-- The two offences are made out by exactly the same facts. -/
theorem same_facts (p : Possession) : Offence1913 p ↔ Offence1973 p :=
  ⟨fun h => ⟨h.1, h⟩, fun h => h.2⟩

/-- No sentence is lawful under both Acts. -/
theorem no_common_sentence (s : Sentence) : ¬ (Lawful1913 s ∧ Lawful1973 s) := by
  rintro ⟨h, h'⟩
  have := h.1
  have := h'.1
  omega

/-- Any prison term under the 1973 Act is at least 2 years longer than any under the 1913 Act. -/
theorem at_least_two_years_apart (a b : Sentence) (ha : Lawful1913 a) (hb : Lawful1973 b) :
    a.months + 24 ≤ b.months := by
  have := ha.1
  have := hb.1
  omega

#print axioms same_facts
#print axioms no_common_sentence
#print axioms at_least_two_years_apart
end B18_07
