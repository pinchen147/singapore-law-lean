/-!
# Co-workers' shares can make you a '5% controller' of a port company

Maritime and Port Authority of Singapore Act 1996, ss 86A(1), 86C(1)(h), 86E(1).

Assumptions: a designated entity; everyone in the list works for the same employer; no regulation under
s 86C(8) removes co-workers; no other associates; no holding is counted twice. Holdings are in hundredths
of one percent, so 5% is 500 and 25% is 2500.
-/
namespace B26_13

/-- Holdings of a person together with associates; s 86C(1)(h) makes every co-worker an associate. -/
def combined (own : Nat) (coworkers : List Nat) : Nat := own + coworkers.sum

/-- s 86A(1): 5% or more but less than 25%, "alone or together with the person's associates". -/
def controller5 (own : Nat) (coworkers : List Nat) : Prop :=
  500 ≤ combined own coworkers ∧ combined own coworkers < 2500
instance (o : Nat) (c : List Nat) : Decidable (controller5 o c) := by unfold controller5; infer_instance

/-- If n colleagues each hold the same small stake s, whether each is a controller depends only on the
group's total n × s, never on how small s is. -/
theorem depends_on_total (n s : Nat) :
    controller5 s (List.replicate n s) ↔ 500 ≤ (n + 1) * s ∧ (n + 1) * s < 2500 := by
  simp only [controller5, combined, List.sum_replicate_nat, Nat.succ_mul, Nat.add_comm]

/-- One more colleague with 0.01% makes the 500th holder and turns all 500 into 5% controllers. -/
theorem example_500 :
    controller5 1 (List.replicate 499 1) ∧ ¬ controller5 1 (List.replicate 498 1) := by
  simp only [depends_on_total]; decide

#print axioms depends_on_total
#print axioms example_500
end B26_13
