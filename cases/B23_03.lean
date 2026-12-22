/-!
# Read word for word, hiring a licensed builder can make you an unlicensed one

Provisions: Building Control Act 1989, s 8(1)(c) (developer must appoint a builder), s 29A(2)(c) (causing works to be
carried out counts as carrying them out), s 29A(2)(d) (works on a building for oneself are deemed the business of a
builder), s 29B(2) (no such business without a licence).

Assumptions: building works to which Part 5A applies, on a building, for the developer; no exemption under s 30; the
words "subject to the provisions of this Act" in s 29B(2) are not read as making room for s 8.
-/
namespace B23_03

/-- A person whose building works, on a building and for that person, have been carried out. -/
structure Developer where
  hasBuildersLicence : Bool
  worksPersonally : Bool
  appointsBuilder : Bool

/-- s 8(1)(c): the developer must appoint a builder. -/
def obeysSection8 (d : Developer) : Prop := d.appointsBuilder = true

/-- s 29A(2)(c): personally, or by causing it to be done. Appointing the builder who does it is causing it. -/
def carriesOut (d : Developer) : Prop := d.worksPersonally = true ∨ d.appointsBuilder = true

/-- s 29A(2)(d): carrying out works on a building for oneself is deemed to be the business of a builder. -/
def deemedInBusiness (d : Developer) : Prop := carriesOut d

/-- s 29B(2): in the business without a licence. -/
def breaksSection29B (d : Developer) : Prop := deemedInBusiness d ∧ d.hasBuildersLicence = false

theorem unlicensed_owner_cannot_obey_both (d : Developer) (h : d.hasBuildersLicence = false) :
    ¬ (obeysSection8 d ∧ ¬ breaksSection29B d) := by
  intro ⟨h8, hb⟩
  exact hb ⟨Or.inr h8, h⟩

theorem only_a_licensed_owner_can_obey_both (d : Developer) (h8 : obeysSection8 d) :
    ¬ breaksSection29B d ↔ d.hasBuildersLicence = true := by
  cases hl : d.hasBuildersLicence
  · simp only [breaksSection29B, hl, deemedInBusiness, carriesOut]
    simp [show d.appointsBuilder = true from h8]
  · simp [breaksSection29B, hl]

/-- Mr Tan does no work himself and appoints a builder, as s 8 requires. -/
theorem mr_tan : obeysSection8 ⟨false, false, true⟩ ∧ breaksSection29B ⟨false, false, true⟩ :=
  ⟨rfl, Or.inr rfl, rfl⟩

#print axioms unlicensed_owner_cannot_obey_both
#print axioms only_a_licensed_owner_can_obey_both
#print axioms mr_tan
end B23_03
