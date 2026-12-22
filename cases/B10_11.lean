/-!
# Two of 1,000 co-op members can vote to transfer everything, but not amend by-laws

Provisions: Co-operative Societies Act 1979, s 56(1) (quorum: 20% or 30 members, whichever is less),
s 56(2) (after 30 minutes those present form a quorum, but cannot amend the by-laws, and need
two-thirds of those present), s 75(2) (transfer resolution: 75% of members present and voting).

Assumptions: s 56 applies to extraordinary general meetings; the meeting was properly called for the
transfer; every member present votes; the by-laws set no stricter rule. The Registrar must still
approve the transfer (s 75(6)); that step is outside the model.
-/
namespace B10_11

/-- s 56(1): the ordinary quorum. -/
def fullQuorum (members present : Nat) : Prop := members ≤ 5 * present ∨ 30 ≤ present

/-- s 56(2)(a): only a meeting with the ordinary quorum has power to amend the by-laws. -/
def mayAmendBylaws (members present : Nat) : Prop := fullQuorum members present

/-- s 56(2) and (2)(b) with s 75(2): the transfer resolution passes after the 30 minute wait. -/
def transferPasses (members present inFavour : Nat) : Prop :=
  1 ≤ present ∧ inFavour ≤ present ∧ 3 * present ≤ 4 * inFavour ∧
  (fullQuorum members present ∨ 2 * present ≤ 3 * inFavour)

/-- In every co-op with more than 5 × p members, p < 30 members who turn up and agree can pass the
transfer but cannot touch the by-laws. -/
theorem transfer_yes_bylaws_no (members p : Nat) (h1 : 1 ≤ p) (h2 : p < 30)
    (h3 : 5 * p < members) : transferPasses members p p ∧ ¬ mayAmendBylaws members p := by
  unfold transferPasses mayAmendBylaws fullQuorum
  omega

/-- The size of the co-op never matters to the transfer vote of a unanimous meeting. -/
theorem size_is_irrelevant (m₁ m₂ p : Nat) :
    transferPasses m₁ p p ↔ transferPasses m₂ p p := by
  unfold transferPasses fullQuorum
  omega

/-- Two members out of 1,000. -/
theorem two_of_a_thousand : transferPasses 1000 2 2 ∧ ¬ mayAmendBylaws 1000 2 :=
  transfer_yes_bylaws_no 1000 2 (by decide) (by decide) (by decide)

#print axioms transfer_yes_bylaws_no
#print axioms size_is_irrelevant
#print axioms two_of_a_thousand

end B10_11
