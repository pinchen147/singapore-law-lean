/-!
# Insolvent company pays shareholders: buyback, up to three years; illegal dividend, up to one

Provisions: Companies Act 1967, s 76F(3) (approving a buyback knowing the company is not solvent) and
s 403(1), (2)(a) (wilfully paying a dividend otherwise than out of profits).

The company has no profits. Before payment its assets already fall short of liabilities,
including contingent liabilities. The director knows this and approves the buyback or
wilfully pays or permits the dividend. Only positive payments are compared.
This is one sufficient ground for insolvency under s 76F(4)(c). The model does not decide
solvency in other cases or address civil liability.
-/
namespace B10_08

structure Company where
  assets : Nat
  liabilities : Nat
  profits : Nat

/-- Maximum fine in dollars and maximum jail in months. -/
structure Cap where
  fine : Nat
  jail : Nat
deriving DecidableEq

/-- s 76F(3), for a payment that buys back shares. -/
def buyback (c : Company) (payment : Nat) : Cap :=
  if 0 < payment ∧ c.assets < c.liabilities then ⟨100000, 36⟩ else ⟨0, 0⟩

/-- s 403(2)(a), for a payment made as a dividend. -/
def dividend (c : Company) (payment : Nat) : Cap :=
  if c.profits < payment then ⟨5000, 12⟩ else ⟨0, 0⟩

/-- For a company with no profits whose assets already fall short of liabilities,
every positive payment in the model carries 20 times the maximum fine and 3 times
the maximum jail term as a buyback compared with a dividend. -/
theorem same_cash_different_cap (c : Company) (payment : Nat) (hp : 0 < payment)
    (insolvent : c.assets < c.liabilities) (noProfit : c.profits = 0) :
    (buyback c payment).fine = 20 * (dividend c payment).fine ∧
    (buyback c payment).jail = 3 * (dividend c payment).jail := by
  simp [buyback, dividend, hp, insolvent, noProfit]

/-- Owes $1,000,000, holds $500,000, pays out $400,000. -/
theorem example_payout :
    buyback ⟨500000, 1000000, 0⟩ 400000 = ⟨100000, 36⟩ ∧
    dividend ⟨500000, 1000000, 0⟩ 400000 = ⟨5000, 12⟩ := by decide

#print axioms same_cash_different_cap
#print axioms example_payout

end B10_08
