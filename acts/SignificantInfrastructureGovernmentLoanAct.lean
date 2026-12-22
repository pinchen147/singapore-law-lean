import Law
import Tables.SignificantInfrastructureGovernmentLoanAct
import Tables.GovernmentSecuritiesAct
import Tables.FinancialProcedureAct
/-! Significant Infrastructure Government Loan Act 2021. 2020 Revised Edition. 54 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SignificantInfrastructureGovernmentLoanAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(c) | 11 | 11
2(b) | (b) | 2(b)
5(1) | (2) | 5(2)
5(1) | (a) | 5(1)(a)
5(1) | (b) | 5(1)(b)
5(2) | (1)(a) | 5(1)(a)
5(2)(b) | 18 | 18
5(3) | (1)(b) | 5(1)(b)
5(4) | (1)(b) | 5(1)(b)
5(5) | (1)(a) | 5(1)(a)
5(5) | (b) | 5(1)(b)
5(5)(a) | (1)(a)(i) | 5(1)(a)(i)
5(5)(b) | (1)(a)(ii) | 5(1)(a)(ii)
5(5)(b)(ii) | (a) | 5(5)(a)
5(5)(c) | (1)(b) | 5(1)(b)
10(1) | 5(2) | 5(2)
10(2) | 5(2) | 5(2)
11(3)(a) | (2)(a) | 11(2)(a)
11(3)(a) | (b) | 11(2)(b)
11(3)(a) | (c) | 11(2)(c)
11(3)(b) | (a) | 11(3)(a)
11(3)(b) | (2)(a) | 11(2)(a)
11(3)(b) | (b) | 11(2)(b)
11(3)(b) | (c) | 11(2)(c)
11(4)(b) | (2)(a) | 11(2)(a)
11(4)(b) | (b) | 11(2)(b)
11(4)(b) | (c) | 11(2)(c)
11(6) | (5) | 11(5)
11(7)(b) | (a) | 11(7)(a)
11(7)(b) | (a) | 11(7)(a)
12 | 13 | 13
12 | 18 | 18
13(3) | (2) | 13(2)
14(1) | (2) | 14(2)
14(2) | 12(b)(i) | 12(b)(i)
14(3)(b) | 12(b)(i) | 12(b)(i)
15(b) | 12(b)(i) | 12(b)(i)
15(c) | 13 | 13
17(1)(b) | (a) | 17(1)(a)
17(2) | (1) | 17(1)
17(3) | (1) | 17(1)
18(1) | (2) | 18(2)
18(2) | (1) | 18(1)
18(2)(b) | (a) | 18(2)(a)
20(2) | (1) | 20(1)
21(1) | 20 | 20
21(2)(a) | 20 | 20
21(2)(b) | 20 | 20
21(4) | 20 | 20
21(5) | 20 | 20
23(2) | (1) | 23(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Government Securities Act 1992. -/
noncomputable def toGovernmentSecuritiesAct : Tree Ref := refs% "
2(b) | 7A | Part7A"

theorem toGovernmentSecuritiesAct_checked : Checked provisions GovernmentSecuritiesAct.provisions toGovernmentSecuritiesAct .nil :=
  checked GovernmentSecuritiesAct.sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
10(2) | 6 | 6
18(5) | 7 | 7"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

def counts : Counts := ⟨165, 54, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toGovernmentSecuritiesAct.size + toFinancialProcedureAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toGovernmentSecuritiesAct_checked
#print axioms toFinancialProcedureAct_checked

end Law.SignificantInfrastructureGovernmentLoanAct
