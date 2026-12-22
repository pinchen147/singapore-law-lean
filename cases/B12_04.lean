/-!
# Buying cigarettes to give a child: up to $2,500. Giving them: up to $500

Provision: Tobacco (Control of Advertisements and Sale) Act 1993, s 10(1)(b), (c), (e) and (f).

Assumptions
* Maximum fines only. Each person is charged with the conduct described and nothing else.
* The giver did not buy or acquire the tobacco for the purpose of giving it.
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

/-- Total exposure for a set of offences by a first offender. -/
def exposure (cs : List Conduct) : Nat := (cs.map fun c => maxFine c false).sum

/-- A buyer stopped at the shop door: $2,500. Someone who hands over cigarettes they had: $500. -/
theorem example_door_and_pocket : exposure [.buysToGive] = 2500 ∧ exposure [.gives] = 500 := by
  decide

/-- For someone who buys and then gives, the giving is one sixth of the total. -/
theorem deed_is_a_sixth : exposure [.buysToGive, .gives] = 6 * exposure [.gives] := by decide

#print axioms five_times
#print axioms first_buyer_worse_than_repeat_giver
#print axioms example_door_and_pocket
#print axioms deed_is_a_sixth
end B12_04
