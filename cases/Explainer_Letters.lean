/-!
# The example in the "What is Lean?" popup

Provision: Postal Services Act 1999, s 5(1)(a): "letters not exceeding 3 in number sent by a person for delivery
by the person to another without hire, reward or other profit".
Assumptions: those of B27_03, on the reading that lets an unpaid friend use this exception.
-/
namespace Explainer_Letters

/-- The words as an exact rule: at most 3 letters, and nobody is paid. -/
def LooksAllowed (letters : Nat) (paid : Bool) : Prop := letters ≤ 3 ∧ paid = false

instance (n : Nat) (p : Bool) : Decidable (LooksAllowed n p) :=
  inferInstanceAs (Decidable (n ≤ 3 ∧ p = false))

/-- Trying single numbers. -/
theorem three_letters : LooksAllowed 3 false := by decide
theorem four_letters : ¬ LooksAllowed 4 false := by decide

/-- Every number at once: from 4 letters up, the exception never applies. -/
theorem every_number_from_four (n : Nat) (h : 4 ≤ n) : ¬ LooksAllowed n false := by
  intro a; have := a.1; omega

/-! A false claim. The message below is Lean's own answer, and this file fails to check if Lean ever says
anything else. -/
/--
error: Tactic `decide` proved that the proposition
  LooksAllowed 4 false
is false
-/
#guard_msgs in
example : LooksAllowed 4 false := by decide

#print axioms three_letters
#print axioms four_letters
#print axioms every_number_from_four

end Explainer_Letters
