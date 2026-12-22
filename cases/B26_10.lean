/-!
# Beat the land registry's offer by 19% in court and still pay both sides' costs

Land Titles Act 1993, s 156(2), (3).

Assumptions: the claimant rejected the Registrar's tender; damages exactly 20% above it are enough; where
s 156(2) does not apply, the claimant is left bearing no costs. Whole dollars.
-/
namespace B26_10

/-- s 156(2): the damages do not exceed the tender by 20% of the tender. -/
def fallsShort (tender damages : Nat) : Prop := 100 * damages < 120 * tender
instance (t d : Nat) : Decidable (fallsShort t d) := by unfold fallsShort; infer_instance

/-- What the claimant is left with; it can be negative. -/
def net (tender damages own registrar : Nat) : Int :=
  if fallsShort tender damages then (damages : Int) - own - registrar else damages

/-- If both sides' costs together reach a fifth of the offer, every claimant who falls short ends with
less than the rejected offer, even where the court awarded more than the offer. -/
theorem beating_the_offer_can_lose (t d own reg : Nat) (h : fallsShort t d) (hc : t ≤ 5 * (own + reg)) :
    net t d own reg < t := by
  simp only [net, h, ite_true]
  unfold fallsShort at h
  omega

/-- For any offer that is a multiple of $5, the dollar that reaches 20% is worth both sides' costs plus $1. -/
theorem last_dollar (n own reg : Nat) (h : 0 < n) :
    net (5 * n) (6 * n) own reg - net (5 * n) (6 * n - 1) own reg = (own : Int) + reg + 1 := by
  have a : ¬ fallsShort (5 * n) (6 * n) := by unfold fallsShort; omega
  have b : fallsShort (5 * n) (6 * n - 1) := by unfold fallsShort; omega
  simp only [net, a, b, ite_true, ite_false]
  omega

/-- Offer $100,000, costs $30,000 a side: $119,999 leaves $59,999; $120,000 leaves $120,000. -/
theorem example_100000 :
    net 100000 119999 30000 30000 = 59999 ∧ net 100000 120000 30000 30000 = 120000 := by decide

#print axioms beating_the_offer_can_lose
#print axioms last_dollar
#print axioms example_100000
end B26_10
