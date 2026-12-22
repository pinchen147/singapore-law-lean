/-!
# Knowingly withholding the directors' share register at an AGM can mean three years' jail

Provisions: Companies Act 1967, s 164(11) (register produced at the start of the annual general
meeting and kept open), s 164(17) (default: up to 3 years for an officer in default), s 408(3)
(officer in default means one who acts knowingly and wilfully), s 157(3)(b) (12 months).

Assumptions: the company actually holds an annual general meeting and must keep the register. Only
subsection (11) and the accuracy of the entries are modelled, not the rest of s 164.
-/
namespace B10_02

/-- What happened with the register at one annual general meeting. -/
structure Meeting where
  entriesAccurate : Bool
  producedAtStart : Bool
  keptOpen : Bool
  /-- s 408(3): the officer knowingly and wilfully committed or permitted the default. -/
  knowing : Bool

/-- s 164(1) and (11), as far as modelled. -/
def complies (m : Meeting) : Bool := m.entriesAccurate && m.producedAtStart && m.keptOpen

/-- s 164(17) with s 408(3): the officer's maximum jail in months. -/
def officerJail (m : Meeting) : Nat := if !complies m && m.knowing then 36 else 0

/-- s 157(3)(b): maximum jail in months for a director who breaches the duty to act honestly. -/
def honestyJail : Nat := 12

/-- A knowing failure to produce the register carries three times the honesty cap, whatever the
register says. -/
theorem not_produced (m : Meeting) (h : m.producedAtStart = false) (k : m.knowing = true) :
    officerJail m = 3 * honestyJail := by
  simp [officerJail, complies, h, k, honestyJail]

/-- The cap is the same for a perfect register left at the office as for a false one. -/
theorem accuracy_does_not_matter (a b o : Bool) :
    officerJail ⟨a, false, o, true⟩ = officerJail ⟨b, false, o, true⟩ := by
  cases a <;> cases b <;> cases o <;> rfl

/-- A merely forgetful officer is not an officer in default. -/
theorem forgetful_is_safe (m : Meeting) (k : m.knowing = false) : officerJail m = 0 := by
  simp [officerJail, k]

#print axioms not_produced
#print axioms accuracy_does_not_matter
#print axioms forgetful_is_safe

end B10_02
