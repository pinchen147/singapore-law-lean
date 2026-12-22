/-!
# One day of birth date decides whether a severely disabled person is covered automatically

Provision: CareShield Life and Long-Term Care Act 2019, s 6(1) and (4), with the 2025 amendment.

Assumptions: the person is a citizen or permanent resident aged 30 or more, severely disabled on every
date the section tests, and is not already insured under ElderShield (s 11). Birthdays are day numbers, with 1 January 1980 as day 0.
-/
namespace B13_02

structure Person where
  birthDay : Int
  severelyDisabled : Bool
  /-- became a citizen or permanent resident only after 30 September 2020, s 6(1)(b)(i) -/
  newResident : Bool
  /-- within the prescribed birth years and other conditions of s 6(1)(c)(i), (ii), (iv), (v) -/
  prescribedCohort : Bool
  /-- applied and was accepted under s 7, s 6(1)(d) -/
  applicationAccepted : Bool
  /-- the case-by-case power in s 6(4) was used -/
  discretionUsed : Bool

/-- s 6(1)(a): born on or after 1 January 1980. No health condition appears. -/
def limbA (p : Person) : Bool := decide (0 ≤ p.birthDay)
/-- s 6(1)(b): older new residents, only if not severely disabled. -/
def limbB (p : Person) : Bool := p.newResident && decide (p.birthDay < 0) && !p.severelyDisabled
/-- s 6(1)(c): older prescribed cohorts, only if not severely disabled. -/
def limbC (p : Person) : Bool := p.prescribedCohort && decide (p.birthDay < 0) && !p.severelyDisabled

/-- Covered without anybody's decision. -/
def automatic (p : Person) : Bool := limbA p || limbB p || limbC p
/-- Covered at all: automatically, or because the Board accepted or used its discretion. -/
def covered (p : Person) : Bool := automatic p || p.applicationAccepted || p.discretionUsed

/-- Everyone born on or after the date is covered, disabled or not. -/
theorem younger_always_covered (p : Person) (h : 0 ≤ p.birthDay) : covered p = true := by
  simp [covered, automatic, limbA, h]

/-- A severely disabled person born earlier is covered exactly when an official says yes. -/
theorem older_disabled_only_by_permission (p : Person) (h : p.birthDay < 0)
    (hd : p.severelyDisabled = true) :
    covered p = (p.applicationAccepted || p.discretionUsed) := by
  have h' : ¬ (0 ≤ p.birthDay) := by omega
  simp [covered, automatic, limbA, limbB, limbC, h', hd]

/-- Move any severely disabled person's birthday across the line: automatic cover appears or vanishes. -/
theorem one_day_decides (p : Person) (hd : p.severelyDisabled = true) :
    automatic { p with birthDay := 0 } = true ∧ automatic { p with birthDay := -1 } = false := by
  simp [automatic, limbA, limbB, limbC, hd]

#print axioms younger_always_covered
#print axioms older_disabled_only_by_permission
#print axioms one_day_decides
end B13_02
