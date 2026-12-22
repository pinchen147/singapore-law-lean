import Law
import Tables.SingaporeAccountancyCommissionAct
import Tables.FinancialProcedureAct
import Tables.InterpretationAct
import Tables.AccountingAndCorporateRegulatoryAuthorityAct
import Tables.EmploymentAct
/-! Singapore Accountancy Commission Act 2013. 2020 Revised Edition. 123 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SingaporeAccountancyCommissionAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2(1) | 2(1)
Sch1 | 5(3) | 5(3)
Sch1:2 | 5(2)(a) | 5(2)(a)
Sch1:8 | 9 | Sch1:9
Sch1:10(2) | (1) | Sch1:10(1)
Sch1:10(3) | 14(2) | Sch1:14(2)
Sch1:10(3) | (1) | Sch1:10(1)
Sch1:12(1) | (2) | Sch1:12(2)
Sch1:14(2) | 10 | Sch1:10
Sch1:14(6) | (9) | Sch1:14(9)
Sch1:15(d) | 10 | Sch1:10
Sch1:15(d) | 14(2) | Sch1:14(2)
Sch2 | 21 | 21
Sch2:4 | 3 | Sch2:3
Sch3 | 2(1) | 2(1)
Sch3 | 33(1) | 33(1)
Sch3 | 34 | 34
2(1) | 5(1)(a) | 5(1)(a)
2(1) | 3 | Sch1:3
2(1) | First | Sch1
2(1) | 10 | 10
2(1) | 3 | 3
2(1) | 9(1) | 9(1)
2(1) | Third | Sch3
2(1)(a) | 5(1) | 5(1)
2(2) | 7 | Part7
2(3) | 25A(5) | 25A(5)
2(3) | 31 | 31
5(3) | First | Sch1
7(2) | (1) | 7(1)
9(2) | (1) | 9(1)
9(3) | (1) | 9(1)
9(4) | (1) | 9(1)
9(5)(c) | (1) | 9(1)
9(6) | (5) | 9(5)
11(2) | (1) | 11(1)
14(a) | 17 | 17
21 | Second | Sch2
22 | 24(1) | 24(1)
23(2) | (1) | 23(1)
23(4) | (1) | 23(1)
24(2) | (1) | 24(1)
24(6)(b) | (b) | 24(6)(b)
24(10) | (1) | 24(1)
25(5)(a) | (3) | 25(3)
25(5)(b) | (4) | 25(4)
25(6) | 25A(2) | 25A(2)
25(6) | 25A(3) | 25A(3)
25A(2) | (1) | 25A(1)
25A(3) | (2) | 25A(2)
25A(3) | (2) | 25A(2)
25A(4) | (3) | 25A(3)
25A(4) | (1) | 25A(1)
25A(4) | (2) | 25A(2)
25A(4) | (2) | 25A(2)
25A(5) | (2) | 25A(2)
25A(6) | 25 | 25
26(3) | (4) | 26(4)
26(3) | (5) | 26(5)
26(4) | (3)(b) | 26(3)(b)
26(5) | (4) | 26(4)
26(5) | (3)(b) | 26(3)(b)
27(2)(a) | (3) | 27(3)
27(3) | (2)(a) | 27(2)(a)
28(1) | (2) | 28(2)
28(3) | (4) | 28(4)
28(4) | (3) | 28(3)
29(2)(b) | 28(4) | 28(4)
29(3) | (4) | 29(4)
29(3) | (5) | 29(5)
29(3) | (2) | 29(2)
29(4) | (5) | 29(5)
29(4) | (3) | 29(3)
29(4)(a) | 28(4) | 28(4)
30(1)(a) | 26 | 26
30(1)(b) | 26 | 26
30(1)(c) | 28(3) | 28(3)
30(1)(d) | 28(4) | 28(4)
30(2) | (1) | 30(1)
30(3) | (1) | 30(1)
30(4) | (1) | 30(1)
30(4) | (2) | 30(2)
30(4) | (3) | 30(3)
30(5) | (1) | 30(1)
30(6) | (1) | 30(1)
31(1)(a) | 29(3) | 29(3)
31(1)(b) | 29(4) | 29(4)
31(1)(c) | 29(4) | 29(4)
31(2) | (1) | 31(1)
31(3) | (1) | 31(1)
31(4) | (1) | 31(1)
31(4) | (2) | 31(2)
31(4) | (3) | 31(3)
31(5) | (1) | 31(1)
31(6) | (1) | 31(1)
33(1) | 34 | 34
33(1) | Third | Sch3
34(1) | (2) | 34(2)
34(1) | Third | Sch3
34(1) | 33(1) | 33(1)
34(2) | (1) | 34(1)
34(2) | Third | Sch3
34(3) | 33(1) | 33(1)
34(3) | Third | Sch3
34(3) | Third | Sch3
34(4) | Third | Sch3
34(5) | (4) | 34(4)
34(5) | (b)(ii) | 34(4)(b)(ii)
34(6) | Third | Sch3
34(6)(b) | (5) | 34(5)
34(7) | (5) | 34(5)
34(7) | (6) | 34(6)
37(2) | (1) | 37(1)
40(1) | (3) | 40(3)
40(2)(a) | (1) | 40(1)
40(2)(b) | (1) | 40(1)
40(2)(c) | (1) | 40(1)
41(2) | (1) | 41(1)
41(3) | (1) | 41(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
13(b) | 20 | 20"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
19 | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Accounting and Corporate Regulatory Authority Act 2004. -/
noncomputable def toAccountingAndCorporateRegulatoryAuthorityAct : Tree Ref := refs% "
22 | 3 | 3"

theorem toAccountingAndCorporateRegulatoryAuthorityAct_checked : Checked provisions AccountingAndCorporateRegulatoryAuthorityAct.provisions toAccountingAndCorporateRegulatoryAuthorityAct .nil :=
  checked AccountingAndCorporateRegulatoryAuthorityAct.sorted (by decide +kernel)

/-- To Employment Act 1968. -/
noncomputable def toEmploymentAct : Tree Ref := refs% "
24(9) | 18A | 18A"

theorem toEmploymentAct_checked : Checked provisions EmploymentAct.provisions toEmploymentAct .nil :=
  checked EmploymentAct.sorted (by decide +kernel)

def counts : Counts := ⟨442, 123, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toFinancialProcedureAct.size + toInterpretationAct.size + toAccountingAndCorporateRegulatoryAuthorityAct.size + toEmploymentAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toFinancialProcedureAct_checked
#print axioms toInterpretationAct_checked
#print axioms toAccountingAndCorporateRegulatoryAuthorityAct_checked
#print axioms toEmploymentAct_checked

end Law.SingaporeAccountancyCommissionAct
