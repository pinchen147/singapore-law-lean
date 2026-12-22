/-!
# At $1,000 a day, a visitor's 61st working day can cost $9,150 in tax

Provisions: Income Tax Act 1947, s 13(6) (60-day exemption), s 40B(2)(a) (15% rate), s 40B(3) (not less than a
resident would pay), Second Schedule, Part A, Table 3 as replaced by Act 33 of 2022, s 42 (resident rates).

Assumptions: an ordinary employee, not a director, public entertainer or professional such as a consultant; not resident in either year; every
day counted is a day worked in Singapore; a flat daily wage; no deductions, reliefs or other Singapore income.
Income is in whole dollars. Tax is in tenths of a cent, so that a rate of 19.5% is the whole number 195.
-/
namespace B01_01

/-- Tax on the slice of income `x` lying between `lo` and `lo + width`. -/
def band (x lo width rate : Nat) : Nat := min (x - lo) width * rate

/-- Second Schedule, Part A, Table 3: resident rates from year of assessment 2024. -/
def residentTax (x : Nat) : Nat :=
  band x 20000 10000 20 + band x 30000 10000 35 + band x 40000 40000 70 +
  band x 80000 40000 115 + band x 120000 40000 150 + band x 160000 40000 180 +
  band x 200000 40000 190 + band x 240000 40000 195 + band x 280000 40000 200 +
  band x 320000 180000 220 + band x 500000 500000 230 + (x - 1000000) * 240

/-- One calendar year's tax for a non-resident who worked `days` days for `pay` dollars. Up to 60 days: exempt
(s 13(6)). Otherwise 15% of every dollar, but never less than a resident would pay (s 40B(2)(a), (3)). -/
def visitorTax (days pay : Nat) : Nat :=
  if days ≤ 60 then 0 else max (150 * pay) (residentTax pay)

/-- What is left after tax, in tenths of a cent, at `wage` dollars a day. -/
def takeHome (wage days : Nat) : Int := 1000 * (wage * days : Nat) - (visitorTax days (wage * days) : Nat)

theorem day_61_taxes_all_pay (days pay : Nat) (h : days > 60) : visitorTax days pay ≥ 150 * pay := by
  have : ¬ days ≤ 60 := by omega
  simp only [visitorTax, this, ite_false]; omega

theorem days_61_to_70_leave_you_poorer (wage days : Nat) (hw : wage > 0) (h1 : 61 ≤ days) (h2 : days ≤ 70) :
    takeHome wage days < takeHome wage 60 := by
  have a := day_61_taxes_all_pay days (wage * days) (by omega)
  have b : wage * days ≤ wage * 70 := Nat.mul_le_mul_left wage h2
  have c : visitorTax 60 (wage * 60) = 0 := by simp [visitorTax]
  simp only [takeHome, c]; omega

theorem new_year_split_is_tax_free (days1 days2 pay1 pay2 : Nat) (h1 : days1 ≤ 60) (h2 : days2 ≤ 60) :
    visitorTax days1 pay1 + visitorTax days2 pay2 = 0 := by
  simp [visitorTax, h1, h2]

/-- $1,000 a day: $0 on 60 days, $9,150 on 61 days; a resident would pay $2,020; 60 + 60 days pays $0. -/
theorem example_numbers :
    visitorTax 60 60000 = 0 ∧ visitorTax 61 61000 = 9150 * 1000 ∧ residentTax 61000 = 2020 * 1000 ∧
    visitorTax 60 60000 + visitorTax 60 60000 = 0 := by decide

#print axioms day_61_taxes_all_pay
#print axioms days_61_to_70_leave_you_poorer
#print axioms new_year_split_is_tax_free
#print axioms example_numbers
end B01_01
