/-!
# As written, reading the officer's report on your own maintenance case can be criminal

Provisions: Women's Charter 1961, s 91S(1)(b), (2), (3) and (4), inserted by the Family Justice
Reform Act 2023, s 24.

Assumptions
* The words are applied exactly; no permission is implied from s 89(2).
* Regulations and the Family Justice Rules add no exception (not checked).
-/
namespace B17_03

/-- Reasons for accessing, using or disclosing a report. All but the last are the ones the
section excuses. -/
inductive Purpose
  | assessFinancialAid        -- s 91S(3)(d)(i)
  | conductConciliation       -- s 91S(3)(d)(ii)
  | prepareReport             -- s 91S(3)(d)(iii)
  | administerOrder           -- s 91S(3)(d)(iv)
  | submitInLaterProceedings  -- s 91S(3)(e)
  | obeyCourtOrDirection      -- s 91S(3)(a), (b) and (4)
  | partyArguingOwnCase
  deriving DecidableEq

/-- s 91S(3) and (4): the purposes that take a person out of the offence. -/
def excused : List Purpose :=
  [.assessFinancialAid, .conductConciliation, .prepareReport, .administerOrder,
   .submitInLaterProceedings, .obeyCourtOrDirection]

structure Act where
  purpose : Purpose
  applicantConsents : Bool
  respondentConsents : Bool
  publiclyAvailable : Bool

/-- s 91S(1)(b) subject to (2), (3) and (4). -/
def offence (a : Act) : Prop :=
  ¬ (a.applicantConsents = true ∧ a.respondentConsents = true) ∧
  a.publiclyAvailable = false ∧ a.purpose ∉ excused

/-- The parties' own use of the report is not on the list. -/
theorem party_not_excused : Purpose.partyArguingOwnCase ∉ excused := by decide

/-- A party who uses an unpublished report on her own case escapes only if both sides consent. -/
theorem party_offence_iff (c1 c2 : Bool) :
    offence ⟨.partyArguingOwnCase, c1, c2, false⟩ ↔ ¬ (c1 = true ∧ c2 = true) := by
  simp [offence, party_not_excused]

/-- The other side can block it alone: the applicant's own consent never suffices. -/
theorem own_consent_not_enough (c : Bool) :
    offence ⟨.partyArguingOwnCase, c, false, false⟩ := by
  simp [offence, party_not_excused]

/-- The officer who writes the report commits no offence, whoever consents. -/
theorem officer_never (c1 c2 pub : Bool) : ¬ offence ⟨.prepareReport, c1, c2, pub⟩ := by
  simp [offence, excused]

#print axioms party_not_excused
#print axioms party_offence_iff
#print axioms own_consent_not_enough
#print axioms officer_never
end B17_03
