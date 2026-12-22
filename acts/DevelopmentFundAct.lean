import Law
import Tables.DevelopmentFundAct
import Tables.FinancialProcedureAct
import Tables.SignificantInfrastructureGovernmentLoanAct
/-! Development Fund Act 1959. 2020 Revised Edition. 16 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.DevelopmentFundAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 3 | 3
Sch:3 | 1 | Sch:1
Sch:4 | 1 | Sch:1
Sch:4 | 2 | Sch:2
Sch:4 | 3 | Sch:3
Sch:6 | 1 | Sch:1
Sch:6 | 4 | Sch:4
Sch:7(2) | (1) | Sch:7(1)
3 | 5 | 5
3 | the Schedule | Sch
5(2) | (1) | 5(1)
6(2) | 4(1) | 4(1)
6(3) | (2) | 6(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
Sch:7(2) | 7A | 7A"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

/-- To Significant Infrastructure Government Loan Act 2021. -/
noncomputable def toSignificantInfrastructureGovernmentLoanAct : Tree Ref := refs% "
5(1) | 11 | 11
5(2) | 11 | 11"

theorem toSignificantInfrastructureGovernmentLoanAct_checked : Checked provisions SignificantInfrastructureGovernmentLoanAct.provisions toSignificantInfrastructureGovernmentLoanAct .nil :=
  checked SignificantInfrastructureGovernmentLoanAct.sorted (by decide +kernel)

def counts : Counts := ⟨31, 16, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toFinancialProcedureAct.size + toSignificantInfrastructureGovernmentLoanAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toFinancialProcedureAct_checked
#print axioms toSignificantInfrastructureGovernmentLoanAct_checked

end Law.DevelopmentFundAct
