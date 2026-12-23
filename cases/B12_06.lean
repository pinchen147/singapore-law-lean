/-!
# As written, a trade union with six members left cannot validly dissolve itself

Provisions: Trade Unions Act 1940, s 42(1) and (2).

Assumptions
* The 7 signatories are 7 different people, each a member when signing.
* The Registrar cannot register a notice with fewer signatures; s 42 gives no power to waive them.
* The secretary may be one of the 7, which is the reading kindest to the union.
* Only the member signatures for voluntary dissolution are tested. The secretary's signature,
  compliance with the rules, the secret ballot, filing and registration are separate requirements.
-/
namespace B12_06

/-- s 42(1): seven different signatories, all drawn from the members. -/
def SevenMemberSignatures {P : Type} (members signers : List P) : Prop :=
  signers.Nodup ∧ signers.length = 7 ∧ ∀ s ∈ signers, s ∈ members

/-- Can seven different members be selected to sign under s 42(1)? -/
def CanSupplySigners {P : Type} (members : List P) : Prop := ∃ signers, SevenMemberSignatures members signers

/-- Different people drawn from a list cannot outnumber the list. -/
theorem nodup_length_le {P : Type} [DecidableEq P] :
    ∀ (s m : List P), s.Nodup → (∀ x ∈ s, x ∈ m) → s.length ≤ m.length := by
  intro s
  induction s with
  | nil => intro m _ _; exact Nat.zero_le _
  | cons a t ih =>
    intro m hn hs
    have hn' := List.nodup_cons.mp hn
    have ham : a ∈ m := hs a List.mem_cons_self
    have ht : ∀ x ∈ t, x ∈ m.erase a := by
      intro x hx
      have hne : x ≠ a := fun h => hn'.1 (h ▸ hx)
      exact (List.mem_erase_of_ne hne).mpr (hs x (List.mem_cons_of_mem a hx))
    have h1 := ih (m.erase a) hn'.2 ht
    have h2 := List.length_erase_of_mem ham
    have h3 : 0 < m.length := List.length_pos_of_mem ham
    simp only [List.length_cons]
    omega

/-- Fewer than 7 members cannot supply 7 distinct member signatures. -/
theorem small_union_stuck {P : Type} [DecidableEq P] (members : List P)
    (h : members.length < 7) : ¬ CanSupplySigners members := by
  rintro ⟨s, hn, hl, hs⟩
  have := nodup_length_le s members hn hs
  omega

/-- A list of at least 7 distinct members supplies 7 distinct signers. -/
theorem seven_is_enough {P : Type} (members : List P) (hn : members.Nodup)
    (h : 7 ≤ members.length) : CanSupplySigners members :=
  ⟨members.take 7, hn.sublist (List.take_sublist 7 members),
    by rw [List.length_take]; omega, fun _ hs => List.mem_of_mem_take hs⟩

/-- The 7 members can meet the member-signature requirement. The remaining 6 cannot. -/
theorem example_seven_then_six :
    CanSupplySigners [1, 2, 3, 4, 5, 6, 7] ∧ ¬ CanSupplySigners [1, 2, 3, 4, 5, 6] :=
  ⟨seven_is_enough _ (by decide) (by decide), small_union_stuck _ (by decide)⟩

#print axioms small_union_stuck
#print axioms seven_is_enough
#print axioms example_seven_then_six
end B12_06
