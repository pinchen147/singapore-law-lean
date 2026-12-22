/-!
# Defy a survey order for years: as written, no fine until after conviction

Provisions: Boundaries and Survey Maps Act 1998, s 20 (up to $100 for every day or part of a day the refusal
continues after conviction).

Assumptions: only s 20 is counted, not the cost of the work under s 19 or offences in other Acts, such as
s 188 of the Penal Code. Whole dollars.
-/
namespace B23_07

/-- How long the person refused, before and after being convicted, in days or parts of days. -/
structure Refusal where
  daysBefore : Nat
  daysAfter : Nat

/-- The most s 20 allows. -/
def maxFine (r : Refusal) : Nat := 100 * r.daysAfter

theorem years_before_conviction_never_count (before1 before2 after : Nat) :
    maxFine ⟨before1, after⟩ = maxFine ⟨before2, after⟩ := rfl

theorem free_exactly_when_you_stop_at_conviction (r : Refusal) : maxFine r = 0 ↔ r.daysAfter = 0 := by
  simp only [maxFine]; omega

/-- 1,096 days (1 January 2023 to 1 January 2026) cost $0; one day that runs on after conviction costs $100. -/
theorem three_years_against_one_day : maxFine ⟨1096, 0⟩ = 0 ∧ maxFine ⟨0, 1⟩ = 100 ∧
    maxFine ⟨1096, 10⟩ = 1000 := by decide

#print axioms years_before_conviction_never_count
#print axioms free_exactly_when_you_stop_at_conviction
#print axioms three_years_against_one_day
end B23_07
