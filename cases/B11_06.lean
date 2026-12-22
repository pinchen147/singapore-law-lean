/-!
# Bribing for a liquidator's job is fined less than omitting "in liquidation"

Provisions: Insolvency, Restructuring and Dissolution Act 2018, ss 194(1), 194(3) and 235.

Assumptions: ordinary winding up (in the simplified programme s 250L(2) switches off s 194(3)); only the
maximum penalties in these two sections are compared, leaving out the s 194 default penalty and other
laws. Section 235 offers a fine OR jail, not both.
-/
namespace B11_06

inductive Offence
  /-- s 235: giving or offering value to a member or creditor to become liquidator. -/
  | buyingTheJob
  /-- s 194(3): default in adding the words "in liquidation". -/
  | missingWords
  deriving DecidableEq

/-- A sentence made up of a fine in dollars and jail in months. -/
structure Sentence where
  fine : Nat
  jail : Nat

/-- The sentences each section permits. -/
def permitted : Offence → Sentence → Prop
  | .buyingTheJob, s => (s.fine ≤ 2000 ∧ s.jail = 0) ∨ (s.fine = 0 ∧ s.jail ≤ 6)
  | .missingWords, s => s.fine ≤ 10000 ∧ s.jail = 0

/-- Every fine between $2,001 and $10,000 is open for the missing words and closed for the bribe. -/
theorem fines_only_for_the_slip (x : Nat) (lo : 2000 < x) (hi : x ≤ 10000) :
    permitted .missingWords ⟨x, 0⟩ ∧ ∀ j, ¬ permitted .buyingTheJob ⟨x, j⟩ := by
  refine ⟨⟨hi, rfl⟩, fun j h => ?_⟩
  cases h with
  | inl h => exact absurd h.1 (by simpa using lo)
  | inr h => exact absurd h.1 (by simp; omega)

/-- The caveat: only the bribe can lead to jail. -/
theorem jail_only_for_the_bribe (s : Sentence) (h : 0 < s.jail) :
    ¬ permitted .missingWords s ∧ permitted .buyingTheJob ⟨0, 6⟩ := by
  refine ⟨fun hs => ?_, Or.inr ⟨rfl, Nat.le_refl 6⟩⟩
  have := hs.2
  omega

#print axioms fines_only_for_the_slip
#print axioms jail_only_for_the_bribe

end B11_06
