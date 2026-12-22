import Law
import Tables.DangerousFireworksAct
import Tables.CriminalProcedureCode
/-! Dangerous Fireworks Act 1972. 2020 Revised Edition. 14 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.DangerousFireworksAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
3(2) | (1) | 3(1)
4(2) | (1) | 4(1)
4(3) | (1) | 4(1)
4(5) | (4) | 4(4)
4(6) | 3(2) | 3(2)
4(6) | (1) | 4(1)
4(6) | 3(1) | 3(1)
6(1)(b) | 3(1)(a) | 3(1)(a)
6(1)(b) | 5 | 5
6(2) | 3(1)(b) | 3(1)(b)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
4(2) | 325(1) | 325(1)
4(2) | 330(1) | 330(1)
6(2)(b) | 325(1) | 325(1)
6(2)(b) | 330(1) | 330(1)"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

def counts : Counts := ⟨34, 14, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCriminalProcedureCode.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCriminalProcedureCode_checked

end Law.DangerousFireworksAct
