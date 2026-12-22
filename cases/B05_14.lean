/-!
Finance companies need $50 million, but one revocation ground still starts below $500,000.
Provisions: Finance Companies Act 1967, s 7(1)(b); s 15(1)(b)(iv), (v).
Assumptions: licensed after 18 January 1995; whole dollars; capital funds and unimpaired paid-up capital
are the same figure `c`.
-/
namespace B05_14

/-- Section 7(1)(b): the company must not hold a licence with less than $50 million. -/
def breachesMinimum (c : Nat) : Prop := c < 50000000

/-- Section 15(1)(b)(iv): the specific ground for thin capital. -/
def capitalGround (c : Nat) : Prop := c < 500000

/-- Section 15(1)(b)(v): the general ground, contravening the Act. -/
def contraventionGround (c : Nat) : Prop := breachesMinimum c

/-- The company breaches the minimum while the capital ground stays silent exactly from $500,000
up to $49,999,999. -/
theorem silent_zone (c : Nat) :
    (breachesMinimum c ∧ ¬ capitalGround c) ↔ 500000 ≤ c ∧ c ≤ 49999999 := by
  simp only [breachesMinimum, capitalGround]; omega

/-- The capital ground is redundant: whenever it applies, the general ground already does. -/
theorem capital_ground_adds_nothing (c : Nat) (h : capitalGround c) : contraventionGround c := by
  simp only [capitalGround, contraventionGround, breachesMinimum] at *; omega

/-- When the capital ground first applies, more than 99% of the required capital is missing. -/
theorem ninety_nine_percent_gone (c : Nat) (h : capitalGround c) :
    99 * 50000000 < 100 * (50000000 - c) := by
  simp only [capitalGround] at h; omega

/-- $1,000,000 left: $49 million short, capital ground not met. -/
theorem one_million_left : breachesMinimum 1000000 ∧ ¬ capitalGround 1000000 := by
  simp [breachesMinimum, capitalGround]

#print axioms silent_zone
#print axioms capital_ground_adds_nothing
#print axioms ninety_nine_percent_gone
#print axioms one_million_left
end B05_14
