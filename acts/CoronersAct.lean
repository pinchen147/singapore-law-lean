import Law
import Tables.CoronersAct
import Tables.HealthSciencesAuthorityAct
import Tables.NationalRegistryOfDiseasesAct
import Tables.CriminalProcedureCode
import Tables.PenalCode
import Tables.RoadTrafficAct
import Tables.WorkplaceSafetyAndHealthAct
/-! Coroners Act 2010. 2020 Revised Edition. 85 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CoronersAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2(1) | 2(1)
Sch1 | 47(1) | 47(1)
Sch2 | 2(1) | 2(1)
Sch2 | 47(1) | 47(1)
Sch3 | 25(1) | 25(1)
Sch3 | 47(1) | 47(1)
2(1)(b) | 3(1) | 3(1)
2(1)(b) | 4(1) | 4(1)
2(1)(b) | First | Sch1
2(1)(b) | 6 | Part6
2(1)(c) | Second | Sch2
2(1)(c) | 3(1) | 3(1)
3(6) | (1) | 3(1)
4(2) | (1) | 4(1)
5(2) | (1) | 5(1)
5(3) | 6 | 6
6(2) | (1) | 6(1)
6(3) | (1) | 6(1)
8(2) | (1) | 8(1)
9(2) | (1) | 9(1)
10(2) | (1) | 10(1)
12(2) | 22 | 22
13 | 10 | 10
16(1)(b) | 8 | 8
17(1) | 16 | 16
17(2) | (1)(b) | 17(1)(b)
17(3)(a) | (1)(ba) | 17(1)(ba)
18(1) | 11 | 11
18(2) | (1) | 18(1)
20(2) | 19(2)(b) | 19(2)(b)
20(3) | (1) | 20(1)
20(3) | (2) | 20(2)
20(4) | 19(2)(b) | 19(2)(b)
21 | 26(2) | 26(2)
22(1) | (3) | 22(3)
22(2) | (3) | 22(3)
22(4)(b) | (3) | 22(3)
23 | 22 | 22
24(2) | (1)(b) | 24(1)(b)
24(2) | (c) | 24(1)(c)
25(1)(c) | 26 | 26
25(1)(d) | Third | Sch3
25(4) | (2) | 25(2)
27(3) | (a) | 27(1)(a)
27(3) | (b) | 27(1)(b)
27(3) | (1) | 27(1)
28(2)(a) | 20 | 20
30(4) | 38 | 38
30(4) | 6 | Part6
32(2) | (1) | 32(1)
35(2) | 19(2)(b) | 19(2)(b)
35(2) | (1) | 35(1)
39(2) | (1) | 39(1)
39(3) | (1) | 39(1)
39(3)(a) | 42 | 42
39(3)(b) | 42 | 42
39(4) | (1) | 39(1)
39(4)(a) | (1) | 39(1)
39(5)(c) | (b) | 39(5)(b)
40(2) | (1) | 40(1)
40(3) | (1) | 40(1)
40(3)(a) | 42 | 42
40(3)(b) | 42 | 42
41(c) | 26(3) | 26(3)
42(2) | 25(2) | 25(2)
42(2)(b) | (1) | 42(1)
44(2) | 3(4) | 3(4)
45 | 33 | 33
47(1) | First | Sch1
47(1) | Second | Sch2
47(1) | Third | Sch3
47(2) | (1) | 47(1)
47(3) | (1) | 47(1)
49(2) | (1) | 49(1)
50(1) | 3(1) | 3(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Health Sciences Authority Act 2001. -/
noncomputable def toHealthSciencesAuthorityAct : Tree Ref := refs% "
2(1)(b) | 3 | 3"

theorem toHealthSciencesAuthorityAct_checked : Checked provisions HealthSciencesAuthorityAct.provisions toHealthSciencesAuthorityAct .nil :=
  checked HealthSciencesAuthorityAct.sorted (by decide +kernel)

/-- To National Registry of Diseases Act 2007. -/
noncomputable def toNationalRegistryOfDiseasesAct : Tree Ref := refs% "
17(3)(a) | 8 | 8"

theorem toNationalRegistryOfDiseasesAct_checked : Checked provisions NationalRegistryOfDiseasesAct.provisions toNationalRegistryOfDiseasesAct .nil :=
  checked NationalRegistryOfDiseasesAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
25(1)(b) | 313(m) | 313(m)
30(4) | 235 | 235"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
39(1)(a) | 16 | Chap16"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Road Traffic Act 1961. -/
noncomputable def toRoadTrafficAct : Tree Ref := refs% "
39(1)(b) | 64 | 64
39(1)(b) | 65 | 65
39(1)(b) | 66 | 66"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toRoadTrafficActMissing : Tree Ref := refs% "
39(1)(b) | 66 | 66 | fault"

theorem toRoadTrafficAct_checked : Checked provisions RoadTrafficAct.provisions toRoadTrafficAct toRoadTrafficActMissing :=
  checked RoadTrafficAct.sorted (by decide +kernel)

/-- To Workplace Safety and Health Act 2006. -/
noncomputable def toWorkplaceSafetyAndHealthAct : Tree Ref := refs% "
39(1)(c) | 4 | Part4"

theorem toWorkplaceSafetyAndHealthAct_checked : Checked provisions WorkplaceSafetyAndHealthAct.provisions toWorkplaceSafetyAndHealthAct .nil :=
  checked WorkplaceSafetyAndHealthAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
50(1) | 10 | notHeld"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨302, 84, 1, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toHealthSciencesAuthorityAct.size + toNationalRegistryOfDiseasesAct.size + toCriminalProcedureCode.size + toPenalCode.size + toRoadTrafficAct.size + toWorkplaceSafetyAndHealthAct.size, toRoadTrafficActMissing.size, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toHealthSciencesAuthorityAct_checked
#print axioms toNationalRegistryOfDiseasesAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toPenalCode_checked
#print axioms toRoadTrafficAct_checked
#print axioms toWorkplaceSafetyAndHealthAct_checked

end Law.CoronersAct
