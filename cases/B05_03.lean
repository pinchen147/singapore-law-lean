/-!
Withheld CPF: payroll manager can get 7 years, consenting director only 6 months.
Provisions: Central Provident Fund Act 1953, s 2(1) "employer" (a), (c); s 7(3); s 60; s 61(2).
Assumptions: the wages were deducted and the contributions not paid in time; the director is charged
under s 60 and is not personally an "employer"; only this Act is applied.
-/
namespace B05_03

/-- The facts about a person that these sections look at. -/
structure Person where
  employsWorker : Bool
  responsibleForWages : Bool
  officerWhoConsented : Bool
  repeatOffender : Bool

/-- Section 2(1) "employer", paragraphs (a) and (c). -/
def isEmployer (p : Person) : Bool := p.employsWorker || p.responsibleForWages

/-- Longest prison term in months for the same withheld contributions.
Section 7(3) for an "employer"; s 60 with s 61(2)(b) to (d) for a consenting officer. -/
def maxMonths (p : Person) : Nat :=
  if isEmployer p then 84
  else if p.officerWhoConsented then (if p.repeatOffender then 12 else 6)
  else 0

/-- Largest fine in dollars, under the same provisions. -/
def maxFine (p : Person) : Nat :=
  if isEmployer p then 10000
  else if p.officerWhoConsented then (if p.repeatOffender then 10000 else 5000)
  else 0

/-- Anyone responsible for paying the wages faces at least 7 times the prison term of any
director who is not personally an employer, repeat offenders included. -/
theorem manager_at_least_seven_times (m d : Person)
    (hm : m.responsibleForWages = true) (hd : isEmployer d = false) :
    7 * maxMonths d ≤ maxMonths m := by
  have h : isEmployer m = true := by simp [isEmployer, hm]
  simp only [maxMonths, h, hd]
  cases d.officerWhoConsented <;> cases d.repeatOffender <;> simp

/-- For a first offence by a consenting director the ratio is exactly 14, and the fine is half. -/
theorem first_offence_fourteen_times (m d : Person)
    (hm : m.responsibleForWages = true) (hd : isEmployer d = false)
    (hc : d.officerWhoConsented = true) (hr : d.repeatOffender = false) :
    maxMonths m = 14 * maxMonths d ∧ maxFine m = 2 * maxFine d := by
  have h : isEmployer m = true := by simp [isEmployer, hm]
  simp [maxMonths, maxFine, h, hd, hc, hr]

#print axioms manager_at_least_seven_times
#print axioms first_offence_fourteen_times
end B05_03
