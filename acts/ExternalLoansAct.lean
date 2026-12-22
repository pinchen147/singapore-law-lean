import Law
import Tables.ExternalLoansAct
import Tables.SignificantInfrastructureGovernmentLoanAct
/-! External Loans Act 1968. 2020 Revised Edition. 10 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ExternalLoansAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(2) | (3) | 2(3)
2(5) | (4) | 2(4)
3(5) | (1) | 3(1)
3(5) | (2) | 3(2)
3(5) | (3) | 3(3)
3(5) | (4) | 3(4)
3(5) | (2) | 3(2)
5(1) | 4 | 4
5(3) | (2) | 5(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Significant Infrastructure Government Loan Act 2021. -/
noncomputable def toSignificantInfrastructureGovernmentLoanAct : Tree Ref := refs% "
2(1)(a) | 11 | 11"

theorem toSignificantInfrastructureGovernmentLoanAct_checked : Checked provisions SignificantInfrastructureGovernmentLoanAct.provisions toSignificantInfrastructureGovernmentLoanAct .nil :=
  checked SignificantInfrastructureGovernmentLoanAct.sorted (by decide +kernel)

def counts : Counts := ⟨32, 10, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toSignificantInfrastructureGovernmentLoanAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toSignificantInfrastructureGovernmentLoanAct_checked

end Law.ExternalLoansAct
