/-!
# Swap your flat for a mansion: seller's duty can be based on the mansion

Provisions: Stamp Duties Act 1929, s 22A(1), (2) and (6); First Schedule Article 3(bg)(i)(B).

Assumptions: an order under s 22B keeps s 22A in force for both homes; the home was acquired on or after
11 March 2017 and given up within a year; wholly residential; no remission; the 12% rate is the one in the
text in force on 31 December 2021. A cash sale is at the home's value. Whole dollars in, cents out.
-/
namespace B03_13

/-- s 22A(1), (2): seller's duty on a cash sale, 12% of the price, in cents. -/
def saleDuty (own : Nat) : Nat := 12 * own

/-- s 22A(6): on an exchange, 12% of the value of whichever property is worth more, in cents. -/
def swapDuty (own other : Nat) : Nat := 12 * max own other

/-- A swap never costs less than a sale. -/
theorem swap_never_cheaper (own other : Nat) : saleDuty own ≤ swapDuty own other := by
  unfold saleDuty swapDuty; omega

/-- It costs more exactly when the home received is worth more than the home given up. -/
theorem swap_dearer_iff_trading_up (own other : Nat) : saleDuty own < swapDuty own other ↔ own < other := by
  unfold saleDuty swapDuty; omega

/-- When trading up, the owner's duty does not depend on the value of the home actually given up. -/
theorem own_home_is_irrelevant (a b other : Nat) (ha : a ≤ other) (hb : b ≤ other) :
    swapDuty a other = swapDuty b other := by
  unfold swapDuty; omega

/-- When the other home is worth nine times as much or more, the duty exceeds the value of the home
given up. -/
theorem duty_can_exceed_the_home (own other : Nat) (hpos : 0 < own) (h : 9 * own ≤ other) :
    100 * own < swapDuty own other := by
  unfold swapDuty; omega

/-- A $1,000,000 condo: $120,000 if sold, $360,000 if swapped for a $3,000,000 house. -/
theorem example_hana : saleDuty 1000000 = 12000000 ∧ swapDuty 1000000 3000000 = 36000000 := by decide

#print axioms swap_never_cheaper
#print axioms swap_dearer_iff_trading_up
#print axioms own_home_is_irrelevant
#print axioms duty_can_exceed_the_home
#print axioms example_hana
end B03_13
