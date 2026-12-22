/-!
# A vote to deregister a business trust fails at 90% yes, despite a 75% test

Business Trusts Act 2004, s 51(1)(a) and (b).

Assumptions: both percentages are measured on the voting rights of the unitholders who vote on the
poll, as each paragraph says. Votes are counted by voting rights.
-/
namespace B04_13

/-- s 51(1)(a): at least three-fourths of the voting rights that voted are in favour. -/
def threeFourths (yes no : Nat) : Prop := 3 * (yes + no) ≤ 4 * yes

/-- s 51(1)(b): those against do not hold 10% or more of the voting rights that voted. -/
def notBlocked (yes no : Nat) : Prop := 10 * no < yes + no

/-- s 51(1): both are needed. -/
def approved (yes no : Nat) : Prop := threeFourths yes no ∧ notBlocked yes no

/-- The three-fourths test never decides anything: passing the 10% test always passes it too. -/
theorem three_fourths_redundant (yes no : Nat) : approved yes no ↔ notBlocked yes no := by
  unfold approved threeFourths notBlocked; omega

/-- The real pass mark: strictly more than 90% in favour. -/
theorem real_pass_mark (yes no : Nat) : approved yes no ↔ 9 * (yes + no) < 10 * yes := by
  unfold approved threeFourths notBlocked; omega

/-- 85 to 15 and 90 to 10 both fail; 901 to 99 passes. -/
theorem example_votes : ¬ approved 85 15 ∧ ¬ approved 90 10 ∧ approved 901 99 := by
  unfold approved threeFourths notBlocked; decide

#print axioms three_fourths_redundant
#print axioms real_pass_mark
#print axioms example_votes

end B04_13
