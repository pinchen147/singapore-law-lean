/-!
# A debt of exactly $15,000 can bankrupt a person but misses the company test

Provisions: Insolvency, Restructuring and Dissolution Act 2018, ss 125(2)(a) and 311(1)(a).

Assumptions: one undisputed debt due now, demand properly served and ignored for over 21 days; neither sum
has been changed by ministerial order. Only the ignored-demand route is compared. Amounts are in cents.
-/
namespace B11_09

/-- s 311(1)(a): the debt is "not less than $15,000". -/
def personThreshold (cents : Nat) : Prop := 1500000 ≤ cents

/-- s 125(2)(a): the company is indebted in a sum "exceeding $15,000". -/
def companyThreshold (cents : Nat) : Prop := 1500000 < cents

/-- The two tests disagree at one amount only: exactly $15,000. -/
theorem disagree_only_at_15000 (cents : Nat) :
    (personThreshold cents ∧ ¬ companyThreshold cents) ↔ cents = 1500000 := by
  simp only [personThreshold, companyThreshold]; omega

/-- A debt that trips the company test always trips the person test. -/
theorem company_implies_person (cents : Nat) (h : companyThreshold cents) : personThreshold cents := by
  simp only [personThreshold, companyThreshold] at *; omega

#print axioms disagree_only_at_15000
#print axioms company_implies_person

end B11_09
