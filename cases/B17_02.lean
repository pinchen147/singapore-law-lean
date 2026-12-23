/-!
# Losing one more bone in an index finger can add $52,000 to a work injury payout

Provisions: Work Injury Compensation Act 2019, s 4(5); First Schedule paras 2 and 3;
Fourth Schedule items 15, 16 and 26.

Assumptions
* All injuries come from one accident and their percentages are added.
* Below 100%, earning capacity is reduced in every kind of work open to the worker at the accident.
* At 100% or more the worker is also incapacitated for his earlier jobs (s 4(5)(b)(i)).
Units: C in whole dollars, percentages as whole numbers, so amounts are in cents.
-/
namespace B17_02

/-- s 4(5) with First Schedule paras 2 and 3: below 100% pay p% of C; from 100% pay C + 0.25C. -/
def pay (p C : Nat) : Nat := if p < 100 then p * C else 125 * C

/-- Every percentage point up to 99 adds exactly 1% of C. -/
theorem ordinary_point (p C : Nat) (h : p + 1 < 100) : pay (p + 1) C = pay p C + C := by
  have h' : p < 100 := by omega
  simp [pay, h, h', Nat.add_mul]

/-- The point from 99 to 100 adds 26% of C. -/
theorem last_point (C : Nat) : pay 100 C = pay 99 C + 26 * C := by
  simp [pay]
  omega

/-- For whole percentages below 100, the gap is at least 26% of C. -/
theorem gap_never_filled (p C : Nat) (h : p < 100) : pay p C + 26 * C ≤ pay 100 C := by
  have h1 : p * C ≤ 99 * C := Nat.mul_le_mul_right C (by omega)
  simp [pay, h]
  omega

/-- Fourth Schedule percentages used in the example. -/
def deafness : Nat := 60
def wholeThumb : Nat := 30
def indexOnePhalanx : Nat := 9
def indexTwoPhalanges : Nat := 11

/-- C = $200,000: with total deafness and loss of a thumb, losing one index-finger bone gives $198,000, two give $250,000. -/
theorem example_joint :
    pay (deafness + wholeThumb + indexOnePhalanx) 200000 = 19800000 ∧
    pay (deafness + wholeThumb + indexTwoPhalanges) 200000 = 25000000 := by decide

/-- At the 2021 ceiling C = $289,000 the step from 99% is $75,140. -/
theorem example_ceiling : pay 101 289000 - pay 99 289000 = 7514000 := by decide

#print axioms ordinary_point
#print axioms last_point
#print axioms gap_never_filled
#print axioms example_joint
#print axioms example_ceiling
end B17_02
