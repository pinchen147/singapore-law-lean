/-!
# A small salvage claim can be forced into the High Court, then denied costs

Merchant Shipping Act 1995, s 168(1), (2); High Court (Admiralty Jurisdiction) Act 1961, s 3(1)(i).

Assumptions: the dispute is not settled by agreement or arbitration; the claimant recovers no more than
was claimed; "costs" are the claimant's own costs of the claim. Whole dollars.
-/
namespace B26_04

structure Dispute where
  consent : Bool
  valueSaved : Nat
  claimed : Nat

inductive Court | district | high
deriving DecidableEq

/-- s 168(1): all three conditions, joined by "and", are needed for the District Court. -/
def forum (d : Dispute) : Court :=
  if d.consent = true ∧ d.valueSaved ≤ 50000 ∧ d.claimed ≤ 50000 then .district else .high

/-- s 168(2): in the High Court, costs need a recovery above $50,000 or a certificate. -/
def highCourtCosts (recovered : Nat) (certified : Bool) : Prop :=
  50000 < recovered ∨ certified = true

/-- If valuable property was saved, every claim of $50,000 or less must go to the High Court and, even
if won in full, carries no costs unless the judge certifies the case. -/
theorem forced_then_denied (d : Dispute) (hv : 50000 < d.valueSaved) (hc : d.claimed ≤ 50000)
    (recovered : Nat) (hr : recovered ≤ d.claimed) :
    forum d = .high ∧ ¬ highCourtCosts recovered false := by
  constructor
  · have : ¬ d.valueSaved ≤ 50000 := by omega
    simp [forum, this]
  · simp only [highCourtCosts, Bool.false_eq_true, or_false]; omega

/-- However small the property and claim, the other side can cause this by not consenting. -/
theorem refusal_forces_high_court (value claimed : Nat) : forum ⟨false, value, claimed⟩ = .high := by
  simp [forum]

/-- A $2,000,000 yacht and a $40,000 claim won in full: High Court, no costs. $50,001 brings costs. -/
theorem example_yacht :
    forum ⟨true, 2000000, 40000⟩ = .high ∧ ¬ highCourtCosts 40000 false ∧ highCourtCosts 50001 false := by
  unfold highCourtCosts; decide

#print axioms forced_then_denied
#print axioms refusal_forces_high_court
#print axioms example_yacht
end B26_04
