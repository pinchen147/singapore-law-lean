/-!
# Under the 1905 Railways Act, a lost horse: up to $350. A lost car: up to $200

Provisions: Railways Act 1905, s 1, s 37(1), s 38(1) and (2)(a).

Assumptions: the railway is one the 1905 Act covers (not the MRT or a cross-border railway); no higher value was
declared; the railway is otherwise liable, and gave the written receipt s 38(1) requires. Whole dollars.
-/
namespace B28_11

/-- s 37(1): most the railway pays for a horse worth `value`, if no higher value was declared. -/
def horse (value : Nat) : Nat := min value 350

/-- s 38(2)(a): most the railway pays for a motor car worth `value`, if no higher value was declared. -/
def car (value : Nat) : Nat := min value 200

theorem horse_owner_never_worse (value : Nat) : car value ≤ horse value := by
  simp only [car, horse]; omega

theorem horse_owner_better_iff (value : Nat) : car value < horse value ↔ 200 < value := by
  simp only [car, horse]; omega

theorem gap_is_150 (value : Nat) (h : 350 ≤ value) : horse value = car value + 150 := by
  simp only [car, horse]; omega

/-- A car worth $100,000 and lost by the railway: $200. A horse worth $1,000: $350. -/
theorem example_numbers : car 100000 = 200 ∧ horse 1000 = 350 := by decide

#print axioms horse_owner_never_worse
#print axioms horse_owner_better_iff
#print axioms gap_is_150
#print axioms example_numbers
end B28_11
