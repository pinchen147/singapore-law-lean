/-!
# Refusing a ship inspector's question can mean jail; sailing off with them aboard, only fines

Provisions: Merchant Shipping (Maritime Labour Convention) Act 2014, ss 63, 64(b), 65(1).

Assumptions: each act is charged only under the section written for it, and penalties are the stated maximums. A
deliberate taking to sea might also be charged under s 63 or the general criminal law.
-/
namespace B27_09

inductive Conduct
  | obstructs         -- section 63(b)
  | refusesQuestion   -- section 64(b)
  | takesToSea        -- section 65(1)
  deriving DecidableEq

def maxFine : Conduct → Nat
  | .obstructs => 5000
  | .refusesQuestion => 5000
  | .takesToSea => 10000

def maxMonths : Conduct → Nat
  | .obstructs => 24
  | .refusesQuestion => 12
  | .takesToSea => 0

/-- Of the three, taking the officer to sea is the only one with no jail. -/
theorem only_taking_to_sea_has_no_jail (c : Conduct) : maxMonths c = 0 ↔ c = .takesToSea := by
  cases c <;> decide

/-- The two scales run in opposite directions: more fine always goes with less jail here. -/
theorem fine_and_jail_disagree (a b : Conduct) (h : maxFine a < maxFine b) :
    maxMonths b < maxMonths a := by
  cases a <;> cases b <;> simp_all [maxFine, maxMonths]

#print axioms only_taking_to_sea_has_no_jail
#print axioms fine_and_jail_disagree

end B27_09
