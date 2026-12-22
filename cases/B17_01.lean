/-!
# Losing your last arm at work can pay less than losing your first

Provisions: Work Injury Compensation Act 2019, First Schedule paras 2 and 3(1)(a);
Fourth Schedule items 8 to 10, 12, 21, 24 and Note 3.

Assumptions
* Both workers have the same base sum C (same age and earnings).
* The earlier loss was not paid for under the Act, or was paid on a base sum C0 made explicit below.
* Total incapacity compensation includes the extra quarter (C + 0.25C).
Units: C in whole dollars, percentages as whole numbers, so amounts are in cents.
-/
namespace B17_01

/-- First Schedule para 2: C + 0.25C, in cents. -/
def total (C : Nat) : Nat := 125 * C

/-- First Schedule para 3(1)(a): C times the scheduled percentage, in cents. -/
def firstLoss (p C : Nat) : Nat := p * C

/-- Fourth Schedule, Note 3: total incapacity less what was, or would have been, paid for the
earlier loss, worked out on a base sum C0. -/
def remainingLoss (p C C0 : Nat) : Nat := total C - firstLoss p C0

/-- On the same base, the second loss pays less than the first exactly when the limb is rated
above 62.5%. -/
theorem second_pays_less_iff (p C : Nat) (hC : 0 < C) (hp : p ≤ 125) :
    remainingLoss p C C < firstLoss p C ↔ 125 < 2 * p := by
  have h1 : p * C ≤ 125 * C := Nat.mul_le_mul_right C hp
  have h2 : (125 < 2 * p) ↔ 125 * C < 2 * p * C := (Nat.mul_lt_mul_right hC).symm
  have h3 : 2 * p * C = 2 * (p * C) := Nat.mul_assoc 2 p C
  unfold remainingLoss total firstLoss
  omega

/-- An arm or a leg at 75%: the last one pays exactly 25% of C less, for every C. -/
theorem arm_gap (C : Nat) : firstLoss 75 C = remainingLoss 75 C C + 25 * C := by
  unfold remainingLoss total firstLoss
  omega

/-- If the first arm really was paid for on a smaller base C0, the last arm still pays less
exactly when C0 is more than two thirds of C. -/
theorem arm_paid_earlier_iff (C C0 : Nat) :
    remainingLoss 75 C C0 < firstLoss 75 C ↔ 2 * C < 3 * C0 ∧ 0 < C := by
  unfold remainingLoss total firstLoss
  omega

/-- An eye at 50% goes the other way: the last eye pays half as much again. -/
theorem eye_pays_more (C : Nat) : 2 * remainingLoss 50 C C = 3 * firstLoss 50 C := by
  unfold remainingLoss total firstLoss
  omega

/-- C = $164,000: first arm $123,000, last arm $82,000. -/
theorem example_arm :
    firstLoss 75 164000 = 12300000 ∧ remainingLoss 75 164000 164000 = 8200000 := by decide

#print axioms second_pays_less_iff
#print axioms arm_gap
#print axioms arm_paid_earlier_iff
#print axioms eye_pays_more
#print axioms example_arm
end B17_01
