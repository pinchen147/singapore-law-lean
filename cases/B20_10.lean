/-!
# Ordering a gang forgery risks up to 14 years; ordering a gang theft, up to 7

Organised Crime Act 2015, s 7(3)(b), (5)(b), (5)(c); Penal Code 1871, ss 379 and 465.

Assumptions: the instructed offence is committed as a result; its punishment is a fixed term, not life
imprisonment or death. Terms are in months.
-/
namespace B20_10

/-- s 7(5)(b): under 4 years, add 4 years. s 7(5)(c): 4 years or more, add 10 years. -/
def instructorMax (crimeMax : Nat) : Nat := if crimeMax < 48 then crimeMax + 48 else crimeMax + 120

/-- For any crimes on either side of the 4-year line, the instructor's gap is 6 years wider. -/
theorem six_extra_years (a b : Nat) (ha : a < 48) (hb : 48 ≤ b) :
    instructorMax b - instructorMax a = (b - a) + 72 := by
  have h : ¬ b < 48 := by omega
  simp only [instructorMax, ha, h, ite_true, ite_false]; omega

/-- On the same side of the line, the gap between instructors equals the gap between the crimes. -/
theorem no_extra_on_same_side (a b : Nat) (h : (a < 48 ∧ b < 48) ∨ (48 ≤ a ∧ 48 ≤ b)) :
    instructorMax b - instructorMax a = b - a := by
  unfold instructorMax
  split <;> split <;> omega

/-- No crime at all gives the instructor a maximum from 8 years up to just under 14. -/
theorem no_maximum_in_between (c : Nat) : ¬ (96 ≤ instructorMax c ∧ instructorMax c < 168) := by
  unfold instructorMax
  split <;> omega

/-- Theft, 3 years, becomes 7. Forgery, 4 years, becomes 14. -/
theorem example_theft_forgery :
    instructorMax (3 * 12) = 7 * 12 ∧ instructorMax (4 * 12) = 14 * 12 := by decide

#print axioms six_extra_years
#print axioms no_extra_on_same_side
#print axioms no_maximum_in_between
#print axioms example_theft_forgery
end B20_10
