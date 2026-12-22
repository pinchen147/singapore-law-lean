/-!
# On paper, a crime only a company can commit carries up to 3 years' jail

Provisions: Securities and Futures Act 2001, s 81U(1), (2) and s 333(1), (2)(a), (3).

Assumptions: the corporation is convicted as the main offender. Officers can be convicted under s 331 and
jailed; they are modelled as `individual`. The list in s 333(2)(a) is copied from the text in force on
31 December 2021; Act 12 of 2024, s 89 edits it but keeps 81U(2). Fines in dollars, prison in months.
-/
namespace B07_10

inductive Offender | corporation | individual
  deriving DecidableEq

/-- A provision: section number, letters after it, subsection (0 when the whole section is listed). -/
abbrev Ref := Nat × List Char × Nat

/-- The Part 3A entries of the list in s 333(2)(a), from 81U to 81ZL. -/
def excludedPart3A : List Ref :=
  [(81, ['U'], 2), (81, ['U'], 9), (81, ['W'], 8), (81, ['Z','A'], 3), (81, ['Z','B'], 2),
   (81, ['Z','C'], 2), (81, ['Z','D'], 3), (81, ['Z','E'], 11), (81, ['Z','E'], 12),
   (81, ['Z','F'], 13), (81, ['Z','G'], 4), (81, ['Z','G','A'], 2), (81, ['Z','G','C'], 7),
   (81, ['Z','G','D'], 10), (81, ['Z','J'], 10), (81, ['Z','L'], 2)]

/-- An offence with the maximum penalty written in its own section. -/
structure Offence where
  ref : Ref
  fine : Nat
  months : Nat

/-- s 333: the highest fine and prison term on conviction, given the exclusion list. A corporation gets a
fine of at most twice the maximum and no prison, unless the offence is excluded; an individual never does. -/
def maxPenalty (excluded : List Ref) (who : Offender) (o : Offence) : Nat × Nat :=
  if who = .corporation ∧ o.ref ∉ excluded then (2 * o.fine, 0) else (o.fine, o.months)

/-- s 81U(2). -/
def s81U2 : Offence := ⟨(81, ['U'], 2), 250000, 36⟩

/-- For every offence outside the list, the company conversion removes prison and doubles the fine. -/
theorem ordinary_offence_no_jail_for_companies (excluded : List Ref) (o : Offence)
    (h : o.ref ∉ excluded) : maxPenalty excluded .corporation o = (2 * o.fine, 0) := by
  simp [maxPenalty, h]

/-- For every offence on the list, a company faces exactly the penalty a human being faces. -/
theorem listed_offence_treats_company_as_human (excluded : List Ref) (o : Offence)
    (h : o.ref ∈ excluded) :
    maxPenalty excluded .corporation o = maxPenalty excluded .individual o := by
  simp [maxPenalty, h]

/-- s 81U(2) is on the list, so the maximum on paper for a convicted company is $250,000 and 36 months. Off the list it
would have been $500,000 and no prison. -/
theorem holding_company_faces_three_years :
    maxPenalty excludedPart3A .corporation s81U2 = (250000, 36) ∧
    maxPenalty [] .corporation s81U2 = (500000, 0) := by decide

#print axioms ordinary_offence_no_jail_for_companies
#print axioms listed_offence_treats_company_as_human
#print axioms holding_company_faces_three_years
end B07_10
