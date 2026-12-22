/-!
# Hire-Purchase Act protection stops at a $55,000 car, a figure used since 1989

Provisions: Hire-Purchase Act 1969, ss 2(1) and 15(1); First Schedule, para 2(1) and (2).

Assumptions: the hirer does not trade in vehicles; the car is not separately covered as consumer goods
(limit $20,000); no ministerial order after the 2020 Revised Edition has changed the Schedule. `car` is the
value including goods and services tax and import and excise duty, `coe` the certificate of entitlement.
-/
namespace B11_15

/-- The two periods in First Schedule, para 2. -/
inductive Period | from1989 | from1994

/-- The value that is tested: the certificate was counted from 1989 and left out from 15 July 1994. -/
def testedValue : Period → Nat → Nat → Nat
  | .from1989, car, coe => car + coe
  | .from1994, car, _ => car

/-- First Schedule, para 2: the value does not exceed $55,000, in both periods. -/
def regulated (p : Period) (car coe : Nat) : Prop := testedValue p car coe ≤ 55000

/-- Today's cliff: whatever the certificate cost, $55,000 is protected and $55,001 is not. -/
theorem one_dollar (coe : Nat) :
    regulated .from1994 55000 coe ∧ ¬ regulated .from1994 55001 coe := by
  simp [regulated, testedValue]

/-- The 1994 change only widened protection. -/
theorem change_only_widened (car coe : Nat) (h : regulated .from1989 car coe) :
    regulated .from1994 car coe := by
  simp only [regulated, testedValue] at *; omega

/-- It added exactly the cars that the certificate alone had pushed over the limit. -/
theorem newly_covered (car coe : Nat) :
    (regulated .from1994 car coe ∧ ¬ regulated .from1989 car coe) ↔
      (car ≤ 55000 ∧ 55000 < car + coe) := by
  simp only [regulated, testedValue]; omega

#print axioms one_dollar
#print axioms change_only_widened
#print axioms newly_covered

end B11_15
