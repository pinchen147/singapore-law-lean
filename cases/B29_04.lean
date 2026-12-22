/-!
# Read literally, one 'or' in the scooter law excuses a complete lie

Provisions: Small Motorised Vehicles (Safety) Act 2020, s 13(1) and (2).
Assumptions: "or" in s 13(2) is read literally, so either limb alone is enough; the statement was
made to the Authority in connection with an import approval, as s 13(1)(a) and (d) require.
-/
namespace B29_04

structure Statement where
  falseInfo : Bool
  falseMaterially : Bool
  omits : Bool
  omitsMaterially : Bool
  knewOrShouldHave : Bool

/-- s 13(1)(b) and (c). -/
def s13_1 (s : Statement) : Bool := (s.falseInfo || s.omits) && s.knewOrShouldHave

/-- s 13(2) as written: (a) not materially false, OR (b) no material omission. -/
def exceptionAsWritten (s : Statement) : Bool := !s.falseMaterially || !s.omitsMaterially

/-- s 13(2) if the two limbs were joined by "and". -/
def exceptionWithAnd (s : Statement) : Bool := !s.falseMaterially && !s.omitsMaterially

def offence (s : Statement) : Bool := s13_1 s && !exceptionAsWritten s
def offenceWithAnd (s : Statement) : Bool := s13_1 s && !exceptionWithAnd s

/-- As written, only a statement with BOTH faults can be an offence. -/
theorem offence_needs_both_faults (s : Statement) (h : offence s = true) :
    s.falseMaterially = true ∧ s.omitsMaterially = true := by
  simp [offence, exceptionAsWritten] at h; exact h.2

theorem complete_lie_is_excused (s : Statement) (h : s.omitsMaterially = false) :
    offence s = false := by
  simp [offence, exceptionAsWritten, h]

theorem truthful_half_story_is_excused (s : Statement) (h : s.falseMaterially = false) :
    offence s = false := by
  simp [offence, exceptionAsWritten, h]

/-- "Top speed 25 km/h" when the maker knows it is 60: false, material, nothing left out. -/
theorem example_scooter :
    offence ⟨true, true, false, false, true⟩ = false ∧
    offenceWithAnd ⟨true, true, false, false, true⟩ = true := by decide

#print axioms offence_needs_both_faults
#print axioms complete_lie_is_excused
#print axioms truthful_half_story_is_excused
#print axioms example_scooter
end B29_04
