import Law
import Tables.FinancialProcedureAct
import Tables.ConstitutionOfTheRepublicOfSingapore
import Tables.SignificantInfrastructureGovernmentLoanAct
import Tables.AuditAct
/-! Financial Procedure Act 1966. 2020 Revised Edition. 47 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.FinancialProcedureAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 7(7) | 7(7)
Sch | (9) | 7(9)
6(a) | (b) | 6(b)
7(3) | (4) | 7(4)
7(3)(h) | 8 | 8
7(4) | (3) | 7(3)
7(5) | (3) | 7(3)
7(6) | (3) | 7(3)
7(7) | (3) | 7(3)
7(7) | the Schedule | Sch
7(7) | 8 | 8
7(8) | (7) | 7(7)
7(9) | the Schedule | Sch
7A(1) | 7 | 7
7A(3) | (2) | 7A(2)
8(5) | (4) | 8(4)
11(2) | 17(4) | 17(4)
12(2)(b) | (4) | 12(4)
14 | 8(3) | 8(3)
17(3) | (2) | 17(2)
17(4) | (1) | 17(1)
17A(2) | (1) | 17A(1)
18(2) | (1)(h) | 18(1)(h)
18(2)(a) | 24 | 24
20(2) | 21 | 21
20(2) | 22 | 22
21 | 20 | 20
23 | 20 | 20
23 | 22 | 22"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
2(1) | 145 | 145
2(1) | 148(4) | 148(4)
12(3)(a)(i) | 148A(2) | 148A(2)
12(3)(a)(ii) | 148B(1) | 148B(1)
12(3)(b)(i) | 148B(2) | 148B(2)
12(3)(b)(ii) | 148B(4) | 148B(4)
15(2) | 144 | 144
17(1) | 147(1) | 147(1)
18(1)(a) | 146 | 146
18(1)(a) | 147 | 147
18(1)(a) | 148 | 148
18(1)(a) | 148B | 148B
18(1)(a) | 148C | 148C
24(1)(h)(i) | 147(5) | 147(5)
24(1)(h)(ii) | 147(5) | 147(5)"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

/-- To Significant Infrastructure Government Loan Act 2021. -/
noncomputable def toSignificantInfrastructureGovernmentLoanAct : Tree Ref := refs% "
2(2) | 2 | 2
2(2) | 11 | 11"

theorem toSignificantInfrastructureGovernmentLoanAct_checked : Checked provisions SignificantInfrastructureGovernmentLoanAct.provisions toSignificantInfrastructureGovernmentLoanAct .nil :=
  checked SignificantInfrastructureGovernmentLoanAct.sorted (by decide +kernel)

/-- To Audit Act 1966. -/
noncomputable def toAuditAct : Tree Ref := refs% "
18(1) | 8 | 8"

theorem toAuditAct_checked : Checked provisions AuditAct.provisions toAuditAct .nil :=
  checked AuditAct.sorted (by decide +kernel)

def counts : Counts := ⟨135, 47, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toConstitutionOfTheRepublicOfSingapore.size + toSignificantInfrastructureGovernmentLoanAct.size + toAuditAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked
#print axioms toSignificantInfrastructureGovernmentLoanAct_checked
#print axioms toAuditAct_checked

end Law.FinancialProcedureAct
