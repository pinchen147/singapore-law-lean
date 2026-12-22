/-!
# Singapore flag in a trade mark: up to 5 years. Breaking flag rules: up to 6 months

Provisions: Trade Marks Act 1998, s 52(1), (2) and (3); National Symbols Act 2022, s 14(2)(d).

Assumptions
* No order of the President authorises the trade mark.
* Only these two Acts are compared. The regulations themselves are not modelled, only the ceiling
  that s 14(2)(d) puts on them.
* Jail is counted in months; fines are in dollars.
-/
namespace B12_09

structure Penalty where
  fine : Nat
  jail : Nat

/-- s 52(3) of the Trade Marks Act: the maker and the stockist face the same maximum. -/
def tradeMarkMax : Penalty := ⟨50000, 60⟩

/-- s 14(2)(d) of the National Symbols Act: what a regulation may lawfully prescribe. -/
def WithinPower (p : Penalty) : Prop := p.fine ≤ 30000 ∧ p.jail ≤ 6

/-- No regulation on national symbols, however strict, can reach the trade mark penalty: the jail
term is at least 10 times shorter and the fine at least $20,000 lower. -/
theorem regulations_never_catch_up (p : Penalty) (h : WithinPower p) :
    10 * p.jail ≤ tradeMarkMax.jail ∧ p.fine + 20000 ≤ tradeMarkMax.fine := by
  obtain ⟨h1, h2⟩ := h
  simp only [tradeMarkMax]
  omega

/-- The trade mark penalty itself would be beyond the power to make regulations. -/
theorem trade_mark_penalty_beyond_power : ¬ WithinPower tradeMarkMax := by
  simp [WithinPower, tradeMarkMax]

/-- The strictest possible regulation is lawful, and gives 6 months against 60. -/
theorem example_strictest : WithinPower ⟨30000, 6⟩ ∧ tradeMarkMax.jail = 10 * 6 := by
  simp [WithinPower, tradeMarkMax]

#print axioms regulations_never_catch_up
#print axioms trade_mark_penalty_beyond_power
#print axioms example_strictest
end B12_09
