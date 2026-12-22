/-!
# One millimetre of water pipe: three months or three years

Provisions: Public Utilities Act 2001, s 47A(1)(a) and (b), s 47(1), s 57(1).

Assumptions: the pipe and the other property belong to the Public Utilities Board; the defence of reasonable
precautions is not made out; diameters are in whole millimetres. Jail is in months, fines in whole dollars.
-/
namespace B28_06

/-- s 47A(1): longest jail term for damaging a water main of the given diameter. -/
def mainJail (mm : Nat) : Nat := if mm ≥ 300 then 36 else 3

/-- s 47A(1): largest fine for damaging a water main of the given diameter. -/
def mainFine (mm : Nat) : Nat := if mm ≥ 300 then 200000 else 40000

/-- s 47(1): damaging any property of the Board, such as a fence. A water main is also property of the Board. -/
def propertyJail : Nat := 36
def propertyFine : Nat := 10000

/-- s 57(1): digging with a machine without first checking the Board's plans, even if nothing is hit. -/
def diggingJail : Nat := 36

theorem small_main_has_lower_jail_than_a_fence (mm : Nat) (h : mm < 300) :
    12 * mainJail mm = propertyJail ∧ 12 * mainJail mm = diggingJail := by
  have : ¬ mm ≥ 300 := by omega
  simp [mainJail, propertyJail, diggingJail, this]

theorem fine_goes_the_other_way (mm : Nat) : mainFine mm ≥ 4 * propertyFine := by
  simp only [mainFine, propertyFine]; split <;> omega

/-- 299 mm to 300 mm: jail goes from 3 to 36 months and the fine from $40,000 to $200,000. -/
theorem one_millimetre : mainJail 299 = 3 ∧ mainJail 300 = 36 ∧ mainFine 299 = 40000 ∧ mainFine 300 = 200000 := by
  decide

theorem only_300_is_a_step (mm : Nat) : mainJail mm ≠ mainJail (mm + 1) ↔ mm = 299 := by
  simp only [mainJail]; split <;> split <;> omega

#print axioms small_main_has_lower_jail_than_a_fence
#print axioms fine_goes_the_other_way
#print axioms one_millimetre
#print axioms only_300_is_a_step
end B28_06
