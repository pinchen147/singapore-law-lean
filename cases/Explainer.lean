/-!
# The example in the "What is Lean?" popup: odd + odd = even

An odd number is some pairs with one left over. An even number is pairs and nothing left over.
-/
namespace Explainer

def Odd (n : Nat) : Prop := ∃ pairs, n = 2 * pairs + 1
def Even (n : Nat) : Prop := ∃ pairs, n = 2 * pairs

/-- For every two odd numbers: the two left over make one more pair, so the sum is even. -/
theorem odd_plus_odd_is_even (a b : Nat) : Odd a → Odd b → Even (a + b)
  | ⟨j, hj⟩, ⟨k, hk⟩ => ⟨j + k + 1, by omega⟩

/-- It is never odd. -/
theorem odd_plus_odd_is_never_odd (a b : Nat) : Odd a → Odd b → ¬ Odd (a + b)
  | ⟨j, hj⟩, ⟨k, hk⟩, ⟨m, hm⟩ => by omega

/-! "Claim it's odd", for the numbers the popup opens with. The message below is Lean's own answer, and this file
fails to check if Lean ever says anything else. -/
/--
error: Tactic `decide` proved that the proposition
  (3 + 5) % 2 = 1
is false
-/
#guard_msgs in
example : (3 + 5) % 2 = 1 := by decide

#print axioms odd_plus_odd_is_even
#print axioms odd_plus_odd_is_never_odd

end Explainer
