/-!
# From age 61, losing an arm at work can pay more than dying

Provisions: Work Injury Compensation Act 2019, First Schedule paras 1, 2 and 3(1)(a) with
Tables A and B; Fourth Schedule items 8 to 10.

Assumptions
* Whole-dollar average monthly earnings (AME).
* The only injury is loss of one arm at or above the elbow. Both arms were intact before it.
* The minimum and maximum payouts are those in the 2021 text; an order may have changed them.
* Medical bills, temporary incapacity pay and damages are left out.
Units: AME in whole dollars; compensation in cents.
-/
namespace B17_04

/-- Table A (death): factors for age on the next birthday 14 and below, 15, ..., 65, 66 and above. -/
def tableA : List Nat :=
  [136, 135, 135, 134, 134, 133, 132, 132, 131, 130, 129, 128, 127, 127, 125, 124, 123, 122,
   121, 120, 118, 117, 115, 114, 112, 110, 108, 107, 106, 105, 104, 103, 102, 101, 100, 98,
   96, 94, 92, 90, 88, 86, 84, 82, 80, 78, 75, 72, 68, 63, 58, 53, 48]

/-- Table B (incapacity): factors for the same ages. -/
def tableB : List Nat :=
  [181, 180, 179, 178, 178, 177, 176, 175, 174, 173, 172, 170, 169, 168, 167, 165, 164, 162,
   160, 159, 157, 155, 153, 151, 149, 146, 144, 142, 140, 138, 136, 134, 132, 130, 128, 126,
   124, 122, 120, 118, 116, 114, 111, 108, 105, 102, 99, 96, 92, 87, 82, 77, 72]

/-- Position in the tables of an age on the next birthday. -/
def row (age : Nat) : Nat := min (max age 14) 66 - 14

def factorA (age : Nat) : Nat := tableA.getD (row age) 0
def factorB (age : Nat) : Nat := tableB.getD (row age) 0

/-- Para 1: AME times the factor, never under $76,000 or over $225,000. -/
def death (age ame : Nat) : Nat := 100 * min (max (factorA age * ame) 76000) 225000

/-- Paras 2 and 3(1)(a) and item 8: 75% of C, where C lies between $97,000 and $289,000. -/
def arm (age ame : Nat) : Nat := 75 * min (max (factorB age * ame) 97000) 289000

/-- Before the limits, the arm beats the life for every positive wage at age 62 and above
(next birthday); below 62 it does so only at 28. -/
theorem uncapped_ages (age ame : Nat) (h : 0 < ame) :
    100 * (factorA age * ame) < 75 * (factorB age * ame) ↔ age = 28 ∨ 62 ≤ age := by
  have key : ∀ a ∈ List.range 67, 14 ≤ a →
      (100 * factorA a < 75 * factorB a ↔ a = 28 ∨ 62 ≤ a) := by decide
  let a := min (max age 14) 66
  have ha : 14 ≤ a ∧ a ≤ 66 := by unfold a; omega
  have hr : row a = row age := by unfold row a; omega
  have k := key a (List.mem_range.mpr (by omega)) ha.1
  have he : (a = 28 ∨ 62 ≤ a) ↔ (age = 28 ∨ 62 ≤ age) := by unfold a; omega
  unfold factorA factorB at k ⊢
  rw [hr, he] at k
  rw [← k, ← Nat.mul_assoc, ← Nat.mul_assoc]
  exact Nat.mul_lt_mul_right h

/-- With the limits, at 66 and above the arm pays more exactly for wages of $1,408 to $4,515. -/
theorem age66_exact (age ame : Nat) (h : 66 ≤ age) :
    death age ame < arm age ame ↔ 1408 ≤ ame ∧ ame ≤ 4515 := by
  have hr : row age = row 66 := by unfold row; omega
  have ha : factorA 66 = 48 := by decide
  have hb : factorB 66 = 72 := by decide
  have hA : factorA age = factorA 66 := by unfold factorA; rw [hr]
  have hB : factorB age = factorB 66 := by unfold factorB; rw [hr]
  unfold death arm
  rw [hA, hB, ha, hb]
  omega

/-- With the limits, at 62 the range is $1,102 to $3,187. -/
theorem age62_exact (ame : Nat) : death 62 ame < arm 62 ame ↔ 1102 ≤ ame ∧ ame ≤ 3187 := by
  have ha : factorA 62 = 68 := by decide
  have hb : factorB 62 = 92 := by decide
  unfold death arm
  rw [ha, hb]
  omega

/-- $3,000 a month at 66: death $144,000, arm $162,000. -/
theorem example_66 : death 66 3000 = 14400000 ∧ arm 66 3000 = 16200000 := by decide

/-- $3,000 a month at 61: exactly equal, $216,000 each. -/
theorem example_61 : death 61 3000 = 21600000 ∧ arm 61 3000 = 21600000 := by decide

#print axioms uncapped_ages
#print axioms age66_exact
#print axioms age62_exact
#print axioms example_66
#print axioms example_61
end B17_04
