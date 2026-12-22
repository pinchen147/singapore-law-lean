/-!
# Honestly overstate your carbon: big emitters face a $0 fine, small ones up to $10,000

Provisions: Carbon Pricing Act 2018, s 16 and Third Schedule (tax), s 55(2) (inaccurate unverified report), s 56(2)
(inaccurate verified report: fine equal to the tax undercharged), s 56(3) as amended by Act 37 of 2022, s 35.

Assumptions: an innocent mistake, with reasonable excuse and no negligence unless stated, not reported under s 15(1);
a first offence; no emissions allowance; whole tonnes and dollars.
-/
namespace B23_11

/-- s 16: nothing below 25,000 tonnes, otherwise the rate on every tonne. -/
def tax (rate tonnes : Nat) : Nat := if tonnes < 25000 then 0 else tonnes * rate

/-- Tax lost because `reported` was filed instead of `actual`. Overpaying gives 0. -/
def undercharged (rate actual reported : Nat) : Nat := tax rate actual - tax rate reported

/-- s 56(2): the fine for an inaccurate verified report. -/
def verifiedFine (rate actual reported : Nat) : Nat := undercharged rate actual reported

/-- s 56(3): the most for a negligent one, apart from jail. -/
def negligentFine (rate actual reported : Nat) : Nat := 2 * undercharged rate actual reported + 5000

/-- s 55(2)(a): the most for an inaccurate unverified report, whichever way the mistake goes. -/
def unverifiedFine (actual reported : Nat) : Nat := if reported = actual then 0 else 10000

theorem overstating_undercharges_nothing (rate actual reported : Nat) (h : actual ≤ reported) :
    undercharged rate actual reported = 0 := by
  have m : actual * rate ≤ reported * rate := Nat.mul_le_mul_right rate h
  simp only [undercharged, tax]; split <;> split <;> omega

theorem same_overstatement_different_fine (rate big small extra : Nat) (h : extra > 0) :
    verifiedFine rate big (big + extra) = 0 ∧ unverifiedFine small (small + extra) = 10000 := by
  refine ⟨overstating_undercharges_nothing rate big (big + extra) (by omega), ?_⟩
  have : ¬ small + extra = small := by omega
  simp only [unverifiedFine, this, ite_false]

theorem even_negligent_overstating_is_half (rate big extra : Nat) :
    negligentFine rate big (big + extra) = 5000 := by
  simp [negligentFine, overstating_undercharges_nothing rate big (big + extra) (by omega)]

/-- 100 tonnes too many at $45: $0 for the 40,000-tonne plant, $10,000 for the 10,000-tonne one. The same slip the
other way costs the big plant $4,500. -/
theorem hundred_tonnes : verifiedFine 45 40000 40100 = 0 ∧ unverifiedFine 10000 10100 = 10000 ∧
    verifiedFine 45 40000 39900 = 4500 := by decide

#print axioms overstating_undercharges_nothing
#print axioms same_overstatement_different_fine
#print axioms even_negligent_overstating_is_half
#print axioms hundred_tonnes
end B23_11
