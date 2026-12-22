/-!
# Trading a child: up to 4 years' jail. Keeping the traded child: up to 5

Provisions: Children and Young Persons Act 1993, ss 16(1), 16(2), 17.

Assumptions: only these sections are applied, not the trafficking, adoption or penal laws; no bona fide
marriage or adoption under s 16(3).
-/
namespace B13_04

inductive Act | tradeChild | keepTradedChild | bringInByDeceit
  deriving DecidableEq

/-- Longest prison term in months: s 16(1), s 16(2), s 17. -/
def maxMonths : Act → Nat
  | .tradeChild => 48
  | .keepTradedChild => 60
  | .bringInByDeceit => 60

/-- Largest fine the section itself provides, in dollars. -/
def maxFine : Act → Nat
  | .tradeChild => 0
  | .keepTradedChild => 10000
  | .bringInByDeceit => 10000

/-- Each of the other acts has both a longer maximum term and a larger fine than the trade itself. -/
theorem trade_is_lightest (a : Act) (h : a ≠ .tradeChild) :
    maxMonths .tradeChild < maxMonths a ∧ maxFine .tradeChild < maxFine a := by
  cases a with
  | tradeChild => exact absurd rfl h
  | keepTradedChild => decide
  | bringInByDeceit => decide

/-- The maximum for keeping the child is a year longer. -/
theorem keeper_faces_a_year_more :
    maxMonths .keepTradedChild = maxMonths .tradeChild + 12 := by decide

#print axioms trade_is_lightest
#print axioms keeper_faces_a_year_more
end B13_04
