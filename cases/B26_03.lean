/-!
# An uncertified ship can be fined less with 13 passengers than with none

Merchant Shipping Act 1995, ss 2(1) ("passenger ship"), 99(3).

Assumptions: the ship is not exempt and goes to sea without certificates; whether it "carries more than
12 passengers" is judged by the passengers on board; only the s 99 offence is charged. Whole dollars.
-/
namespace B26_03

/-- s 2(1): a passenger ship carries more than 12 passengers. -/
def passengerShip (p : Nat) : Prop := 12 < p
instance (p : Nat) : Decidable (passengerShip p) := by unfold passengerShip; infer_instance

/-- s 99(3): $500 for every passenger on a passenger ship, otherwise $10,000. -/
def maxFine (p : Nat) : Nat := if passengerShip p then 500 * p else 10000

/-- A ship with p passengers risks less than an empty one exactly when p is 13 to 19. -/
theorem cheaper_than_empty_iff (p : Nat) : maxFine p < maxFine 0 ↔ 13 ≤ p ∧ p ≤ 19 := by
  have h0 : maxFine 0 = 10000 := by decide
  rw [h0]; unfold maxFine passengerShip; split <;> omega

/-- The 13th passenger lowers the maximum by $3,500. -/
theorem thirteenth_passenger : maxFine 12 = maxFine 13 + 3500 := by decide

/-- 12 passengers $10,000; 13 passengers $6,500; 19 passengers $9,500; 20 passengers $10,000. -/
theorem example_counts :
    maxFine 12 = 10000 ∧ maxFine 13 = 6500 ∧ maxFine 19 = 9500 ∧ maxFine 20 = 10000 := by decide

#print axioms cheaper_than_empty_iff
#print axioms thirteenth_passenger
#print axioms example_counts
end B26_03
