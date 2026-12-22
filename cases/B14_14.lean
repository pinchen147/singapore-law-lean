/-!
# As written, adults need official approval to publish their own childhood protection story

Provisions: Children and Young Persons Act 1993, s 111(1)(a)(i), (iii) and (b), s 111(4).

Assumptions: "a person" includes the protected person, as the section makes no exception. Only the
investigation and care grounds of s 111(1)(a) are modelled.
-/
namespace B14_14

/-- A publication. People are numbers, so that writer and subject can be the same person. -/
structure Post where
  writer : Nat
  subject : Nat
  subjectAgeNow : Nat
  /-- It identifies the subject as a child who was investigated or taken into care under the Act. -/
  identifiesAsProtected : Bool
  approved : Bool

/-- s 111(1)(a) while the subject is under 18, and s 111(1)(b) "even after" 18. -/
def Banned (p : Post) : Prop :=
  p.identifiesAsProtected = true ∧ p.approved = false ∧
    (p.subjectAgeNow < 18 ∨ 18 ≤ p.subjectAgeNow)

/-- Who writes it makes no difference, so writing about yourself is no exception. -/
theorem writer_is_irrelevant (p : Post) (w : Nat) :
    Banned { p with writer := w } ↔ Banned p := Iff.rfl

/-- The ban never runs out: it applies to one's own story at every age. -/
theorem own_story_at_any_age (me age : Nat) : Banned ⟨me, me, age, true, false⟩ := by
  simp [Banned]; omega

/-- Approval is the only way out in s 111(1). -/
theorem approval_is_the_only_way (p : Post) (h : p.identifiesAsProtected = true) :
    ¬ Banned p ↔ p.approved = true := by
  have a : p.subjectAgeNow < 18 ∨ 18 ≤ p.subjectAgeNow := by omega
  cases hp : p.approved <;> simp [Banned, h, hp, a]

#print axioms writer_is_irrelevant
#print axioms own_story_at_any_age
#print axioms approval_is_the_only_way
end B14_14
