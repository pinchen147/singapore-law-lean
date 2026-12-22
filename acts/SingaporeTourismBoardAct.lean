import Law
import Tables.SingaporeTourismBoardAct
import Tables.InterpretationAct
import Tables.PublicSectorGovernanceAct
import Tables.FinancialProcedureAct
import Tables.RoadTrafficAct
import Tables.EmploymentOfForeignManpowerAct
import Tables.CriminalProcedureCode
/-! Singapore Tourism Board Act 1963. 2020 Revised Edition. 123 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SingaporeTourismBoardAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
Sch | 39 | 39
Sch | 40 | 40
2 | 6 | 6
2 | 3 | 3
2 | 13(1) | 13(1)
2 | 17 | 17
2 | 11(2) | 11(2)
2 | 5 | 5
2(b) | the Schedule | Sch
5(2) | (1)(c) | 5(1)(c)
5(2) | (7) | 5(7)
6(4) | (2)(a) | 6(2)(a)
6(6) | (4) | 6(4)
6(6) | (5) | 6(5)
7(2) | (1) | 7(1)
12(2) | (1) | 12(1)
13(2) | (1) | 13(1)
17(2) | 41(3) | 41(3)
17(2) | 42(4) | 42(4)
19 | 8(l) | 8(l)
20(1)(c) | 23(4)(a) | 23(4)(a)
20(1)(c) | 23(4)(a) | 23(4)(a)
20(1)(e) | 25(1) | 25(1)
20(1)(e) | 21(1) | 21(1)
20(1)(e) | 21(2) | 21(2)
20(1)(e) | 43 | 43
20(3) | 21(1) | 21(1)
21(1) | (2) | 21(2)
21(2) | (1) | 21(1)
21(3) | (1) | 21(1)
21(5) | (3) | 21(3)
21(5) | (4) | 21(4)
23(2) | (1) | 23(1)
23(3) | (2) | 23(2)
23(4) | (1) | 23(1)
24(1) | 23(4)(a) | 23(4)(a)
24(5) | (4) | 24(4)
25(1) | 23(4)(a) | 23(4)(a)
25(4) | (3) | 25(3)
25(7) | (5) | 25(5)
26(2) | (1) | 26(1)
26(3) | (1) | 26(1)
26(3) | (2)(a) | 26(2)(a)
26(3) | (b) | 26(2)(b)
26(5) | (6) | 26(6)
27(2) | (1)(b) | 27(1)(b)
28(1)(b) | 27(1) | 27(1)
28(2) | (3) | 28(3)
28(2)(a) | 27(1) | 27(1)
28(2)(c) | (1)(b) | 28(1)(b)
28(2)(c) | (c) | 28(1)(c)
28(3) | (2) | 28(2)
28(4) | (1) | 28(1)
28(4) | (2) | 28(2)
28(5)(a) | 29 | 29
28(5)(b) | 29 | 29
29(2)(a) | 23(4)(b) | 23(4)(b)
29(2)(b) | 24 | 24
29(2)(c) | 28(1) | 28(1)
29(2)(d) | 28(2) | 28(2)
29(3) | (2) | 29(2)
29(4) | (2) | 29(2)
29(5) | (2) | 29(2)
29(6) | (4) | 29(4)
29(6) | (5) | 29(5)
29(7) | (2) | 29(2)
29(8) | (1) | 29(1)
30(1)(e) | (a) | 30(1)(a)
30(1)(e) | (d) | 30(1)(d)
30(1)(e) | 20 | 20
30(1)(e) | 45 | 45
30(2)(a) | 3A | Part3A
30(2)(b) | 3A | Part3A
31(1)(b) | 21(3) | 21(3)
31(1)(c) | (3) | 31(3)
31(1)(c) | (4) | 31(4)
31(1)(c) | (b) | 31(1)(b)
31(1)(c) | 3A | Part3A
31(1)(d) | (a) | 31(1)(a)
31(1)(d) | 3A | Part3A
31(2) | (1)(a) | 31(1)(a)
31(2) | (b) | 31(1)(b)
31(2) | (1)(a) | 31(1)(a)
31(2) | (b) | 31(1)(b)
31(3) | (1)(c) | 31(1)(c)
31(4) | (1)(c) | 31(1)(c)
31(5) | (1)(b) | 31(1)(b)
31(5) | (c) | 31(1)(c)
31(5) | 33(6) | 33(6)
31(6) | (1)(c) | 31(1)(c)
32(1) | 3A | Part3A
32(2) | (1) | 32(1)
32(4) | (2) | 32(2)
32(6) | (5) | 32(5)
33(4) | (1)(b) | 33(1)(b)
33(5) | (1)(c) | 33(1)(c)
33(6) | 31(5) | 31(5)
33(6) | (1)(c) | 33(1)(c)
34(5) | (1) | 34(1)
34(6) | (5) | 34(5)
34(7) | (1) | 34(1)
39 | 1 | Sch:Part1
39 | the Schedule | Sch
40(1) | 2 | Sch:Part2
40(1) | the Schedule | Sch
42(5) | 20(1) | 20(1)
44(1) | (3) | 44(3)
44(2)(a) | (1) | 44(1)
44(2)(b) | (1) | 44(1)
44(2)(c) | (1) | 44(1)
45(2) | (1) | 45(1)
45(4) | 20 | 20"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
8(n) | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
9(1) | 5 | 5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
14(b) | 20 | 20"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

/-- To Road Traffic Act 1961. -/
noncomputable def toRoadTrafficAct : Tree Ref := refs% "
20(1)(c) | 5 | Part5"

theorem toRoadTrafficAct_checked : Checked provisions RoadTrafficAct.provisions toRoadTrafficAct .nil :=
  checked RoadTrafficAct.sorted (by decide +kernel)

/-- To Employment of Foreign Manpower Act 1990. -/
noncomputable def toEmploymentOfForeignManpowerAct : Tree Ref := refs% "
20(1)(b) | 7 | 7"

theorem toEmploymentOfForeignManpowerAct_checked : Checked provisions EmploymentOfForeignManpowerAct.provisions toEmploymentOfForeignManpowerAct .nil :=
  checked EmploymentOfForeignManpowerAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
34(3) | 116 | 116
34(4) | 153 | 153
34(6)(a) | 153 | 153"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
20(1)(c) | regulation 11 | subsidiary
20(1)(d) | regulation 12 | subsidiary"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨369, 121, 0, 2, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toInterpretationAct.size + toPublicSectorGovernanceAct.size + toFinancialProcedureAct.size + toRoadTrafficAct.size + toEmploymentOfForeignManpowerAct.size + toCriminalProcedureCode.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toInterpretationAct_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toFinancialProcedureAct_checked
#print axioms toRoadTrafficAct_checked
#print axioms toEmploymentOfForeignManpowerAct_checked
#print axioms toCriminalProcedureCode_checked

end Law.SingaporeTourismBoardAct
