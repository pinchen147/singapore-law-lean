/-!
# Faking a patents register entry: up to 1 year. Designs register: up to 5 years

Provisions: Patents Act 1994, ss 98 and 99(1); Registered Designs Act 2000, s 65;
Trade Marks Act 1998, s 50.

Assumptions
* Only offences under these three Acts are compared. All figures are maximums.
* Jail is counted in months; fines are in dollars.
-/
namespace B12_12

inductive Register
  | patents
  | designs
  | tradeMarks
deriving DecidableEq

/-- The forger's state of mind. -/
inductive Mind
  | knows
  | hasReasonToBelieve
  | innocent
deriving DecidableEq

/-- (Fine, jail) for a false entry. Section 98 needs knowledge; ss 65 and 50 also accept
"having reason to believe". -/
def falseEntry : Register → Mind → Nat × Nat
  | .patents, .knows => (5000, 12)
  | .patents, _ => (0, 0)
  | .designs, .innocent => (0, 0)
  | .designs, _ => (50000, 60)
  | .tradeMarks, .innocent => (0, 0)
  | .tradeMarks, _ => (50000, 60)

/-- s 99(1): falsely claiming that a product you sell is patented. -/
def falsePatentClaim : Nat × Nat := (10000, 12)

/-- For any guilty mind, forging either other register is worse on both counts, by at least
10 times on the fine and 5 times on jail. -/
theorem patents_always_cheapest (r : Register) (m : Mind) (hr : r ≠ .patents) :
    10 * (falseEntry .patents m).1 ≤ (falseEntry r m).1 ∧
      5 * (falseEntry .patents m).2 ≤ (falseEntry r m).2 := by
  cases r <;> cases m <;> first | exact absurd rfl hr | decide

/-- A forger who only had reason to believe the entry was false commits no offence under s 98,
but risks 5 years on either other register. -/
theorem reason_to_believe_gap :
    falseEntry .patents .hasReasonToBelieve = (0, 0) ∧
      falseEntry .designs .hasReasonToBelieve = (50000, 60) ∧
      falseEntry .tradeMarks .hasReasonToBelieve = (50000, 60) := by decide

/-- Falsely stamping "patented" carries twice the fine for forging the patents register. -/
theorem stamp_costs_double (m : Mind) :
    2 * (falseEntry .patents m).1 ≤ falsePatentClaim.1 ∧
      falsePatentClaim.1 = 2 * (falseEntry .patents .knows).1 := by
  cases m <;> decide

#print axioms patents_always_cheapest
#print axioms reason_to_believe_gap
#print axioms stamp_costs_double
end B12_12
