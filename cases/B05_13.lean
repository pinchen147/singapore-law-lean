/-!
For CPF rates, a member with no known birth year never turns 35.
Provisions: Central Provident Fund Act 1953, s 2(1C)(c), s 2(8)(c).
Assumptions: the year of birth stays unknown and is never notified under s 2(9); time is counted in whole
years from the anchor date in s 2(1C)(c). Each rule applies only for its own purpose.
-/
namespace B05_13

/-- Section 2(1C)(c), dormant accounts: the member turned 20 on the anchor date (last known
contribution, or 1 January 1970) and ages normally afterwards. -/
def dormancyAge (yearsSinceAnchor : Nat) : Nat := 20 + yearsSinceAnchor

/-- Section 2(8)(c), contribution rates: at the time of ANY determination the member is deemed to
be below 35. `fits t a` says age `a` is allowed by the rule at time `t`. -/
def fits (_yearsSinceAnchor age : Nat) : Prop := age < 35

/-- No number of years ever makes age 35 or more fit the contribution-rate rule. -/
theorem never_turns_35 (t age : Nat) (h : 35 ≤ age) : ¬ fits t age := by
  simp only [fits]; omega

/-- The two deemed ages can describe one person for the first 14 years, and never again after that. -/
theorem agree_iff_before_15_years (t : Nat) : fits t (dormancyAge t) ↔ t < 15 := by
  simp only [fits, dormancyAge]; omega

/-- Anchor 1 January 1970, tested on 1 January 2021 and 1 January 2041: aged 71 and 91 for dormancy,
still below 35 for contribution rates. -/
theorem example_2021_2041 :
    dormancyAge (2021 - 1970) = 71 ∧ ¬ fits (2021 - 1970) 71 ∧
    dormancyAge (2041 - 1970) = 91 ∧ ¬ fits (2041 - 1970) 91 := by
  simp [dormancyAge, fits]

#print axioms never_turns_35
#print axioms agree_iff_before_15_years
#print axioms example_2021_2041
end B05_13
