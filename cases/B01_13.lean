/-!
# Under a repealed betting tax law, evading $1 million could be settled for $5,000

Provisions: Betting and Sweepstake Duties Act 1950, s 10(2) and s 11(1)(b), repealed by the Gambling Duties
Act 2022, s 51; Gambling Duties Act 2022, s 37(1).

Assumptions: the Commissioner chooses to settle; the duty itself stays payable. Whole dollars.
-/
namespace B01_13

/-- Old Act s 10(2): $1,000 or 4 times the duty, whichever is higher. -/
def maxFine (duty : Nat) : Nat := max 1000 (4 * duty)

/-- Old Act s 11(1)(b): double the duty or $5,000, whichever is less. -/
def maxSettlement (duty : Nat) : Nat := min (2 * duty) 5000

/-- New Act s 37(1): half the maximum fine or $5,000, whichever is lower, for prescribed offences. -/
def newMaxSettlement (fine : Nat) : Nat := min (fine / 2) 5000

theorem settlement_stops_growing (duty : Nat) (h : duty ≥ 2500) :
    maxSettlement duty = 5000 ∧ maxFine duty = 4 * duty := by
  simp only [maxSettlement, maxFine]; omega

theorem settlement_share_can_be_as_small_as_you_like (n : Nat) (h : n > 0) :
    ∃ duty, n * maxSettlement duty ≤ maxFine duty ∧ maxSettlement duty > 0 := by
  have hs : maxSettlement (2500 * n) = 5000 := by simp only [maxSettlement]; omega
  refine ⟨2500 * n, ?_, ?_⟩
  · rw [hs]; simp only [maxFine]; omega
  · omega

theorem new_act_keeps_the_cap (fine : Nat) : newMaxSettlement fine ≤ 5000 := by
  simp only [newMaxSettlement]; omega

/-- $1,000,000 of duty: fine up to $4,000,000, settlement at most $5,000. $2,000 of duty: $8,000 and $4,000. -/
theorem example_numbers :
    maxFine 1000000 = 4000000 ∧ maxSettlement 1000000 = 5000 ∧
    maxFine 2000 = 8000 ∧ maxSettlement 2000 = 4000 := by decide

#print axioms settlement_stops_growing
#print axioms settlement_share_can_be_as_small_as_you_like
#print axioms new_act_keeps_the_cap
#print axioms example_numbers
end B01_13
