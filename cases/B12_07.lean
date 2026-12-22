/-!
# Miss one yearly form and even a rich LLP is deemed unable to pay

Provisions: Limited Liability Partnerships Act 2005, s 30(1), (3) and (5)(b);
Fifth Schedule para 3(1)(c) and (2)(d).

Assumptions
* No extension of time was granted under s 30(4).
* Only the deeming rule in para 3(2)(d) is modelled, not the other three limbs of para 3(2).
* The court "may" wind up. The theorems show that the ground exists, not that an order follows.
-/
namespace B12_07

/-- The two declarations s 30(1) allows. -/
inductive Declaration
  | canPay      -- s 30(1)(a)
  | cannotPay   -- s 30(1)(b)
deriving DecidableEq

/-- A partnership's money, and what it has filed for the current period. -/
structure Firm where
  cash : Nat
  debts : Nat
  filedOnTime : Option Declaration
  filedLate : List Declaration

/-- Fifth Schedule para 3(2)(d): no declaration as required, until a "can pay" one is lodged. -/
def DeemedUnable (f : Firm) : Prop :=
  f.filedOnTime = none ∧ Declaration.canPay ∉ f.filedLate

/-- However rich the firm, missing the deadline makes it "unable to pay its debts". -/
theorem rich_but_late (cash debts : Nat) : DeemedUnable ⟨cash, debts, none, []⟩ := by
  simp [DeemedUnable]

/-- However poor the firm, an honest "cannot pay" filed on time keeps it outside this rule. -/
theorem poor_but_punctual (cash debts : Nat) (late : List Declaration) :
    ¬ DeemedUnable ⟨cash, debts, some .cannotPay, late⟩ := by
  simp [DeemedUnable]

/-- Money never matters to this rule: changing cash and debts changes nothing. -/
theorem money_is_irrelevant (f : Firm) (c d : Nat) :
    DeemedUnable { f with cash := c, debts := d } ↔ DeemedUnable f := Iff.rfl

/-- Once late, filing honest "cannot pay" declarations, however many, never lifts the label. -/
theorem honest_late_filing_never_cures (cash debts n : Nat) :
    DeemedUnable ⟨cash, debts, none, List.replicate n .cannotPay⟩ := by
  simp [DeemedUnable, List.mem_replicate]

/-- $10 million in cash, $1,000 owed, late: caught. $0 in cash, $1,000 owed, on time: not caught. -/
theorem example_two_firms :
    DeemedUnable ⟨10000000, 1000, none, []⟩ ∧ ¬ DeemedUnable ⟨0, 1000, some .cannotPay, []⟩ :=
  ⟨rich_but_late _ _, poor_but_punctual _ _ _⟩

#print axioms rich_but_late
#print axioms poor_but_punctual
#print axioms money_is_irrelevant
#print axioms honest_late_filing_never_cures
#print axioms example_two_firms
end B12_07
