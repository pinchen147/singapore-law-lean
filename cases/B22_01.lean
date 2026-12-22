/-!
# Breaching a scam-victim order: $3,000. Breaching a scammer-account order: $1 million

Provisions: Protection from Scams Act 2025, s 6(1) (restriction order); s 6F(2)(b), inserted by Act 21 of 2026,
s 7 (service limitation order and account disabling order).

Assumptions: the bank is not an individual and has no reasonable excuse; one order, breached once; s 6F is in
force; only the criminal fines are compared. Whole dollars.
-/
namespace B22_01

inductive Order where
  /-- s 3: stop money leaving a scam victim's account -/
  | restriction
  /-- s 6B: disable an account suspected of use in scams -/
  | accountDisabling
deriving DecidableEq

/-- The most a bank can be fined when the breach goes on for `days` days after conviction. Section 6(1) has no
daily part. Section 6F(2)(b) adds up to $100,000 a day. -/
def maxFine (o : Order) (days : Nat) : Nat :=
  match o with
  | .restriction => 3000
  | .accountDisabling => 1000000 + 100000 * days

/-- However long either breach lasts, the ceiling for the victim's order is over 333 times lower. -/
theorem victim_order_always_333_times_cheaper (d1 d2 : Nat) :
    333 * maxFine .restriction d1 < maxFine .accountDisabling d2 := by
  simp only [maxFine]; omega

/-- The gap between the two ceilings only widens with time. -/
theorem gap_grows_each_day (d : Nat) :
    maxFine .accountDisabling (d + 1) - maxFine .restriction (d + 1) =
      maxFine .accountDisabling d - maxFine .restriction d + 100000 := by
  simp only [maxFine]; omega

/-- $500,000 let out of the victim's account: the top fine is 0.6% of it (6 parts in 1,000). -/
theorem example_numbers :
    maxFine .restriction 0 * 1000 = 6 * 500000 ∧ maxFine .accountDisabling 0 = 1000000 ∧
    maxFine .accountDisabling 10 = 2000000 := by decide

#print axioms victim_order_always_333_times_cheaper
#print axioms gap_grows_each_day
#print axioms example_numbers
end B22_01
