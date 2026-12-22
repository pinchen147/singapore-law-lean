import Law
import Tables.BettingAct
import Tables.CriminalProcedureCode
/-! Betting Act 1960. 2020 Revised Edition. 18 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.BettingAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1) | 22 | 22
3(2) | (1)(e) | 3(1)(e)
5(1) | 22 | 22
5(5) | (3) | 5(3)
5(6) | (3) | 5(3)
7(1) | 5(3) | 5(3)
9(2)(c) | (a) | 9(2)(a)
10 | 9 | 9
13 | 12 | 12
14 | 11 | 11
14 | 12 | 12
14(b) | 22 | 22
14(c) | 11 | 11
14(d) | 11(1) | 11(1)
22(2) | (1) | 22(1)
22(3) | (1) | 22(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
5(6) | 93 | 93
19(2) | 44 | 44"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

def counts : Counts := ⟨84, 18, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCriminalProcedureCode.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCriminalProcedureCode_checked

end Law.BettingAct
