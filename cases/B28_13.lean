/-!
# A carmaker's maximum fine for silence about dangerous defects stops growing at 25 cars

Provisions: Road Traffic Act 1961, s 23A(1), (5)(a) and (5)(c).

Assumptions: all the vehicles are dealt with in one offence; the further daily fine after conviction and civil claims
are left out. Whole dollars.
-/
namespace B28_13

/-- s 23A(5)(c): up to $2,000 for each vehicle, subject to a maximum of $50,000. -/
def maxFine (cars : Nat) : Nat := min (2000 * cars) 50000

theorem no_growth_after_25 (cars : Nat) (h : 25 ≤ cars) : maxFine cars = 50000 := by
  simp only [maxFine]; omega

theorem next_car_is_free_iff (cars : Nat) : maxFine (cars + 1) = maxFine cars ↔ 25 ≤ cars := by
  simp only [maxFine]; omega

/-- 24 cars $48,000; 25 cars $50,000; 26 cars $50,000; 10,000 cars $50,000, which is $5 each. -/
theorem example_numbers : maxFine 24 = 48000 ∧ maxFine 25 = 50000 ∧ maxFine 26 = 50000 ∧
    maxFine 10000 = 10000 * 5 := by decide

#print axioms no_growth_after_25
#print axioms next_car_is_free_iff
#print axioms example_numbers
end B28_13
