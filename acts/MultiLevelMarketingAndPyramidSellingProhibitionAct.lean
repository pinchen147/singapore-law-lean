import Law
import Tables.MultiLevelMarketingAndPyramidSellingProhibitionAct
import Tables.CriminalProcedureCode
/-! Multi-Level Marketing and Pyramid Selling (Prohibition) Act 1973. 2020 Revised Edition. 13 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MultiLevelMarketingAndPyramidSellingProhibitionAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1)(c) | (a) | 2(1)(a)
2(1)(c) | (b) | 2(1)(b)
3(2) | (1) | 3(1)
4(2) | (1) | 4(1)
5(2) | (1) | 5(1)
6(2) | (1) | 6(1)
7(1) | 3(2) | 3(2)
7(2) | (1) | 7(1)
7(3) | 3(2) | 3(2)
7(3) | (1) | 7(1)
7(4) | (1) | 7(1)
7(4) | (1) | 7(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
7(3) | 148 | 148"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

def counts : Counts := ⟨36, 13, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCriminalProcedureCode.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCriminalProcedureCode_checked

end Law.MultiLevelMarketingAndPyramidSellingProhibitionAct
