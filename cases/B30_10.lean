/-!
Racial insult at home: the private-talk defence never covers an insult to the person's face.
Provisions: Maintenance of Racial Harmony Act 2025, s 40(2) and s 40(5).
Assumptions: the insult is knowing; the good-faith defence in s 40(6) does not apply.
-/
namespace B30_10

/-- The facts the private-talk defence turns on. -/
structure Talk where
  /-- s 40(5)(a): private or domestic in nature. -/
  privateOrDomestic : Bool
  /-- s 40(5)(b): reasonably expected to be perceived only by the parties to it. -/
  onlyPartiesExpected : Bool
  /-- Whether the speaker could reasonably have expected the insulted person to perceive it. -/
  targetExpectedToHear : Bool

/-- s 40(5): all three paragraphs are needed for an offence under s 40(2). -/
def defence (t : Talk) : Bool :=
  t.privateOrDomestic && t.onlyPartiesExpected && !t.targetExpectedToHear

/-- However private the room, there is no defence if the target was expected to hear. -/
theorem to_the_face_never (p o : Bool) : defence ⟨p, o, true⟩ = false := by
  cases p <;> cases o <;> rfl

/-- In private talk confined to its parties, the defence turns only on whether the target would
hear. -/
theorem behind_the_back (h : Bool) : defence ⟨true, true, h⟩ = !h := by cases h <;> rfl

#print axioms to_the_face_never
#print axioms behind_the_back
end B30_10
