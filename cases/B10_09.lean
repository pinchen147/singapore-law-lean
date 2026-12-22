/-!
# The ban on company loans to directors names a stepdaughter but not a mother

Provisions: Companies Act 1967, s 162(8) (relatives treated as the director for the loan ban) and
s 201B(2)(b) (relatives of an executive director who count against an audit committee's majority).

Assumptions: "includes" in s 162(8) adds only the relatives named; no exception applies; the loan is
really for the relative.
-/
namespace B10_09

inductive Relative
  | spouse | son | adoptedSon | stepson | daughter | adoptedDaughter | stepdaughter
  | parent | brother | sister
deriving DecidableEq

open Relative

/-- s 162(8). -/
def loanList : List Relative :=
  [spouse, son, adoptedSon, stepson, daughter, adoptedDaughter, stepdaughter]

/-- s 201B(2)(b). -/
def auditList : List Relative :=
  [spouse, parent, brother, sister, son, adoptedSon, daughter, adoptedDaughter]

/-- The relatives too close for the audit committee majority but free of the loan ban are exactly
parents, brothers and sisters. -/
theorem only_audit (r : Relative) :
    (r ∈ auditList ∧ r ∉ loanList) ↔ (r = parent ∨ r = brother ∨ r = sister) := by
  cases r <;> decide

/-- The relatives under the loan ban but not named for the audit committee are exactly stepchildren. -/
theorem only_loan (r : Relative) :
    (r ∈ loanList ∧ r ∉ auditList) ↔ (r = stepson ∨ r = stepdaughter) := by
  cases r <;> decide

#print axioms only_audit
#print axioms only_loan

end B10_09
