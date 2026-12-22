/-!
# One number in a 1904 pension law breaks the pattern and looks like a misprint

Provision: Widows' and Orphans' Pension Act 1904, First Schedule, Table B, section for officers
aged 58 next birthday at completion.

Assumption: the table was meant to run smoothly from row to row. This file proves only how far the
printed number departs from its neighbours, not that it is a misprint.
Units: hundredths (348 stands for 3.48).
-/
namespace B17_05

/-- One printed row: husband's age and the entries for a wife of 25, 30 and 35. -/
structure Row where
  husband : Nat
  w25 : Int
  w30 : Int
  w35 : Int

/-- Rows 39 to 43 of the age 58 section, as printed. -/
def r39 : Row := ⟨39, 369, 388, 412⟩
def r40 : Row := ⟨40, 347, 365, 388⟩
def r41 : Row := ⟨41, 327, 348, 364⟩
def r42 : Row := ⟨42, 306, 321, 341⟩
def r43 : Row := ⟨43, 286, 300, 318⟩

/-- How far a middle entry sits above (twice) the straight line between the rows either side. -/
def kink (above mid below : Int) : Int := 2 * mid - above - below

/-- At husband 41 the neighbouring columns bend by 1 and -1; the wife-30 column bends by 10. -/
theorem printed_kinks :
    kink r40.w25 r41.w25 r42.w25 = 1 ∧ kink r40.w30 r41.w30 r42.w30 = 10 ∧
    kink r40.w35 r41.w35 r42.w35 = -1 := by decide

/-- 3.43 is the only number that would bend no more than the neighbouring columns do. -/
theorem only_343_fits (v : Int) :
    (-1 ≤ kink r40.w30 v r42.w30 ∧ kink r40.w30 v r42.w30 ≤ 1) ↔ v = 343 := by
  simp only [kink, r40, r42]
  omega

/-- The steps down the column are 23, 17, 27, 21; with 3.43 they would be 23, 22, 22, 21. -/
theorem steps :
    [r39.w30 - r40.w30, r40.w30 - r41.w30, r41.w30 - r42.w30, r42.w30 - r43.w30]
      = [23, 17, 27, 21] ∧
    [r39.w30 - r40.w30, r40.w30 - 343, 343 - r42.w30, r42.w30 - r43.w30]
      = [23, 22, 22, 21] := by decide

#print axioms printed_kinks
#print axioms only_343_fits
#print axioms steps
end B17_05
