/-!
Read literally, a finance company director's mother must help cover bad insider loans.
Provisions: Finance Companies Act 1967, s 23(5), (6)(b).
Assumptions: the extended meaning of "director" applies to every use of the word in s 23(5), including the
opening words "All the directors". The likely purpose is only to widen the class of borrowers.
-/
namespace B05_11

/-- A company's people: who sits on the board, and who is a wife, husband, father, mother, son or
daughter of whom. -/
structure Family (P : Type) where
  onBoard : P → Prop
  closeRelative : P → P → Prop

/-- Section 23(6)(b): "director" in subsection (5) includes the close relatives of a director. -/
def directorInSub5 {P : Type} (f : Family P) (x : P) : Prop :=
  f.onBoard x ∨ ∃ d, f.onBoard d ∧ f.closeRelative x d

/-- Section 23(5): all the directors are liable jointly and severally, so each owes the whole loss. -/
def owes {P : Type} (isDirector : P → Prop) (x : P) (loss amount : Nat) : Prop :=
  isDirector x ∧ amount = loss

/-- Every close relative of a board member owes the whole loss, on the literal reading. -/
theorem relative_owes_whole_loss {P : Type} (f : Family P) (x d : P) (loss : Nat)
    (hd : f.onBoard d) (hr : f.closeRelative x d) : owes (directorInSub5 f) x loss loss :=
  ⟨Or.inr ⟨d, hd, hr⟩, rfl⟩

/-- The extended meaning is the only thing that catches a relative who is not on the board. -/
theorem relative_owes_nothing_otherwise {P : Type} (f : Family P) (x : P) (loss amount : Nat)
    (hx : ¬ f.onBoard x) : ¬ owes f.onBoard x loss amount := fun h => hx h.1

/-- The people liable, one household per director: the director and the listed relatives. -/
def liable (households : List (Nat × List Nat)) : List Nat :=
  households.flatMap fun h => h.1 :: h.2

/-- With k relatives for each director, the number liable is (k + 1) times the board. -/
theorem count_liable (k : Nat) (hs : List (Nat × List Nat)) (h : ∀ x ∈ hs, x.2.length = k) :
    (liable hs).length = hs.length * (k + 1) := by
  induction hs with
  | nil => simp [liable]
  | cons a t ih =>
    have ha : a.2.length = k := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [liable, List.flatMap_cons, List.length_append, List.length_cons] at ht ⊢
    rw [ht, ha, Nat.succ_mul]; omega

/-- Three directors, each with a spouse and two parents: 12 people, not 3. -/
theorem three_directors :
    (liable [(1, [2, 3, 4]), (5, [6, 7, 8]), (9, [10, 11, 12])]).length = 12 := by decide

#print axioms relative_owes_whole_loss
#print axioms relative_owes_nothing_otherwise
#print axioms count_liable
#print axioms three_directors
end B05_11
