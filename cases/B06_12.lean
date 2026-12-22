/-!
# Helping to move frozen loan shark money can be punished more than moving it

Provisions: Moneylenders Act 2008, ss 25(2) and 27.

Assumptions: the mover acts alone, so has not entered an arrangement; no licence under s 28 and no
reasonable excuse. Whole dollars and months.
-/
namespace B06_12

inductive Who where
  | company
  | individual

/-- `arranges`: enters, or knowingly furthers, an arrangement that facilitates dealing (s 27).
`deals`: moves the frozen property (s 25). -/
structure Conduct where
  deals : Bool
  arranges : Bool

/-- Heaviest single maximum fine: s 27(c), (d) if caught by s 27, otherwise s 25(2)(a), (b). -/
def maxFine (w : Who) (c : Conduct) : Nat :=
  match w, c.arranges, c.deals with
  | .company, true, _ => 300000
  | .company, false, true => 200000
  | .individual, true, _ => 150000
  | .individual, false, true => 100000
  | _, false, false => 0

/-- Heaviest single maximum jail term in months. -/
def maxMonths (w : Who) (c : Conduct) : Nat :=
  match w, c.arranges, c.deals with
  | .individual, true, _ => 36
  | .individual, false, true => 24
  | _, _, _ => 0

/-- Companies and individuals alike: the helper's maximum fine is one and a half times the mover's. -/
theorem helper_pays_half_more (w : Who) :
    2 * maxFine w ⟨false, true⟩ = 3 * maxFine w ⟨true, false⟩ := by
  cases w <;> rfl

/-- An individual helper also risks one more year of jail. -/
theorem helper_risks_extra_year :
    maxMonths .individual ⟨false, true⟩ = maxMonths .individual ⟨true, false⟩ + 12 := by decide

/-- Once someone has joined an arrangement, moving the money as well adds nothing to the heaviest maximum. -/
theorem moving_adds_nothing (w : Who) :
    maxFine w ⟨true, true⟩ = maxFine w ⟨false, true⟩ ∧
    maxMonths w ⟨true, true⟩ = maxMonths w ⟨false, true⟩ := by
  cases w <;> exact ⟨rfl, rfl⟩

#print axioms helper_pays_half_more
#print axioms helper_risks_extra_year
#print axioms moving_adds_nothing
end B06_12
