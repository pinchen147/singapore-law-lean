/-!
# If the only Singapore-resident director dies, no other director can resign

Provision: Companies Act 1967, s 145(5): a director must not resign unless there remains at least
one director ordinarily resident in Singapore; a purported resignation in breach is invalid.

Assumptions: none of the exceptions in s 145(6) applies and nobody new is appointed.
-/
namespace B10_04

/-- A board: how many directors are ordinarily resident in Singapore, and how many are not. -/
structure Board where
  resident : Nat
  abroad : Nat
deriving DecidableEq

inductive Kind | resident | abroad

/-- The board left behind if a director of the given kind goes. -/
def without (b : Board) : Kind → Board
  | .resident => { b with resident := b.resident - 1 }
  | .abroad => { b with abroad := b.abroad - 1 }

/-- s 145(5): the resignation is valid only if a resident director remains. -/
def valid (b : Board) (k : Kind) : Prop := 1 ≤ (without b k).resident

instance (b : Board) (k : Kind) : Decidable (valid b k) :=
  inferInstanceAs (Decidable (1 ≤ (without b k).resident))

/-- An invalid resignation changes nothing. -/
def resign (b : Board) (k : Kind) : Board := if valid b k then without b k else b

/-- With no resident director left, every resignation is invalid, however many directors remain. -/
theorem all_locked_in (n : Nat) (k : Kind) : resign ⟨0, n⟩ k = ⟨0, n⟩ := by
  cases k <;> simp [resign, valid, without]

/-- No sequence of attempted resignations ever empties such a board. -/
theorem locked_in_forever (n : Nat) (ks : List Kind) : ks.foldl resign ⟨0, n⟩ = ⟨0, n⟩ := by
  induction ks with
  | nil => rfl
  | cons k ks ih => simp [List.foldl, all_locked_in, ih]

/-- While one resident serves, a director living abroad may leave freely. -/
theorem abroad_free_with_a_resident (r n : Nat) (h : 1 ≤ r) : valid ⟨r, n⟩ .abroad := h

/-- Two residents and one director abroad: the first resident to resign is free, the next is held. -/
theorem first_out_wins :
    valid ⟨2, 1⟩ .resident ∧ ¬ valid (resign ⟨2, 1⟩ .resident) .resident := by decide

#print axioms all_locked_in
#print axioms locked_in_forever
#print axioms abroad_free_with_a_resident
#print axioms first_out_wins

end B10_04
