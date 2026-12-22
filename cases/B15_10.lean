/-!
Lending your Singapore passport risks up to three years' jail; a foreign one, ten
Provisions: Passports Act 2007, s 41(1) to (4) and s 47(2) to (5).
Assumptions: the document was issued to the lender; no reasonable excuse; maximum sentences only.
-/
namespace B15_10

/-- The four kinds of misuse that sections 41 and 47 both list, in the same order and words. -/
inductive Misuse where
  | useCancelled | useAnothers | lendOwn | keepAnothers
deriving DecidableEq

structure Maximum where
  fine : Nat
  months : Nat
deriving DecidableEq

/-- s 41(1), (2), (3), (4): Singapore passports. -/
def singapore : Misuse → Maximum
  | .useCancelled => ⟨10000, 120⟩
  | .useAnothers => ⟨10000, 120⟩
  | .lendOwn => ⟨5000, 36⟩
  | .keepAnothers => ⟨10000, 120⟩

/-- s 47(2), (3), (4), (5): foreign passports in Singapore. -/
def foreign : Misuse → Maximum
  | .useCancelled => ⟨10000, 120⟩
  | .useAnothers => ⟨10000, 120⟩
  | .lendOwn => ⟨10000, 120⟩
  | .keepAnothers => ⟨10000, 120⟩

/-- The two lists differ at exactly one place: lending your own passport. -/
theorem differ_only_for_lending (m : Misuse) : singapore m ≠ foreign m ↔ m = .lendOwn := by
  cases m <;> decide

/-- In no case is the Singapore passport better protected than the foreign one. -/
theorem singapore_never_heavier (m : Misuse) :
    (singapore m).fine ≤ (foreign m).fine ∧ (singapore m).months ≤ (foreign m).months := by
  cases m <;> decide

/-- Lending: twice the fine and more than three times the jail for the foreign passport. -/
theorem lending_gap :
    (foreign .lendOwn).fine = 2 * (singapore .lendOwn).fine ∧
    3 * (singapore .lendOwn).months < (foreign .lendOwn).months := by decide

#print axioms differ_only_for_lending
#print axioms singapore_never_heavier
#print axioms lending_gap
end B15_10
