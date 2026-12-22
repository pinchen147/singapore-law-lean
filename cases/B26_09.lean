/-!
# You can win a land appeal yet lose your costs for claiming 20% too much

Land Acquisition Act 1966, s 32(1), (2), (4).

Assumptions: "the amount awarded" in s 32(4) is the Appeals Board's award; the Board makes no special order
under s 32(3); the appeal is not withdrawn. Whole dollars.
-/
namespace B26_09

/-- s 32(4): the claim exceeds the amount awarded by 20% or more. -/
def overclaimed (claim award : Nat) : Prop := 120 * award ≤ 100 * claim
instance (c a : Nat) : Decidable (overclaimed c a) := by unfold overclaimed; infer_instance

/-- What the owner gets towards costs: s 32(2) if the Board beat the Collector, unless s 32(4) applies. -/
def costsRecovered (offer claim award costs : Nat) : Nat :=
  if offer < award then (if overclaimed claim award then 0 else costs) else 0

/-- For every award that is a multiple of $5 and beats the offer: at 20% over, the owner gets nothing;
claim one dollar less and the owner gets all the costs. -/
theorem one_dollar (offer n costs : Nat) (win : offer < 5 * n) :
    costsRecovered offer (6 * n) (5 * n) costs = 0 ∧
    costsRecovered offer (6 * n - 1) (5 * n) costs = costs := by
  have a : overclaimed (6 * n) (5 * n) := by unfold overclaimed; omega
  have b : ¬ overclaimed (6 * n - 1) (5 * n) := by unfold overclaimed; omega
  simp [costsRecovered, win, a, b]

/-- Offer $800,000, award $1,000,000, costs $80,000. -/
theorem example_80000 :
    costsRecovered 800000 1199999 1000000 80000 = 80000 ∧
    costsRecovered 800000 1200000 1000000 80000 = 0 := by decide

#print axioms one_dollar
#print axioms example_80000
end B26_09
