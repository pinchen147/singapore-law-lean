/-!
# Using a maintenance enforcement officer's report in one's own case

Women's Charter 1961, ss 89 and 91S(1)(b) and (2) to (5), inserted by
Family Justice Reform Act 2023, s 24.

The model tests only s 91S(1)(b). Consent means written consent.
No permission is implied from s 89(2). Rules and regulations add no exception.
Each act is classified by its statutory context. Arguing one's own case alone
does not also serve any listed purpose.
-/
namespace B17_03

inductive Purpose
  | complyWithDirection       -- s 91S(3)(a) or (b), specified directions and orders only
  | shareOnPlatform           -- s 91S(3)(c), prescribed platform for s 86(4)(b)
  | assessFinancialAid        -- s 91S(3)(d)(i)
  | conductConciliation       -- s 91S(3)(d)(ii), including facilitation under s 88
  | prepareReport             -- s 91S(3)(d)(iii), officer using the report for s 89
  | assistPreparation (authorised requested : Bool)
  | administerOrder           -- s 91S(3)(d)(iv), s 91B(1)(e) only
  | submitInLaterProceedings  -- s 91S(3)(e), s 91(2) or (3)
  | helpPrincipal             -- qualifying officer, employee or agent acting under s 91S(4)
  | partyArguingOwnCase
  | other
  deriving DecidableEq

/-- For assistance, the Minister or a delegate must authorise the support
and a maintenance enforcement officer must request it (s 91S(5)). -/
def qualifies : Purpose → Bool
  | .assistPreparation authorised requested => authorised && requested
  | .partyArguingOwnCase | .other => false
  | .complyWithDirection | .shareOnPlatform | .assessFinancialAid | .conductConciliation
  | .prepareReport | .administerOrder | .submitInLaterProceedings | .helpPrincipal => true

def excused (p : Purpose) (goodFaith reasonableCare : Bool) : Prop :=
  goodFaith = true ∧ reasonableCare = true ∧ qualifies p = true

structure Act where
  purpose : Purpose
  applicantConsents : Bool
  respondentConsents : Bool
  publiclyAvailable : Bool
  goodFaith : Bool
  reasonableCare : Bool

def offence (a : Act) : Prop :=
  ¬ (a.applicantConsents = true ∧ a.respondentConsents = true) ∧
  a.publiclyAvailable = false ∧ ¬ excused a.purpose a.goodFaith a.reasonableCare

theorem party_not_excused (g r : Bool) : ¬ excused .partyArguingOwnCase g r := by
  simp [excused, qualifies]

theorem party_offence_iff (c1 c2 g r : Bool) :
    offence ⟨.partyArguingOwnCase, c1, c2, false, g, r⟩ ↔ ¬ (c1 = true ∧ c2 = true) := by
  simp [offence, party_not_excused]

theorem own_consent_not_enough (c g r : Bool) :
    offence ⟨.partyArguingOwnCase, c, false, false, g, r⟩ := by
  simp [offence, party_not_excused]

/-- The officer uses the report under s 89 in good faith and with reasonable care. -/
theorem officer_never (c1 c2 pub : Bool) :
    ¬ offence ⟨.prepareReport, c1, c2, pub, true, true⟩ := by
  simp [offence, excused, qualifies]

#print axioms party_not_excused
#print axioms party_offence_iff
#print axioms own_consent_not_enough
#print axioms officer_never
end B17_03
