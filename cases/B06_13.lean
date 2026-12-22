/-!
# Lend a friend $100 for $101 and you're presumed a moneylender until disproved

Provisions: Moneylenders Act 2008, ss 2 ("unlicensed moneylender"), 3 and 19(3)(a).

Assumptions: the lender is in none of the exceptions in s 19(4). Whole dollars.
-/
namespace B06_13

structure Loan where
  lent : Nat
  repay : Nat

structure Lender where
  excluded : Bool
  licensedOrExempt : Bool
  /-- The lender has proved that he or she is not a moneylender. -/
  disproved : Bool

/-- s 3: lends money for a larger sum, is not excluded, and has not proved the contrary. -/
def Presumed (p : Lender) (l : Loan) : Prop :=
  p.excluded = false ∧ l.lent < l.repay ∧ p.disproved = false

/-- s 2 with s 19(3)(a): an unlicensed moneylender's loan cannot be enforced. -/
def Unenforceable (p : Lender) (l : Loan) : Prop := Presumed p l ∧ p.licensedOrExempt = false

/-- An ordinary person who has not yet proved anything. -/
def friend : Lender := ⟨false, false, false⟩

/-- For a loan of any size, one extra dollar is enough. -/
theorem one_dollar_is_enough (n : Nat) :
    Presumed friend ⟨n, n + 1⟩ ∧ Unenforceable friend ⟨n, n + 1⟩ :=
  ⟨⟨rfl, Nat.lt_succ_self n, rfl⟩, ⟨rfl, Nat.lt_succ_self n, rfl⟩, rfl⟩

/-- Nobody is presumed a moneylender for getting back only what was lent, or less. -/
theorem no_gain_no_presumption (p : Lender) (l : Loan) (h : l.repay ≤ l.lent) : ¬ Presumed p l := by
  rintro ⟨_, h', _⟩; omega

/-- Proving the contrary removes the presumption for every loan. -/
theorem proof_removes_it (p : Lender) (l : Loan) (h : p.disproved = true) : ¬ Presumed p l := by
  rintro ⟨_, _, h'⟩; rw [h] at h'; exact Bool.noConfusion h'

theorem example_loan : Presumed friend ⟨100, 101⟩ ∧ ¬ Presumed friend ⟨100, 100⟩ :=
  ⟨(one_dollar_is_enough 100).1, no_gain_no_presumption friend ⟨100, 100⟩ (Nat.le_refl 100)⟩

#print axioms one_dollar_is_enough
#print axioms no_gain_no_presumption
#print axioms proof_removes_it
#print axioms example_loan
end B06_13
