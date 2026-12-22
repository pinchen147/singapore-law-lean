/-!
# Insolvent company pays shareholders: buyback, up to three years; illegal dividend, up to one

Provisions: Companies Act 1967, s 76F(3) (approving a buyback knowing the company is not solvent) and
s 403(1), (2)(a) (wilfully paying a dividend otherwise than out of profits).

Assumptions: the director knows the facts and acts wilfully; solvency is reduced to assets covering
liabilities (s 76F(4)(c)); only the criminal maximum in these two sections is compared.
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

/-- For every insolvent company without profits and every payment, the buyback route carries 20 times
the fine and 3 times the jail of the dividend route. -/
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
