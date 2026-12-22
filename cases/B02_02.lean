/-!
Commission agents: one dollar over $50,000 can cost about $750 in tax.
Provisions: Income Tax Act 1947, s 14ZB(2) and (6), s 39(1)(a); Second Schedule, Part A, Table 3.
Assumptions: one prescribed activity; other prescribed conditions met; no other rate or amount
prescribed; no election out; some deductible expense; resident individual aged 55 or under
with no other income and only the $1,000 earned income relief.
Units: commission and expenses in whole dollars; chargeable income in cents; tax in thousandths
of a cent.
-/
namespace B02_02

/-- s 14ZB(6), paragraph (b) of "qualifying individual": total commission within $50,000. -/
def qualifies (g : Nat) : Bool := g ≤ 50000

/-- s 14ZB(2): 25% of commission in place of real expenses `e`; otherwise only `e` counts. -/
def netIncome (g e : Nat) : Nat := if qualifies g then 100 * g - 25 * g else 100 * g - 100 * e

/-- s 39(1)(a): earned income relief of $1,000, or all of the earned income if that is less. -/
def chargeable (g e : Nat) : Nat := netIncome g e - 100000

/-- Second Schedule rates: nil on $20,000, 2% on $10,000, 3.5% on $10,000, 7% on $40,000. -/
def tax (c : Nat) : Nat :=
  20 * min (c - 2000000) 1000000 + 35 * min (c - 3000000) 1000000
    + 70 * min (c - 4000000) 4000000

/-- The extra dollar raises net income exactly when real expenses are $12,500 or less. -/
theorem worse_iff_low_expenses (e : Nat) :
    netIncome 50001 e > netIncome 50000 e ↔ e ≤ 12500 := by
  simp [netIncome, qualifies]
  omega

/-- With $1 of expenses, every commission from $50,001 to $80,000 bears at least $752.50 more
tax than a commission of $50,000. -/
theorem jump_for_all (g : Nat) (h1 : 50000 < g) (h2 : g ≤ 80000) :
    tax (chargeable g 1) ≥ tax (chargeable 50000 1) + 75250000 := by
  have hg : netIncome g 1 = 100 * g - 100 := by
    have : ¬ g ≤ 50000 := by omega
    simp [netIncome, qualifies, this]
  have h0 : netIncome 50000 1 = 3750000 := by simp [netIncome, qualifies]
  unfold chargeable tax
  rw [hg, h0]
  omega

/-- $427.50 of tax at $50,000; $1,180 at $50,001. -/
theorem example_tax :
    tax (chargeable 50000 1) = 42750000 ∧ tax (chargeable 50001 1) = 118000000 := by decide

#print axioms worse_iff_low_expenses
#print axioms jump_for_all
#print axioms example_tax
end B02_02
