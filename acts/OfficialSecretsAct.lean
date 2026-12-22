import Law
import Tables.OfficialSecretsAct
import Tables.CriminalProcedureCode
/-! Official Secrets Act 1935. 2020 Revised Edition. 25 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.OfficialSecretsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2(1) | 2(1)
Sch | (3) | 2(3)
2(1) | 18 | 18
2(1)(f) | the Schedule | Sch
2(3) | the Schedule | Sch
3(3) | (2) | 3(2)
3(3) | (8) | 3(8)
3(4) | (3) | 3(3)
3(6) | 6 | 6
3(6) | 7 | 7
4(3) | 3 | 3
5(3) | (1) | 5(1)
5(4) | (3) | 5(3)
6(3) | 3(6) | 3(6)
7(1) | 3 | 3
7(2) | (1) | 7(1)
13(2) | (1) | 13(1)
17(1) | 3 | 3
17(2) | 5 | 5
17(2) | 6 | 6
17(2) | 8 | 8
17(2) | 11 | 11
17(3) | 9 | 9
17(3) | 10 | 10"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
14(2) | 230 | 230"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

def counts : Counts := ⟨101, 25, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCriminalProcedureCode.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCriminalProcedureCode_checked

end Law.OfficialSecretsAct
