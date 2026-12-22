/-!
# As written, the deadline extension for damaged land can hardly ever add a day

Land Acquisition Act 1966, s 44(3)(b), (c), (4), (5).

Assumptions: the damage was done during the occupation, so the right to compensation arose no later than the
date the six years start; s 44(5) sets the latest date an extension can reach. Months are numbered from any
starting point; six years is 72 months.
-/
namespace B26_14

/-- s 44(3)(b), (c): six years from the return of the land, or from the end of the term if earlier. -/
def ordinaryDeadline (returned termEnd : Nat) : Nat := min returned termEnd + 72

/-- s 44(5): no extension beyond six years from when the right first arose. -/
def latestExtension (arose : Nat) : Nat := arose + 72

/-- An extension to `d` is useful and allowed: later than the ordinary deadline, within the limit. -/
def canHelp (arose returned termEnd d : Nat) : Prop :=
  ordinaryDeadline returned termEnd < d ∧ d ≤ latestExtension arose

/-- For damage done by the time the six years start, no extension can ever help. -/
theorem no_useful_extension (arose returned termEnd : Nat) (h : arose ≤ min returned termEnd) (d : Nat) :
    ¬ canHelp arose returned termEnd d := by
  unfold canHelp ordinaryDeadline latestExtension; omega

/-- It helps only if the right first arose after the six years had already started. -/
theorem helps_iff (arose returned termEnd : Nat) :
    (∃ d, canHelp arose returned termEnd d) ↔ min returned termEnd < arose := by
  unfold canHelp ordinaryDeadline latestExtension
  constructor
  · rintro ⟨d, h1, h2⟩; omega
  · intro h; exact ⟨arose + 72, by omega, Nat.le_refl _⟩

/-- Damage in month 0, land returned in month 24: the deadline is month 96, the limit month 72. -/
theorem example_two_years : ordinaryDeadline 24 24 = 96 ∧ latestExtension 0 = 72 := by decide

#print axioms no_useful_extension
#print axioms helps_iff
#print axioms example_two_years
end B26_14
