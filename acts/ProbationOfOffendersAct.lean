import Law
import Tables.ProbationOfOffendersAct
import Tables.CriminalProcedureCode
import Tables.ChildrenAndYoungPersonsAct
/-! Probation of Offenders Act 1951. 2020 Revised Edition. 31 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ProbationOfOffendersAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 12 | 12
2 | 3 | 3
2 | 4 | 4
2 | 3 | 3
2 | 5 | 5
2 | 3(2) | 3(2)
5(1)(b) | 11(1) | 11(1)
5(2) | 10(2) | 10(2)
5(3) | (2) | 5(2)
5(4) | (3)(a) | 5(3)(a)
5(5) | (3)(b) | 5(3)(b)
5(6) | (3)(b) | 5(3)(b)
5(9) | (2) | 5(2)
5(9) | (3) | 5(3)
6(1) | 5 | 5
6(2) | 5 | 5
6(5) | (1) | 6(1)
6(5) | (2) | 6(2)
6(6) | 5 | 5
7(3) | (2)(b) | 7(2)(b)
8(1)(b) | 11(1) | 11(1)
9(2) | (1) | 9(1)
11(2) | (1) | 11(1)
11(3) | (1) | 11(1)
11(3) | (2) | 11(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
2 | 346(9)(a) | 346(9)(a)
5(5)(a) | Fifth | Sch5
5(7) | 346 | 346
5(8) | 347 | 347
5(8) | 346 | 346"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Children and Young Persons Act 1993. -/
noncomputable def toChildrenAndYoungPersonsAct : Tree Ref := refs% "
10(1) | 49(1)(d) | 49(1)(d)"

theorem toChildrenAndYoungPersonsAct_checked : Checked provisions ChildrenAndYoungPersonsAct.provisions toChildrenAndYoungPersonsAct .nil :=
  checked ChildrenAndYoungPersonsAct.sorted (by decide +kernel)

def counts : Counts := ⟨94, 31, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCriminalProcedureCode.size + toChildrenAndYoungPersonsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toChildrenAndYoungPersonsAct_checked

end Law.ProbationOfOffendersAct
