import Law
import Tables.MiscellaneousOffencesPublicOrderAndNuisanceAct
import Tables.PenalCode
import Tables.CriminalProcedureCode
/-! Miscellaneous Offences (Public Order and Nuisance) Act 1906. 2020 Revised Edition. 41 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MiscellaneousOffencesPublicOrderAndNuisanceAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
6(2) | (1) | 6(1)
10(2) | (1) | 10(1)
10(4) | (1) | 10(1)
10(5) | (1) | 10(1)
11(2) | (1)(f) | 11(1)(f)
12(2) | (1)(a) | 12(1)(a)
13(2) | (1)(c) | 13(1)(c)
14A(1) | (3) | 14A(3)
14A(2) | (3) | 14A(3)
14A(3)(a) | (1) | 14A(1)
14A(3)(b) | (2) | 14A(2)
14A(5) | 14B | 14B
14B(1) | 14A | 14A
14B(2) | (1) | 14B(1)
14C(1) | 14A | 14A
14C(1) | 14B | 14B
14C(2) | (1) | 14C(1)
14C(3) | (1) | 14C(1)
14D(2) | (1) | 14D(1)
15(4) | (2) | 15(2)
22A(2) | (1) | 22A(1)
22A(6)(a) | (5) | 22A(5)
22A(6)(b) | (5) | 22A(5)
22A(7) | (1) | 22A(1)
27(1)(a) | 26 | 26
27(3) | (2) | 27(2)
27A(4) | (3) | 27A(3)
33(2) | (1) | 33(1)
35(7) | (6) | 35(6)
35(10) | (6) | 35(6)
35(10) | (7) | 35(7)
35(10) | (8) | 35(8)
35(10) | (9) | 35(9)
39 | 37 | 37
39 | 38 | 38
39 | 38 | 38"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
35(5)(a) | 12 | Chap12
35(5)(a) | 17 | Chap17"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
35(10) | 31 | 31
35(10) | 37 | 37
41 | 241 | 241"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

def counts : Counts := ⟨187, 41, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPenalCode.size + toCriminalProcedureCode.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPenalCode_checked
#print axioms toCriminalProcedureCode_checked

end Law.MiscellaneousOffencesPublicOrderAndNuisanceAct
