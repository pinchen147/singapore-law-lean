/-!
# Authors' royalties could be taxed on a tenth, until a phase-out by 2029

Provisions: Income Tax Act 1947, s 10(14), (15); s 10(14A), (14B) added by Act 35 of 2024, s 2.

Assumptions: the author qualifies under s 10(14); net royalties never exceed gross. Whole dollars in,
hundredths of a dollar out. `ya` is the year of assessment, the year after the income is earned.
-/
namespace B01_11

/-- The share of gross royalties, in percent, that caps the income. From 2029 there is no cap. -/
def capPercent (ya : Nat) : Option Nat :=
  if ya ≤ 2026 then some 10 else if ya = 2027 then some 40 else if ya = 2028 then some 70 else none

/-- s 10(14), (14A), (14B): income is net royalties or the capped share of gross, whichever is less. s 10(15):
work published in a newspaper or periodical gets no cap. -/
def income (newspaper : Bool) (ya gross net : Nat) : Nat :=
  if newspaper then 100 * net else
    match capPercent ya with
    | some p => min (100 * net) (p * gross)
    | none => 100 * net

theorem newspaper_writer_counted_ten_times (ya gross : Nat) (h : ya ≤ 2026) :
    income true ya gross gross = 10 * income false ya gross gross := by
  simp [income, capPercent, h]; omega

theorem book_never_counted_more (ya gross net : Nat) :
    income false ya gross net ≤ income true ya gross net := by
  simp only [income]; cases capPercent ya <;> simp <;> omega

theorem gap_closes_from_2029 (ya gross net : Nat) (h : ya ≥ 2029) :
    income false ya gross net = income true ya gross net := by
  have h1 : ¬ ya ≤ 2026 := by omega
  have h2 : ¬ ya = 2027 := by omega
  have h3 : ¬ ya = 2028 := by omega
  simp [income, capPercent, h1, h2, h3]

/-- $1,000,000 of royalties, no expenses. -/
theorem example_numbers :
    income false 2026 1000000 1000000 = 100 * 100000 ∧ income false 2027 1000000 1000000 = 100 * 400000 ∧
    income false 2028 1000000 1000000 = 100 * 700000 ∧ income false 2029 1000000 1000000 = 100 * 1000000 ∧
    income true 2026 1000000 1000000 = 100 * 1000000 := by decide

#print axioms newspaper_writer_counted_ten_times
#print axioms book_never_counted_more
#print axioms gap_closes_from_2029
#print axioms example_numbers
end B01_11
