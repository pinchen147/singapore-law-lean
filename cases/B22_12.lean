/-!
# Rent on some old state land grants can rise at most 50% every 30 years

Provision: State Lands Act 1920, s 16(1), (2).

Assumptions: the grant falls under Part 1, reserves a rent and existed in 1914; revisions fell due in 1915,
1945, 1975 and 2005; the grant has no contrary terms. Rent in whole cents.
-/
namespace B22_12

/-- s 16(2): the new rent "does not exceed by more than 50%" the rent of the preceding term. -/
def allowed (old new : Nat) : Prop := 2 * new ≤ 3 * old

/-- After any `n` lawful revisions the rent is at most (3/2)^n times the first rent. -/
theorem ceiling_after_n (rent : Nat → Nat) (h : ∀ k, allowed (rent k) (rent (k + 1))) (n : Nat) :
    2 ^ n * rent n ≤ 3 ^ n * rent 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    calc 2 ^ (n + 1) * rent (n + 1) = 2 ^ n * (2 * rent (n + 1)) := by rw [Nat.pow_succ, Nat.mul_assoc]
      _ ≤ 2 ^ n * (3 * rent n) := Nat.mul_le_mul_left _ (h n)
      _ = 3 * (2 ^ n * rent n) := by rw [Nat.mul_left_comm]
      _ ≤ 3 * (3 ^ n * rent 0) := Nat.mul_le_mul_left _ ih
      _ = 3 ^ (n + 1) * rent 0 := by rw [Nat.pow_succ, Nat.mul_comm (3 ^ n) 3, Nat.mul_assoc]

/-- If rent stays unchanged throughout the second term, at most three increases count. -/
theorem skipped_step_is_lost (r0 r1 r2 r3 r4 : Nat) (h1 : allowed r0 r1) (skip : r2 = r1)
    (h3 : allowed r2 r3) (h4 : allowed r3 r4) : 8 * r4 ≤ 27 * r0 := by
  unfold allowed at *; omega

/-- Four terms starting at $1.00. The whole-cent ceiling of $5.05 is attainable. -/
theorem one_dollar_maximum :
    (∀ a b c d : Nat, allowed 100 a → allowed a b → allowed b c → allowed c d → d ≤ 505) ∧
    allowed 100 150 ∧ allowed 150 225 ∧ allowed 225 337 ∧ allowed 337 505 := by
  constructor
  · intro a b c d h1 h2 h3 h4
    unfold allowed at *
    omega
  · unfold allowed
    decide

/-- $100.00 in 1914: $150, $225, $337.50, then $506.25 from 2005. One cent more in 2005 is not allowed. -/
theorem example_numbers :
    allowed 10000 15000 ∧ allowed 15000 22500 ∧ allowed 22500 33750 ∧ allowed 33750 50625 ∧
    ¬ allowed 33750 50626 := by unfold allowed; decide

#print axioms ceiling_after_n
#print axioms skipped_step_is_lost
#print axioms one_dollar_maximum
#print axioms example_numbers
end B22_12
