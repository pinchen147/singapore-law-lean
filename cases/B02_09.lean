/-!
A business begun before 1969 still has its own final-year tax rule.
Provisions: Income Tax Act 1947, s 35(1) and s 35A(1) and (2).
Assumptions: the same source has run without a break; calendar-year accounts; the source gives no
statutory income for years of assessment after the one in which it ends (the Act does not say so
in s 35A; it follows if s 35A is the whole computation for the closing years).
Money in whole dollars.
-/
namespace B02_09

/-- Statutory income for year of assessment `ya` from a source that ends in year `c`, where
`inc y` is the income of year `y`. `old` means it began before 1 January 1969. -/
def statutory (old : Bool) (c : Nat) (inc : Nat → Nat) (ya : Nat) : Nat :=
  if old then
    if ya > c then 0                                        -- assumption stated above
    else if ya = c then inc c                               -- s 35A(2)(a)
    else if ya + 1 = c then max (inc (ya - 1)) (inc ya)     -- s 35A(2)(b)
    else inc (ya - 1)                                       -- s 35(1)
  else inc (ya - 1)                                         -- s 35(1)

/-- Total over the three closing years of assessment, `c - 1`, `c` and `c + 1`. -/
def closing (old : Bool) (c : Nat) (inc : Nat → Nat) : Nat :=
  statutory old c inc (c - 1) + statutory old c inc c + statutory old c inc (c + 1)

/-- For every income history, the pre-1969 rule leaves out exactly the smaller of the incomes of
the two years before the last. -/
theorem smaller_year_escapes (c : Nat) (hc : c ≥ 2) (inc : Nat → Nat) :
    closing false c inc = closing true c inc + min (inc (c - 2)) (inc (c - 1)) := by
  have h1 : ¬ (c - 1 > c) := by omega
  have h2 : ¬ (c - 1 = c) := by omega
  have h3 : c - 1 + 1 = c := by omega
  have h4 : c - 1 - 1 = c - 2 := by omega
  have h5 : c + 1 > c := by omega
  simp only [closing, statutory, h1, h2, h3, h4, h5, ite_true, ite_false, Nat.lt_irrefl,
    gt_iff_lt, Nat.add_sub_cancel, Bool.false_eq_true]
  omega

/-- Income of $30,000 in 2019, $50,000 in 2020, $40,000 in 2021. -/
def shop (y : Nat) : Nat := if y = 2019 then 30000 else if y = 2020 then 50000 else 40000

/-- Closing in 2021: $90,000 is taxed for the 1968 shop, $120,000 for the 1969 one. -/
theorem example_shop : closing true 2021 shop = 90000 ∧ closing false 2021 shop = 120000 := by
  decide

#print axioms smaller_year_escapes
#print axioms example_shop
end B02_09
