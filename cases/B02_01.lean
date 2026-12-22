/-!
Two $50,000 side businesses: $20,000 flat deduction. One earning $50,001: no flat deduction.
Provisions: Finance (Income Taxes) Act 2026, new s 14ZL(3) and (4) of the Income Tax Act 1947;
Second Schedule, Part A, Table 3 (rates for chargeable income up to $80,000).
Assumptions: separate trades, each with some deductible expense; no other rate or amount prescribed;
no election out; no partnership, driving, delivery or commission income; resident individual;
no other income or reliefs in the tax figures.
Units: gross and expenses in whole dollars; deductions and chargeable income in cents;
tax in thousandths of a cent.
-/
namespace B02_01

/-- s 14ZL(3) and (4): flat deduction in cents for one trade grossing `g` dollars. -/
def flat (g : Nat) : Nat := if g > 50000 then 0 else 20 * g

/-- s 14ZL(3) and (4) across all of a person's trades: the ceiling is tested on each one. -/
def flatAll : List Nat → Nat
  | [] => 0
  | g :: rest => flat g + flatAll rest

/-- Chargeable income in cents from one trade: the flat deduction replaces real expenses `e`,
unless s 14ZL(4) switches it off, when the real expenses count. -/
def chargeable (g e : Nat) : Nat := if g > 50000 then 100 * g - 100 * e else 100 * g - flat g

/-- Second Schedule rates: nil on $20,000, 2% on $10,000, 3.5% on $10,000, 7% on $40,000. -/
def tax (c : Nat) : Nat :=
  20 * min (c - 2000000) 1000000 + 35 * min (c - 3000000) 1000000
    + 70 * min (c - 4000000) 4000000

/-- Any total, split into trades of at most $50,000 each, earns the full 20%. -/
theorem split_gets_full_rate (l : List Nat) (h : ∀ g ∈ l, g ≤ 50000) :
    flatAll l = 20 * l.sum := by
  induction l with
  | nil => rfl
  | cons g rest ih =>
    have h1 : g ≤ 50000 := h g (by simp)
    have h2 := ih (fun x hx => h x (by simp [hx]))
    simp only [flatAll, flat, List.sum_cons, h2]
    split <;> omega

/-- One trade above $50,000 gets no flat deduction, however large it is. -/
theorem single_over_gets_none (g : Nat) (h : g > 50000) : flatAll [g] = 0 := by
  simp [flatAll, flat, h]

/-- $50,000 twice gives $20,000; $50,001 once gives nothing. -/
theorem example_deductions : flatAll [50000, 50000] = 2000000 ∧ flatAll [50001] = 0 := by decide

/-- At $50,001 the person is taxed on more than at $50,000 exactly when real expenses
are $10,000 or less. -/
theorem worse_iff_low_expenses (e : Nat) :
    chargeable 50001 e > chargeable 50000 e ↔ e ≤ 10000 := by
  simp [chargeable, flat]
  omega

/-- With $1 of expenses, tax goes from $550 to $1,250: one more dollar earned costs $700. -/
theorem example_tax :
    tax (chargeable 50000 1) = 550 * 100000 ∧ tax (chargeable 50001 1) = 1250 * 100000 := by decide

#print axioms split_gets_full_rate
#print axioms single_over_gets_none
#print axioms example_deductions
#print axioms worse_iff_low_expenses
#print axioms example_tax
end B02_01
