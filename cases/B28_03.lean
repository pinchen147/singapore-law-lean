/-!
# Proving an intent to dodge road tax can shrink the maximum fine

Provisions: Road Traffic Act 1961, s 15(a) and (b), s 17(1) and (2)(c).

Assumptions: the two limbs of s 15 are alternatives; the charge is under s 15 only; the tax and the period are the
same for both people. All money is in cents, as a whole number.
-/
namespace B28_03

/-- s 15(a): the most a person can be fined when no intent to evade is proved ($2,000). -/
def forgetfulMaxFine : Nat := 200000

/-- s 15(b): when intent is proved, the fine is exactly three times the tax. -/
def evaderFine (tax : Nat) : Nat := 3 * tax

/-- s 17(1): the forgetful keeper still owes the tax itself, on top of the fine. -/
def forgetfulMaxTotal (tax : Nat) : Nat := forgetfulMaxFine + tax

/-- s 17(2)(c): the evader's fine replaces the tax for that period. -/
def evaderTotal (tax : Nat) : Nat := evaderFine tax

theorem evader_fine_below_cap_iff (tax : Nat) : evaderFine tax < forgetfulMaxFine ↔ tax ≤ 66666 := by
  simp only [evaderFine, forgetfulMaxFine]; omega

theorem evader_total_below_iff (tax : Nat) : evaderTotal tax < forgetfulMaxTotal tax ↔ tax < 100000 := by
  simp only [evaderTotal, evaderFine, forgetfulMaxTotal, forgetfulMaxFine]; omega

/-- Tax of $100: the evader pays $300; the forgetful keeper can face $2,000 plus the $100 tax. -/
theorem example_100 : evaderTotal 10000 = 30000 ∧ forgetfulMaxTotal 10000 = 210000 := by decide

#print axioms evader_fine_below_cap_iff
#print axioms evader_total_below_iff
#print axioms example_100
end B28_03
