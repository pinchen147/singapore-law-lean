/-!
# Security licence test names deals with your debtors, not your creditors

Provisions: Private Security Industry Act 2007, s 21(8)(d); compared with Cybersecurity Act 2018, s 26.

Assumptions: "debtors" means people who owe the applicant money and "creditors" people the applicant owes;
a composition is a settlement of a debt for less than is owed; no one owes money to himself. Section 21(9) lets
the officer consider other matters too, so this is only about what paragraph (d) names.
-/
namespace B07_11

/-- A debt settled for less: who owed it, who was owed, and the amounts. People are numbered. -/
structure Composition where
  debtor : Nat
  creditor : Nat
  owed : Nat
  accepted : Nat

/-- Private Security Industry Act 2007, s 21(8)(d): "a composition with the person's … debtors". -/
def NamedBySecurityAct (applicant : Nat) (c : Composition) : Prop := c.creditor = applicant

/-- Cybersecurity Act 2018, s 26: "a composition with the creditors of the individual". -/
def NamedByCybersecurityAct (applicant : Nat) (c : Composition) : Prop := c.debtor = applicant

/-- No settlement is named by both Acts for the same applicant. -/
theorem no_settlement_named_by_both (applicant : Nat) (c : Composition)
    (hself : c.debtor ≠ c.creditor) :
    ¬ (NamedBySecurityAct applicant c ∧ NamedByCybersecurityAct applicant c) := by
  simp only [NamedBySecurityAct, NamedByCybersecurityAct]; omega

/-- However little an applicant repays of what he owes, paragraph (d) does not name the settlement. -/
theorem unpaid_own_debts_not_named (applicant creditor owed accepted : Nat)
    (hself : applicant ≠ creditor) :
    ¬ NamedBySecurityAct applicant ⟨applicant, creditor, owed, accepted⟩ := by
  simp only [NamedBySecurityAct]; omega

/-- Applicant 1 owes person 9 $100,000 and pays $30,000; applicant 2 is owed the same and accepts $30,000. -/
theorem two_applicants :
    ¬ NamedBySecurityAct 1 ⟨1, 9, 100000, 30000⟩ ∧ NamedBySecurityAct 2 ⟨9, 2, 100000, 30000⟩ := by
  simp [NamedBySecurityAct]

#print axioms no_settlement_named_by_both
#print axioms unpaid_own_debts_not_named
#print axioms two_applicants
end B07_11
