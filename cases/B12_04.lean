/-!
# Buying cigarettes to give a child can carry five times the fine for giving them

Provision: Tobacco and Vaporisers Control Act 1993, s 10(1)(b), (c), (e) and (f).

Assumptions
* Maximum fines only. Each person is charged with the conduct described and nothing else.
* In the giving-only example the giver did not acquire the tobacco for the child.
* The acts occur in Singapore. No s 10(2) defence or s 22 exemption applies.
* The sum of maxima is arithmetic only. No rule on cumulative punishment is assumed.
-/
namespace B12_04

/-- What an adult may do. -/
inductive Conduct
  | buysToGive
  | gives
deriving DecidableEq

/-- s 10(1)(e) and (f): the maximum fine in dollars. -/
def maxFine : Conduct → Bool → Nat
  | .buysToGive, false => 2500
  | .buysToGive, true => 5000
  | .gives, false => 500
  | .gives, true => 1000

/-- First offence or repeat, buying in order to give costs five times as much as giving. -/
theorem five_times (r : Bool) : maxFine .buysToGive r = 5 * maxFine .gives r := by
  cases r <;> rfl

/-- Even a first-time buyer who hands nothing over faces more than a repeat giver. -/
theorem first_buyer_worse_than_repeat_giver (r s : Bool) :
    maxFine .gives s < maxFine .buysToGive r := by
  cases r <;> cases s <;> decide

/-- Sum of the individual first-conviction fine limits. -/
def sumOfMaxima (cs : List Conduct) : Nat := (cs.map fun c => maxFine c false).sum

/-- A buyer stopped at the shop door: $2,500. Someone who hands over cigarettes they had: $500. -/
theorem example_door_and_pocket : sumOfMaxima [.buysToGive] = 2500 ∧ sumOfMaxima [.gives] = 500 := by
  decide

/-- The giving maximum is one sixth of the sum of the two first-conviction maxima. -/
theorem deed_is_a_sixth : sumOfMaxima [.buysToGive, .gives] = 6 * sumOfMaxima [.gives] := by decide

#print axioms five_times
#print axioms first_buyer_worse_than_repeat_giver
#print axioms example_door_and_pocket
#print axioms deed_is_a_sixth
end B12_04
