/-!
# Secondhand dealers: never writing records risks $2,000; discarding them early, a year in jail

Provisions: Secondhand Goods Dealers Act 2007, ss 10(1), (3) and (5)(a), 18; Penal Code 1871, s 225C.

Assumptions
* No officer has asked for the records under s 10(2) or (4), and no licence condition covers them.
* "Retain the records" in s 10(3) presupposes that records were made.
* Section 225C of the Penal Code applies because the Dealers Act provides no punishment for s 10(1).
-/
namespace B12_13

/-- The four duties in s 10. -/
inductive Duty
  | keep     -- s 10(1)
  | submit   -- s 10(2)
  | retain   -- s 10(3)
  | produce  -- s 10(4)
deriving DecidableEq

/-- s 10(5)(a): "contravenes subsection (2), (3) or (4)". -/
def listedInOffenceClause : List Duty := [.submit, .retain, .produce]

/-- Maximum (fine, jail in months): s 18 if the breach is listed, otherwise s 225C. -/
def maxPenalty (d : Duty) : Nat × Nat :=
  if d ∈ listedInOffenceClause then (20000, 12) else (2000, 0)

/-- The duty to keep records is the only one the offence clause leaves out. -/
theorem only_keep_is_missing (d : Duty) : d ∉ listedInOffenceClause ↔ d = .keep := by
  cases d <;> decide

/-- Breaking any other duty carries 10 times the fine, plus a year in jail. -/
theorem never_writing_is_cheapest (d : Duty) (h : d ≠ .keep) :
    (maxPenalty d).1 = 10 * (maxPenalty .keep).1 ∧
      (maxPenalty .keep).2 = 0 ∧ (maxPenalty d).2 = 12 := by
  cases d <;> first | exact absurd rfl h | decide

#print axioms only_keep_is_missing
#print axioms never_writing_is_cheapest
end B12_13
