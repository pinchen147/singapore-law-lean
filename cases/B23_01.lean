/-!
# The Central Sikh Gurdwara Board's quorum is half of whoever turns up

Provisions: Central Sikh Gurdwara Board Act 1981, s 7(1) (quorum; no business without one).

Assumptions: "members present" means those attending that meeting; no rule made under s 16(e) adds a minimum.
Half of an odd number is not rounded: "at least 50%" is written as "twice the number present is at least the base".
-/
namespace B23_01

/-- `present` people make up at least 50% of `base`. -/
def atLeastHalf (present base : Nat) : Prop := 2 * present ≥ base

/-- s 7(1) as written: 50% of the members present. The size of the Board plays no part. -/
def quorumAsWritten (present : Nat) : Prop := atLeastHalf present present

/-- The usual kind of rule, for contrast: 50% of all the members of the Board. -/
def quorumOfWholeBoard (boardSize present : Nat) : Prop := atLeastHalf present boardSize

theorem quorum_never_fails (present : Nat) : quorumAsWritten present := by
  simp only [quorumAsWritten, atLeastHalf]; omega

theorem usual_rule_can_fail (boardSize present : Nat) (h : 2 * present < boardSize) :
    ¬ quorumOfWholeBoard boardSize present ∧ quorumAsWritten present := by
  simp only [quorumOfWholeBoard, quorumAsWritten, atLeastHalf]; omega

/-- One member of a Board of ten: fails the usual rule, passes this one. -/
theorem one_of_ten : ¬ quorumOfWholeBoard 10 1 ∧ quorumAsWritten 1 :=
  usual_rule_can_fail 10 1 (by decide)

#print axioms quorum_never_fails
#print axioms usual_rule_can_fail
#print axioms one_of_ten
end B23_01
