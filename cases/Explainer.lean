/-!
# The example in the "What is Lean?" popup

"There is a biggest number." False: whatever number you pick, adding 1 gives a bigger one.
The popup shows the first theorem exactly as it stands here.
-/
namespace Explainer

theorem no_biggest_number :
    ¬ ∃ biggest : Nat,
      ∀ n, n ≤ biggest := by
  -- Say there is a biggest one.
  intro ⟨biggest, claim⟩
  -- So biggest + 1 is no bigger.
  have h := claim (biggest + 1)
  -- But it is, so there is none.
  omega

/-- The step in the middle: adding 1 to any number gives a bigger one. -/
theorem add_one_is_bigger (n : Nat) : n + 1 > n := by omega

#print axioms no_biggest_number
#print axioms add_one_is_bigger

end Explainer
