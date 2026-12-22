/-!
# Just over 24 hours of reservist duty can count as three days

Provisions: Enlistment Act 1970, s 15(1)(b), (c), (d) and s 15(2).

Assumptions: one continuous period. Time is in minutes; `start` is minutes after midnight on the first
date. A period that ends exactly at midnight does not touch the next date.
-/
namespace B14_12

/-- Number of calendar dates touched by a period of `len` minutes (`len` at least 1). -/
def dates (start len : Nat) : Nat := (start + len - 1) / 1440 + 1

/-- s 15: service counted in half days. -/
def halfDays (start len : Nat) : Nat :=
  if len ≤ 240 then 1                                  -- (1)(b): up to 4 hours, half a day
  else if len ≤ 1440 then
    (if 1080 ≤ len ∧ dates start len = 2 then 4 else 2) -- (2): 18 to 24 hours over 2 dates; (1)(c)
  else 2 * dates start len                              -- (1)(d): every date touched

/-- Up to 24 hours never counts as more than two days. -/
theorem up_to_a_day_is_at_most_two (start len : Nat) (h : len ≤ 1440) :
    halfDays start len ≤ 4 := by
  unfold halfDays; repeat' split
  all_goals omega

/-- Over 24 hours and running past the second midnight, but not a third, counts as three days. -/
theorem past_second_midnight_is_three (start len : Nat) (h : 1440 < len)
    (h1 : 2880 < start + len) (h2 : start + len ≤ 4320) : halfDays start len = 6 := by
  have d : dates start len = 3 := by simp only [dates]; omega
  simp only [halfDays, d]
  repeat' split
  all_goals omega

/-- From 11.50 pm: 23 h 50 min is 2 days, 24 h 20 min is 3 days. From 8 am, 24 h 20 min is 2 days. -/
theorem example_times :
    halfDays 1430 1430 = 4 ∧ halfDays 1430 1460 = 6 ∧ halfDays 480 1460 = 4 := by decide

#print axioms up_to_a_day_is_at_most_two
#print axioms past_second_midnight_is_three
#print axioms example_times
end B14_12
