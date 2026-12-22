import Law
import Tables.EmploymentAgenciesAct
import Tables.EmploymentOfForeignManpowerAct
import Tables.CriminalProcedureCode
import Tables.LiquorControlSupplyAndConsumptionAct
/-! Employment Agencies Act 1958. 2020 Revised Edition. 102 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.EmploymentAgenciesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 3(1) | 3(1)
2(e) | (a) | 2(a)
2(e) | (d) | 2(d)
4(3) | (2) | 4(2)
4(4) | (2) | 4(2)
6(2) | (3) | 6(3)
6(3) | (2) | 6(2)
6(3)(a) | (1) | 6(1)
6(3)(b) | (2) | 6(2)
6(3)(b) | 12 | 12
6(3)(c) | (2) | 6(2)
6(4) | (1) | 6(1)
6(4) | (2) | 6(2)
7(2) | (1) | 7(1)
7(3) | (2) | 7(2)
8(2) | 10 | 10
8(2) | (1) | 8(1)
9(2) | 6(2) | 6(2)
9(3) | (2) | 9(2)
9(4) | (3) | 9(3)
10(1)(c) | 6(2) | 6(2)
10(1)(d) | 6(2) | 6(2)
10(1)(e) | 6(2) | 6(2)
10(3) | (1) | 10(1)
10(5) | (4) | 10(4)
11(1) | 10 | 10
11(1) | 6(2) | 6(2)
11(2) | 10 | 10
11(2) | 6(2) | 6(2)
11(3) | (4) | 11(4)
11(3) | (1) | 11(1)
11(3) | (2) | 11(2)
11(4) | 10 | 10
11(4)(b) | (a) | 11(4)(a)
11(4)(c) | (a) | 11(4)(a)
11(4)(d) | (a) | 11(4)(a)
11(5) | (1) | 11(1)
11(5) | (2) | 11(2)
11(5) | (4) | 11(4)
12(2) | (1) | 12(1)
12(3) | (1) | 12(1)
12(5) | (4) | 12(4)
12(6) | (1) | 12(1)
12(7) | (1) | 12(1)
12(9) | (8) | 12(8)
12(11) | (8) | 12(8)
12(12)(b) | (8) | 12(8)
13(1) | 12 | 12
13(3) | (1) | 13(1)
14(1)(a) | 7(2) | 7(2)
14(1)(b) | 7(5) | 7(5)
14(1)(c) | 10(1) | 10(1)
14(1)(d) | 12(3) | 12(3)
14(1)(e) | 12(10) | 12(10)
14(3) | (2) | 14(2)
16(2) | (1) | 16(1)
17(3)(d) | 33(4) | 33(4)
18(1) | 6(2) | 6(2)
18(2) | (3) | 18(3)
25(1) | 17(1)(b) | 17(1)(b)
25(1) | (c) | 17(1)(c)
25(1) | (g) | 17(1)(g)
25(1) | 21 | 21
25(1) | 23 | 23
25(2) | 17(1)(b) | 17(1)(b)
25(2) | (c) | 17(1)(c)
25(2) | (g) | 17(1)(g)
25(2) | 21 | 21
25(2) | 23 | 23
25(2) | (1)(b)(ii) | 25(1)(b)(ii)
30(1) | 6 | 6
30(2) | (1) | 30(1)
30(2) | 6 | 6
30(3) | (2) | 30(2)
30(3) | 6 | 6
31(1)(a) | 6 | 6
31(1)(b) | 11(4) | 11(4)
31(2) | (1) | 31(1)
31(3) | (1) | 31(1)
31(3) | 6 | 6
31(4) | (3) | 31(3)
31(4) | 6 | 6
32(3) | (1) | 32(1)
32(3) | (2) | 32(2)
34 | 6(4) | 6(4)
39(2) | (1) | 39(1)
44(1)(a) | 4(2) | 4(2)
44(1)(b) | 6 | 6
44(1)(c) | 12(3) | 12(3)
44(2) | 45 | 45
44(2) | (1) | 44(1)
44(3) | (1) | 44(1)
44(4) | (3) | 44(3)
45(1)(b) | 6(2) | 6(2)
45(1)(l) | 6(2) | 6(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Employment of Foreign Manpower Act 1990. -/
noncomputable def toEmploymentOfForeignManpowerAct : Tree Ref := refs% "
2(c) | 3 | 3
11(4)(e) | 3 | 3
31(1) | 3 | 3"

theorem toEmploymentOfForeignManpowerAct_checked : Checked provisions EmploymentOfForeignManpowerAct.provisions toEmploymentOfForeignManpowerAct .nil :=
  checked EmploymentOfForeignManpowerAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
25(1)(a) | 364 | 364
26 | 151 | 151
26 | 153 | 153"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Liquor Control (Supply and Consumption) Act 2015. -/
noncomputable def toLiquorControlSupplyAndConsumptionAct : Tree Ref := refs% "
36 | 14(1) | 14(1)"

theorem toLiquorControlSupplyAndConsumptionAct_checked : Checked provisions LiquorControlSupplyAndConsumptionAct.provisions toLiquorControlSupplyAndConsumptionAct .nil :=
  checked LiquorControlSupplyAndConsumptionAct.sorted (by decide +kernel)

def counts : Counts := ⟨261, 102, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toEmploymentOfForeignManpowerAct.size + toCriminalProcedureCode.size + toLiquorControlSupplyAndConsumptionAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toEmploymentOfForeignManpowerAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toLiquorControlSupplyAndConsumptionAct_checked

end Law.EmploymentAgenciesAct
