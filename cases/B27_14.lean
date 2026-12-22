/-!
# Until May 2026, selling poison to a child was punished less than mislabelling it

Provisions: Poisons Act 1938, ss 9(1)(b), 16(1), 19(2); Act 9 of 2026, ss 26, 27.

Assumptions: the child sale is by a licensed seller and is charged under s 19(2), its own section, although the words
of s 16(1) ("any of the provisions of this Act") could also cover it. The 2026 Act changed
both sections on 1 May 2026, so `before` is history and `after2026Act` is the law now.
-/
namespace B27_14

inductive Law
  | before | after2026Act

inductive Conduct
  | saleToUnder18   -- section 19
  | badlyLabelled   -- section 9(1), punished by section 16(1)

structure Penalty where
  fine : Nat
  months : Nat
  deriving DecidableEq

def maxPenalty : Law → Conduct → Penalty
  | .before, .saleToUnder18 => ⟨1000, 6⟩
  | .before, .badlyLabelled => ⟨10000, 24⟩
  | .after2026Act, _ => ⟨50000, 60⟩

/-- Before: the label offence had 10 times the fine and 4 times the jail. -/
theorem before_ratios :
    (maxPenalty .before .badlyLabelled).fine = 10 * (maxPenalty .before .saleToUnder18).fine ∧
    (maxPenalty .before .badlyLabelled).months = 4 * (maxPenalty .before .saleToUnder18).months := by decide

/-- After: no conduct here has a different maximum from any other. -/
theorem after_level (a b : Conduct) : maxPenalty .after2026Act a = maxPenalty .after2026Act b := by
  cases a <;> cases b <;> rfl

/-- The 2026 Act multiplies the child-sale fine by 50 and its jail by 10. -/
theorem child_sale_increase :
    (maxPenalty .after2026Act .saleToUnder18).fine = 50 * (maxPenalty .before .saleToUnder18).fine ∧
    (maxPenalty .after2026Act .saleToUnder18).months = 10 * (maxPenalty .before .saleToUnder18).months := by
  decide

#print axioms before_ratios
#print axioms after_level
#print axioms child_sale_increase

end B27_14
