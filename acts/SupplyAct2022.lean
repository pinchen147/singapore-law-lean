import Law
import Tables.SupplyAct2022
import Tables.FinancialProcedureAct
/-! Supply Act 2022. Act 12 of 2022. 12 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SupplyAct2022

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 3(3) | 3(3)
Sch | 4(3) | 4(3)
3(2) | (1) | 3(1)
3(3) | (1) | 3(1)
3(3) | the Schedule | Sch
4(2) | (1) | 4(1)
4(3) | (1) | 4(1)
4(3) | the Schedule | Sch
5 | 3(2) | 3(2)
5 | 4(2) | 4(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
5 | 17(4) | 17(4)
5 | 17A | 17A"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

def counts : Counts := ⟨12, 12, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toFinancialProcedureAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toFinancialProcedureAct_checked

end Law.SupplyAct2022
