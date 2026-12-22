/-!
# One extra tonne of carbon can turn a $0 tax bill into $1,125,000

Provisions: Carbon Pricing Act 2018, s 16(1) to (3) as amended by Act 37 of 2022, s 9; Second Schedule, Part 1
(25,000 tonnes); Third Schedule, Part 1, as replaced by Act 37 of 2022, s 41 ($5, $25, $45).

Assumptions: a facility already registered as taxable in that year; all emissions reckonable; whole tonnes; no allowance under ss 20A to 20G.
-/
namespace B23_04

/-- Third Schedule, Part 1: dollars per tonne for an emissions year. -/
def rate (year : Nat) : Nat := if year ≤ 2023 then 5 else if year ≤ 2025 then 25 else 45

/-- s 16: nothing below the second emissions threshold, otherwise the rate on every tonne. -/
def carbonTax (year tonnes : Nat) : Nat := if tonnes < 25000 then 0 else tonnes * rate year

theorem below_threshold_free (year tonnes : Nat) (h : tonnes < 25000) : carbonTax year tonnes = 0 := by
  simp [carbonTax, h]

theorem above_threshold_each_tonne_costs_the_rate (year tonnes : Nat) (h : 25000 ≤ tonnes) :
    carbonTax year (tonnes + 1) = carbonTax year tonnes + rate year := by
  have h1 : ¬ tonnes < 25000 := by omega
  have h2 : ¬ tonnes + 1 < 25000 := by omega
  simp only [carbonTax, h1, h2, ite_false, Nat.succ_mul]

theorem from_2026_no_bill_between_zero_and_1125000 (year tonnes : Nat) (hy : 2026 ≤ year) :
    carbonTax year tonnes = 0 ∨ carbonTax year tonnes ≥ 1125000 := by
  have a : ¬ year ≤ 2023 := by omega
  have b : ¬ year ≤ 2025 := by omega
  simp only [carbonTax, rate, a, b, ite_false]
  split <;> omega

/-- The step at 25,000 tonnes in 2023, 2025 and 2026. -/
theorem the_step : carbonTax 2026 24999 = 0 ∧ carbonTax 2026 25000 = 1125000 ∧
    carbonTax 2025 25000 = 625000 ∧ carbonTax 2023 25000 = 125000 := by decide

#print axioms below_threshold_free
#print axioms above_threshold_each_tonne_costs_the_rate
#print axioms from_2026_no_bill_between_zero_and_1125000
#print axioms the_step
end B23_04
