import Law
import Tables.MentalHealthCareAndTreatmentAct
import Tables.PoliceForceAct
import Tables.CriminalProcedureCode
import Tables.PrisonsAct
/-! Mental Health (Care and Treatment) Act 2008. 2020 Revised Edition. 76 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MentalHealthCareAndTreatmentAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 10(1) | 10(1)
Sch | 31 | 31
Sch | 10(1) | 10(1)
Sch | 10(2) | 10(2)
Sch | 31 | 31
Sch | 10(2) | 10(2)
Sch | 10(4) | 10(4)
Sch | 31 | 31
Sch:2 | 13(1) | 13(1)
Sch:2 | (6) | 13(6)
Sch:2 | 31 | 31
Sch:2 | 10(3) | 10(3)
Sch:2 | 13(2) | 13(2)
Sch:2 | 31 | 31
Sch:2 | 10(3) | 10(3)
Sch:2 | 16(1) | 16(1)
Sch:2 | 31 | 31
2(1) | 3 | 3
2(1) | (b) | 2(1)(b)
2(1) | (i) | 2(1)(i)
2(2) | 20 | 20
2(2) | 28 | 28
2(2) | 29 | 29
7(1)(a) | 9 | 9
7(1)(b) | 10 | 10
7(2) | (1) | 7(1)
8(1)(b) | 10 | 10
8(2) | (1) | 8(1)
8(4) | (3) | 8(3)
9 | 10 | 10
10(1) | the Schedule | Sch
10(2) | (1) | 10(1)
10(2)(b) | (a) | 10(2)(a)
10(2)(b) | the Schedule | Sch
10(3) | (2) | 10(2)
10(4) | (3) | 10(3)
10(4) | the Schedule | Sch
10(5) | (4) | 10(4)
13(1) | 10(3) | 10(3)
13(1) | the Schedule | Sch
13(2) | (1) | 13(1)
13(2) | the Schedule | Sch
13(3) | (2) | 13(2)
13(4) | 10(4) | 10(4)
13(5) | (4) | 13(4)
13(6) | the Schedule | Sch
13(7) | (2) | 13(2)
13(7) | (3) | 13(3)
13(7) | (6) | 13(6)
15(3) | (2) | 15(2)
15(5) | (4) | 15(4)
16(1) | the Schedule | Sch
16(2) | (1) | 16(1)
18 | 17 | 17
19 | 17 | 17
20(3) | (2) | 20(2)
22(1) | 15(5) | 15(5)
22(2) | (1) | 22(1)
22(3) | (2)(c) | 22(2)(c)
22(4) | (1) | 22(1)
22(6) | (5) | 22(5)
22(7)(a) | (1) | 22(1)
22(7)(b) | (5) | 22(5)
25(2) | (1) | 25(1)
25(3) | (2) | 25(2)
26(1) | 25 | 25
28(3) | (1) | 28(1)
30(2) | (1) | 30(1)
31 | the Schedule | Sch
32(2) | (1) | 32(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Police Force Act 2004. -/
noncomputable def toPoliceForceAct : Tree Ref := refs% "
7(2)(b) | 2 | 2"

theorem toPoliceForceAct_checked : Checked provisions PoliceForceAct.provisions toPoliceForceAct .nil :=
  checked PoliceForceAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
28(1) | 249 | 249
28(1) | 252 | 252"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Prisons Act 1933. -/
noncomputable def toPrisonsAct : Tree Ref := refs% "
28(1) | 43 | 43"

theorem toPrisonsAct_checked : Checked provisions PrisonsAct.provisions toPrisonsAct .nil :=
  checked PrisonsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
33 | II | notHeld
33 | III | notHeld"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨162, 74, 0, 2, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPoliceForceAct.size + toCriminalProcedureCode.size + toPrisonsAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPoliceForceAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toPrisonsAct_checked

end Law.MentalHealthCareAndTreatmentAct
