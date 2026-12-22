/-!
# On its words, ex-public officers hired as law clerks must swear they never were

Legal Profession Act 1966, s 78(1), (2), (3), (7)(a).

Assumptions: the work is in connection with the solicitor's practice; the solicitor knows the person's
past; s 78(7) is read literally, with no exception for someone already approved.
-/
namespace B20_09

/-- The person the solicitor wants to employ. -/
structure Applicant where
  /-- an advocate and solicitor or a qualified person -/
  lawyer : Bool
  /-- had been employed as a public officer -/
  exPublicOfficer : Bool
  /-- bankrupt, or in s 78(1)(a) to (f), or under a s 78(4) order -/
  listed : Bool
  /-- the Attorney-General has consented, s 78(2) -/
  agConsent : Bool
  /-- the court has consented, s 78(1) -/
  courtConsent : Bool

/-- s 78(1) to (3): may the solicitor employ this person, leaving the declaration aside? -/
def employmentAllowed (a : Applicant) : Prop :=
  (a.listed = true → a.courtConsent = true) ∧
  (a.exPublicOfficer = true → a.lawyer = true ∨ a.agConsent = true ∨ a.courtConsent = true)

/-- s 78(7): a declaration is needed from anyone who is not a lawyer or qualified person. -/
def declarationNeeded (a : Applicant) : Prop := a.lawyer = false

/-- s 78(7)(a): the declaration must show the person is in no listed class and "had not been employed as
a public officer". This is when it would be true. -/
def declarationTrue (a : Applicant) : Prop := a.listed = false ∧ a.exPublicOfficer = false

/-- The applicant can meet the section honestly: allowed, and any declaration needed is true. -/
def honestlyEmployable (a : Applicant) : Prop :=
  employmentAllowed a ∧ (declarationNeeded a → declarationTrue a)

/-- No former public officer who is not a lawyer can meet it, whatever consents were given. -/
theorem consent_never_helps (a : Applicant) (hl : a.lawyer = false)
    (hp : a.exPublicOfficer = true) : ¬ honestlyEmployable a := by
  intro h
  have := (h.2 hl).2
  rw [hp] at this
  exact Bool.noConfusion this

/-- For non-lawyers both consent routes are idle: only those who never needed consent get through. -/
theorem non_lawyer_iff (a : Applicant) (hl : a.lawyer = false) :
    honestlyEmployable a ↔ a.listed = false ∧ a.exPublicOfficer = false := by
  constructor
  · intro h; exact h.2 hl
  · intro h
    exact ⟨⟨by simp [h.1], by simp [h.2]⟩, fun _ => h⟩

/-- A former government clerk with the Attorney-General's consent: allowed by s 78(2), stuck at s 78(7). -/
theorem example_clerk :
    employmentAllowed ⟨false, true, false, true, false⟩ ∧
    ¬ honestlyEmployable ⟨false, true, false, true, false⟩ :=
  ⟨by simp [employmentAllowed], consent_never_helps _ rfl rfl⟩

#print axioms consent_never_helps
#print axioms non_lawyer_iff
#print axioms example_clerk
end B20_09
