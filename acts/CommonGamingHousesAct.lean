import Law
import Tables.CommonGamingHousesAct
import Tables.CriminalProcedureCode
/-! Common Gaming Houses Act 1961. 2020 Revised Edition. 21 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CommonGamingHousesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1) | (4) | 2(4)
4(1)(d) | 7 | 7
4(1)(d) | 8 | 8
4(1)(d) | 9 | 9
4(2) | (1)(d) | 4(1)(d)
8(4) | (2) | 8(2)
8(5)(a) | (2) | 8(2)
8(5)(b) | (2) | 8(2)
8(5)(c) | (2) | 8(2)
8(5)(c) | (4) | 8(4)
8(6) | (2) | 8(2)
8(6) | (3) | 8(3)
8(6) | (4) | 8(4)
15 | 14 | 14
16(1) | 13 | 13
16(1) | 14 | 14
23 | 4 | 4
24(2) | (1) | 24(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
23 | 1 | Part5Div1
23 | 2 | Part5Div2
23 | 5 | Part5"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

def counts : Counts := ⟨88, 21, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCriminalProcedureCode.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCriminalProcedureCode_checked

end Law.CommonGamingHousesAct
