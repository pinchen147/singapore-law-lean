/-!
# As written, a 23-month union deal is a crime for both sides

Provisions: Industrial Relations Act 1960, ss 25(5)(a), 25(9)(a), 85.

Assumptions: the document is a "collective agreement" (an agreement as to industrial matters) and states its own
length, counted here in whole months from its stated start; s 85 supplies the penalty because s 25 gives none.
The employer is an individual. Only the offence concerning the stated duration is compared.
-/
namespace B25_07

/-- Section 25(9)(a): entering an agreement for less than 2 years or more than 3 years is an offence. -/
def offence (months : Nat) : Prop := months < 2 * 12 ∨ 3 * 12 < months

instance (m : Nat) : Decidable (offence m) := by unfold offence; infer_instance

inductive Party
  | employer | union

/-- Section 25(9) covers "any person who or any trade union which" enters the agreement; s 85 gives the maximum
as a fine in dollars and months in prison. -/
def maxPenalty (p : Party) (months : Nat) : Nat × Nat :=
  match p with
  | .employer => if offence months then (5000, 6) else (0, 0)
  | .union => if offence months then (5000, 0) else (0, 0)

/-- The only lawful lengths are 24 to 36 months. -/
theorem lawful_iff (m : Nat) : ¬ offence m ↔ 24 ≤ m ∧ m ≤ 36 := by
  unfold offence; omega

/-- Of all lengths in whole months, just 13 are lawful. -/
theorem thirteen_lawful_lengths :
    ((List.range 1200).filter fun m => decide (¬ offence m)).length = 13 := by decide +kernel

/-- One month outside the range, either side faces up to $5,000. Only the individual employer risks jail. -/
theorem one_month_either_way (p : Party) :
    maxPenalty p 23 = (5000, match p with | .employer => 6 | .union => 0) ∧
    maxPenalty p 24 = (0, 0) ∧ maxPenalty p 36 = (0, 0) ∧
    maxPenalty p 37 = (5000, match p with | .employer => 6 | .union => 0) := by
  cases p <;> decide

#print axioms lawful_iff
#print axioms thirteen_lawful_lengths
#print axioms one_month_either_way

end B25_07
