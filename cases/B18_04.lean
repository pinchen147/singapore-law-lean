/-!
# Accessing and sharing one's own national health record

Health Information Act 2026, ss 3(4) and (5), 17, 30 and 40.
Only the patient's own access and the representative the patient chooses under
s 17(2)(c) are considered. People are numbered. The example assumes the page is
a direct reproduction outside the separate records excluded by s 3(5).
-/
namespace B18_04

structure Disclosure where
  discloser : Nat
  subject : Nat
  isUser : Bool              -- user or authorised individual of a user
  fromNationalSystem : Bool  -- system information or a full or substantial reproduction
  permittedByLaw : Bool      -- required or permitted by written law or court order
  subjectConsents : Bool
  provesDidNotKnow : Bool
  provesNoReasonToBelieve : Bool

/-- Section 40(6) requires proof on the balance of probabilities of both parts
of the defence concerning disclosure of the information or its reproduction. -/
def provesNoKnowledge (d : Disclosure) : Prop :=
  d.provesDidNotKnow = true ∧ d.provesNoReasonToBelieve = true

/-- Section 40(2), (4) to (7), with disclosure to someone else assumed. -/
def Offence (d : Disclosure) : Prop :=
  d.isUser = false ∧ d.fromNationalSystem = true ∧ d.permittedByLaw = false ∧
  ¬ provesNoKnowledge d

instance (d : Disclosure) : Decidable (Offence d) := by
  unfold Offence provesNoKnowledge
  infer_instance

/-- The two routes in this example. The age and capacity conditions apply
to the patient's appointment of a representative. -/
def MayAccess (person patient age : Nat) (hasCapacity : Prop)
    (authorised procedures directions restrictions : Nat → Prop) : Prop :=
  procedures person ∧ directions person ∧ restrictions person ∧
    (person = patient ∨ (21 ≤ age ∧ hasCapacity ∧ authorised person))

theorem whose_record_and_consent_are_irrelevant (d : Disclosure) (s : Nat) (c : Bool) :
    Offence { d with subject := s, subjectConsents := c } ↔ Offence d := Iff.rfl

/-- Li knowingly sends her own page without legal authority. -/
def liSendsPage : Disclosure where
  discloser := 1
  subject := 1
  isUser := false
  fromNationalSystem := true
  permittedByLaw := false
  subjectConsents := true
  provesDidNotKnow := false
  provesNoReasonToBelieve := false

/-- Li is 1 and her sister is 2. Both follow the prescribed procedure, and the
Minister's directions and any applicable restrictions allow each to see the page. -/
theorem sister_may_open_it_but_li_may_not_show_it
    (age : Nat) (capacity : Prop) (authorised procedures directions restrictions : Nat → Prop)
    (adult : 21 ≤ age) (capable : capacity) (authorises : authorised 2)
    (li : procedures 1 ∧ directions 1 ∧ restrictions 1)
    (sister : procedures 2 ∧ directions 2 ∧ restrictions 2) :
    MayAccess 1 1 age capacity authorised procedures directions restrictions ∧
    MayAccess 2 1 age capacity authorised procedures directions restrictions ∧
    Offence liSendsPage :=
  ⟨⟨li.1, li.2.1, li.2.2, Or.inl rfl⟩,
   ⟨sister.1, sister.2.1, sister.2.2, Or.inr ⟨adult, capable, authorises⟩⟩, by decide⟩

/-- Independently obtained words that merely match are outside s 40(2) by s 40(5). -/
theorem same_words_from_memory_are_fine :
    ¬ Offence { liSendsPage with fromNationalSystem := false } := by decide

#print axioms whose_record_and_consent_are_irrelevant
#print axioms sister_may_open_it_but_li_may_not_show_it
#print axioms same_words_from_memory_are_fine
end B18_04
