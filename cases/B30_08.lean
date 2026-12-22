/-!
These sections had not started, as far as we could find, in December 2026; the model shows what they will do.
Breaking a data centre licence condition: up to 10% of turnover. Ignoring a written order: up to $100,000.
Provisions: Digital Infrastructure Act 2026, s 40(1), (2) and (3); the same split is in s 20.
Assumptions: the ignored direction is not itself a licence condition or another duty in the Part;
only the financial penalty is compared.
Units: whole dollars of annual turnover in Singapore.
-/
namespace B30_08

/-- The kinds of failure in s 40(1). -/
inductive Failure | duty | licenceCondition | direction

/-- s 40(2): the higher of $1 million and 10% of turnover, except s 40(3): $100,000 for ignoring a
written direction. -/
def cap : Failure → Nat → Nat
  | .direction, _ => 100000
  | _, turnover => max 1000000 (turnover / 10)

/-- Whatever the turnover, breaking a condition risks at least ten times as much as defiance. -/
theorem condition_ten_times (t : Nat) : cap .licenceCondition t ≥ 10 * cap .direction t := by
  simp [cap]; omega

/-- The ratio has no ceiling: for any multiple `k` some turnover exceeds it. -/
theorem ratio_unbounded (k : Nat) : ∃ t, cap .licenceCondition t ≥ k * cap .direction t := by
  refine ⟨1000000 * k, ?_⟩
  simp [cap]; omega

/-- With $500 million of turnover: $50 million against $100,000, 500 times. -/
theorem example_500_times :
    cap .licenceCondition 500000000 = 50000000 ∧
    cap .licenceCondition 500000000 = 500 * cap .direction 500000000 := by decide

#print axioms condition_ten_times
#print axioms ratio_unbounded
#print axioms example_500_times
end B30_08
