/-!
# A careless securities officer's maximum fine is double that for lying to the stock exchange

Provisions: Securities and Futures Act 2001, s 330(1), s 332(1)(b) and (3).

Assumptions
* Both offenders are individuals, each charged only under the section named.
* The officer has no defence under s 332(2).
* Maximum sentences are compared, not likely ones.
-/
namespace B08_08

inductive Conduct
  /-- s 330(1): a false statement to the exchange, with intent to deceive -/
  | liesToExchange
  /-- s 332(1)(b): an officer fails to take all reasonable steps to secure accurate statements -/
  | officerFails (wilful : Bool)

/-- Maximum fine in dollars. -/
def maxFine : Conduct → Nat
  | .liesToExchange => 50000
  | .officerFails _ => 100000

/-- Maximum prison term in months. s 332(3): none for the officer unless the failure was wilful. -/
def maxPrison : Conduct → Nat
  | .liesToExchange => 24
  | .officerFails wilful => if wilful then 24 else 0

/-- Wilful or merely careless, the officer's maximum fine is twice the liar's. -/
theorem officer_fine_double (wilful : Bool) :
    maxFine (.officerFails wilful) = 2 * maxFine .liesToExchange := by
  cases wilful <;> decide

/-- Prison runs the other way: only the wilful officer matches the liar. -/
theorem prison_matches_iff_wilful (wilful : Bool) :
    maxPrison (.officerFails wilful) = maxPrison .liesToExchange ↔ wilful = true := by
  cases wilful <;> decide

#print axioms officer_fine_double
#print axioms prison_matches_iff_wilful
end B08_08
