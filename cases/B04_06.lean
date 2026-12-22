/-!
# Knowingly receiving a leaked bank inspection report: a crime with no stated punishment

Banking Act 1970, s 46(1), (3), (5), (6) and s 71. Compare Financial Services and Markets Act
2022, s 28(6), which makes the same conduct an offence and states the penalty.

Assumptions: only penalties written in the Banking Act are modelled. Abetment and any unwritten
sentencing power of a court are outside the model. Fines are in dollars and jail in months.
-/
namespace B04_06

/-- Who is charged. -/
inductive Who
  | individual
  | bank
  | otherBody
  deriving DecidableEq

/-- The three wrongs in s 46. -/
inductive Wrong
  | leak             -- s 46(1)
  | breakCondition   -- s 46(3)
  | receive          -- s 46(6)
  deriving DecidableEq

/-- A stated maximum. -/
structure Maximum where
  fine : Nat
  months : Nat
  deriving DecidableEq

/-- s 46(5): covers only subsections (1) and (3). -/
def section46_5 : Wrong → Who → Option Maximum
  | .receive, _ => none
  | _, .individual => some ⟨125000, 36⟩
  | _, _ => some ⟨250000, 0⟩

/-- s 71, the general penalty: covers only a bank or merchant bank. -/
def section71 : Who → Option Maximum
  | .bank => some ⟨100000, 0⟩
  | _ => none

/-- The maximum stated in the Act: the specific penalty, or else the general one. -/
def stated (w : Wrong) (p : Who) : Option Maximum := (section46_5 w p).orElse fun _ => section71 p

/-- Within s 46 the only cases with no stated maximum are receiving by someone who is not a bank. -/
theorem no_maximum_iff (w : Wrong) (p : Who) : stated w p = none ↔ w = .receive ∧ p ≠ .bank := by
  cases w <;> cases p <;> decide

/-- The officer who leaks faces $125,000 and 3 years; the individual who receives has no maximum. -/
theorem example_journalist :
    stated .leak .individual = some ⟨125000, 36⟩ ∧ stated .receive .individual = none := by decide

#print axioms no_maximum_iff
#print axioms example_journalist

end B04_06
