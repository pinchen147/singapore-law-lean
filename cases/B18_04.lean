/-!
# A 2026 Act, not yet started, seems to bar showing others your own national health record

Provisions: Health Information Act 2026, ss 3(5), 17(1), 17(2)(c), 40(2), 40(5), 40(6), 40(7).

Assumptions: the discloser is not a user or an authorised individual of a user; no regulation, other
written law or court order permits the disclosure; the extract is not part of a separate record or
medical record that takes it outside s 3(5). People are numbered.
-/
namespace B18_04

structure Disclosure where
  discloser : Nat
  subject : Nat              -- the person the information is about
  isUser : Bool              -- user or authorised individual of a user
  fromNationalSystem : Bool  -- accessible health information, s 3(4); not merely matching, s 40(5)
  permittedByLaw : Bool      -- s 40(2), "required or permitted ... or by an order of court"
  subjectConsents : Bool
  provesNoKnowledge : Bool   -- s 40(6)
  deriving DecidableEq

/-- s 40(2) with s 40(5), (6). By s 40(7) consent is no defence, so it does not appear here. -/
def Offence (d : Disclosure) : Prop :=
  d.isUser = false ∧ d.fromNationalSystem = true ∧ d.permittedByLaw = false ∧
  d.provesNoKnowledge = false

instance (d : Disclosure) : Decidable (Offence d) := by unfold Offence; infer_instance

/-- s 17(1), (2)(c): who may open adult P's record as a patient or as P's chosen representative. -/
def MayAccess (person p : Nat) (authorisedByP : Nat → Bool) : Prop :=
  person = p ∨ authorisedByP person = true

/-- The offence never depends on whose record it is, nor on whether that person agrees. -/
theorem whose_record_and_consent_are_irrelevant (d : Disclosure) (s : Nat) (c : Bool) :
    Offence { d with subject := s, subjectConsents := c } ↔ Offence d := Iff.rfl

/-- Li (1) may open her record and may authorise her sister (2) to open it for her, but showing
her sister the same page herself is an offence. -/
theorem sister_may_open_it_but_li_may_not_show_it :
    MayAccess 1 1 (· == 2) ∧ MayAccess 2 1 (· == 2) ∧
    Offence ⟨1, 1, false, true, false, true, false⟩ :=
  ⟨Or.inl rfl, Or.inr rfl, by decide⟩

/-- The same words from another source are no offence (s 40(5)). -/
theorem same_words_from_memory_are_fine :
    ¬ Offence ⟨1, 1, false, false, false, true, false⟩ := by decide

#print axioms whose_record_and_consent_are_irrelevant
#print axioms sister_may_open_it_but_li_may_not_show_it
#print axioms same_words_from_memory_are_fine
end B18_04
