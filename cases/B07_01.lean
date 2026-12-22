/-!
# Paying off your mortgage can stop you being an accredited investor

Provisions: Securities and Futures Act 2001, s 4A(1)(a)(i) and s 4A(1A).

Assumptions: the dollar figures in the Act apply (the Authority has prescribed no others); the home is
the primary residence; the only debt is the loan secured on it; the repayment comes from financial assets.
Amounts are whole Singapore dollars.
-/
namespace B07_01

/-- One individual. `financial` is net of related liabilities, `other` is everything else owned. -/
structure Person where
  home : Int
  loan : Int
  financial : Int
  other : Int
  income : Int

/-- What the person is really worth. -/
def trueWealth (p : Person) : Int := p.home - p.loan + p.financial + p.other

/-- s 4A(1A): the home counts net of the secured loan, or $1 million, whichever is lower. -/
def homeValue (p : Person) : Int := min (p.home - p.loan) 1000000

/-- Net personal assets for s 4A(1)(a)(i)(A). -/
def countedWealth (p : Person) : Int := homeValue p + p.financial + p.other

/-- s 4A(1)(a)(i): any one of the three routes is enough. -/
def Accredited (p : Person) : Prop :=
  countedWealth p > 2000000 ∨ p.financial > 1000000 ∨ p.income ≥ 300000

instance (p : Person) : Decidable (Accredited p) := by unfold Accredited; infer_instance

/-- Use `r` dollars of financial assets to repay `r` dollars of the home loan. -/
def repay (p : Person) (r : Int) : Person :=
  { p with loan := p.loan - r, financial := p.financial - r }

theorem repaying_keeps_true_wealth (p : Person) (r : Int) :
    trueWealth (repay p r) = trueWealth p := by
  simp only [trueWealth, repay]; omega

theorem repaying_cuts_counted_wealth (p : Person) (r : Int) (hr : 0 ≤ r)
    (hhome : p.home - p.loan ≥ 1000000) :
    countedWealth (repay p r) = countedWealth p - r := by
  simp only [countedWealth, homeValue, repay]; omega

theorem repaying_never_helps (p : Person) (r : Int) (hr : 0 ≤ r)
    (h : Accredited (repay p r)) : Accredited p := by
  simp only [Accredited, countedWealth, homeValue, repay] at *; omega

theorem large_enough_repayment_loses_status (p : Person) (r : Int) (hr : 0 ≤ r)
    (hhome : p.home - p.loan ≥ 1000000) (hbefore : countedWealth p > 2000000)
    (hfin : p.financial ≤ 1000000) (hinc : p.income < 300000)
    (hbig : r ≥ countedWealth p - 2000000) :
    Accredited p ∧ ¬ Accredited (repay p r) := by
  simp only [Accredited, countedWealth, homeValue, repay] at *; omega

/-- $3,000,000 home, $2,000,000 loan, $900,000 deposits, $200,000 paintings. -/
def example1 : Person := ⟨3000000, 2000000, 900000, 200000, 0⟩

theorem example_numbers :
    trueWealth example1 = 2100000 ∧ trueWealth (repay example1 500000) = 2100000 ∧
    countedWealth example1 = 2100000 ∧ countedWealth (repay example1 500000) = 1600000 ∧
    Accredited example1 ∧ ¬ Accredited (repay example1 500000) := by decide

#print axioms repaying_keeps_true_wealth
#print axioms repaying_cuts_counted_wealth
#print axioms repaying_never_helps
#print axioms large_enough_repayment_loses_status
#print axioms example_numbers
end B07_01
