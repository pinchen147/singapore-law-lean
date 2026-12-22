/-!
# Past $5 billion in yearly interest, one loan Act bans even cheaper refinancing

Provisions: Significant Infrastructure Government Loan Act 2021, s 5(1)(a) and (b), (2)(a), (3) and (4).

Assumptions: the new loan would be raised under this Act; the Minister designates it as refinancing; interest is
yield times face value (s 5(3)). Money is in millions of dollars, yields in tenths of a percent, so
"money times yield" is in thousands of dollars. The figures in the example are invented.
-/
namespace B28_08

/-- s 5(2)(a): a refinancing must be for less than the securities redeemed or maturing in the same year. -/
def isRefinancing (designated : Bool) (newLoan maturing : Nat) : Prop := designated = true ∧ newLoan < maturing

/-- s 5(1): blocked if the $90 billion total is exceeded (unless refinancing, s 5(2)), or if last year's effective
interest was more than $5 billion (no exception). Interest is in thousands of dollars. -/
def mayRaise (designated : Bool) (newLoan maturing borrowed lastInterest : Nat) : Prop :=
  (isRefinancing designated newLoan maturing ∨ newLoan + borrowed ≤ 90000) ∧ lastInterest ≤ 5000000

theorem over_the_interest_cap_nothing_is_allowed (designated : Bool) (newLoan maturing borrowed lastInterest : Nat)
    (h : lastInterest > 5000000) : ¬ mayRaise designated newLoan maturing borrowed lastInterest :=
  fun m => by have := m.2; omega

/-- Any smaller loan at a lower or equal yield would cut the interest bill, and is banned all the same. -/
theorem cheaper_loan_still_banned (newLoan maturing newYield oldYield borrowed lastInterest : Nat)
    (hs : newLoan < maturing) (hy : newYield ≤ oldYield) (hp : 0 < oldYield) (h : lastInterest > 5000000) :
    newLoan * newYield < maturing * oldYield ∧ ¬ mayRaise true newLoan maturing borrowed lastInterest :=
  ⟨Nat.lt_of_le_of_lt (Nat.mul_le_mul_left newLoan hy) (Nat.mul_lt_mul_of_pos_right hs hp),
   over_the_interest_cap_nothing_is_allowed true newLoan maturing borrowed lastInterest h⟩

theorem same_loan_fine_at_the_cap (newLoan maturing borrowed lastInterest : Nat) (hs : newLoan < maturing)
    (h : lastInterest ≤ 5000000) : mayRaise true newLoan maturing borrowed lastInterest := ⟨Or.inl ⟨rfl, hs⟩, h⟩

/-- $80 billion at 6.5% costs $5.2 billion. Swapping $10 billion at 6.5% for $9.9 billion at 2% cuts that slice
from $650 million to $198 million, and is not allowed. -/
theorem example_numbers : 80000 * 65 = 5200000 ∧ 10000 * 65 = 650000 ∧ 9900 * 20 = 198000 ∧
    ¬ mayRaise true 9900 10000 80000 (80000 * 65) :=
  ⟨by decide, by decide, by decide, over_the_interest_cap_nothing_is_allowed _ _ _ _ _ (by decide)⟩

#print axioms over_the_interest_cap_nothing_is_allowed
#print axioms cheaper_loan_still_banned
#print axioms same_loan_fine_at_the_cap
#print axioms example_numbers
end B28_08
