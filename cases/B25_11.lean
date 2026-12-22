/-!
# The Hindu Endowments Act has a quorum rule whose second half never applies

Provisions: Hindu Endowments Act 1968, ss 5(1), 12(1), 20(2), 20(3).

Assumptions: the Board has the size s 5(1) allows, three office holders plus 8 to 12 others; vacancies only make
it smaller. A committee's quorum of 6 is met only by its own members.
-/
namespace B25_11

/-- Section 5(1): Chairman, Vice-Chairman, Finance member and 8 to 12 others. -/
def BoardSize (n : Nat) : Prop := ∃ others, 8 ≤ others ∧ others ≤ 12 ∧ n = 3 + others

/-- Section 12(1): at least 7 members or one-third of the members, whichever is the greater. -/
def Quorum (n present : Nat) : Prop := 7 ≤ present ∧ n ≤ 3 * present

/-- Section 20(2): at least one Board member and at most 11 others. -/
def Committee (board others : Nat) : Prop := 1 ≤ board ∧ others ≤ 11

/-- Section 20(3): 6 members present; nobody outside the committee counts. -/
def CanMeet (board others : Nat) : Prop := ∃ present, 6 ≤ present ∧ present ≤ board + others

/-- For every lawful Board the one-third limb adds nothing: the quorum is simply 7. -/
theorem one_third_never_matters (n present : Nat) (h : BoardSize n) :
    Quorum n present ↔ 7 ≤ present := by
  obtain ⟨o, h1, h2, h3⟩ := h; unfold Quorum; omega

/-- The limb would first matter at 22 members, seven more than the Act allows. -/
theorem first_matters_at_22 (n : Nat) : (∃ p, 7 ≤ p ∧ ¬ Quorum n p) ↔ 22 ≤ n := by
  unfold Quorum
  exact ⟨fun ⟨p, h1, h2⟩ => by omega, fun h => ⟨7, by omega, by omega⟩⟩

/-- A committee can hold a valid meeting only if it has at least 6 members. -/
theorem can_meet_iff (b o : Nat) : CanMeet b o ↔ 6 ≤ b + o := by
  unfold CanMeet
  exact ⟨fun ⟨p, h1, h2⟩ => by omega, fun h => ⟨6, by omega, h⟩⟩

/-- One Board member and four others is a lawful committee that can never hold a valid meeting. -/
theorem lawful_committee_cannot_meet : Committee 1 4 ∧ ¬ CanMeet 1 4 := by
  rw [can_meet_iff]; unfold Committee; omega

#print axioms one_third_never_matters
#print axioms first_matters_at_22
#print axioms can_meet_iff
#print axioms lawful_committee_cannot_meet

end B25_11
