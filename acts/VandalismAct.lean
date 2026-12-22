import Law
import Tables.VandalismAct
import Tables.CriminalProcedureCode
import Tables.PenalCode
/-! Vandalism Act 1966. 2020 Revised Edition. 12 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.VandalismAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
3(a) | (a)(i) | 2(a)(i)
3(a) | 2 | 2
3(b) | (a)(ii) | 2(a)(ii)
3(b) | (iii) | 2(a)(iii)
4(1) | (a) | 2(a)
4(1) | 2 | 2
4(2) | (1) | 4(1)
5 | 4(1) | 4(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
3 | 325(1) | 325(1)
3 | 330(1) | 330(1)"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
7 | 411 | 411
8 | 411 | 411"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

def counts : Counts := ⟨17, 12, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCriminalProcedureCode.size + toPenalCode.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toPenalCode_checked

end Law.VandalismAct
