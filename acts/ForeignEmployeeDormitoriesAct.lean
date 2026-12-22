import Law
import Tables.ForeignEmployeeDormitoriesAct
import Tables.CriminalProcedureCode
import Tables.EmploymentOfForeignManpowerAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.LiquorControlSupplyAndConsumptionAct
/-! Foreign Employee Dormitories Act 2015. 2020 Revised Edition. 142 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ForeignEmployeeDormitoriesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1)(c) | 14(2)(b)(iii) | 14(2)(b)(iii)
2(1)(c) | 19 | 19
2(1)(c) | 6(1) | 6(1)
2(1)(c) | 6(5) | 6(5)
2(1)(c) | 13(1) | 13(1)
2(1)(c) | 6(3) | 6(3)
2(1)(c) | 6(5) | 6(5)
2(1)(b) | 3(1) | 3(1)
2(1)(b) | 9(1)(a) | 9(1)(a)
2(1)(b) | 9(1)(a) | 9(1)(a)
2(1)(b) | 21 | 21
2(2) | (1) | 2(1)
3(1) | (2) | 3(2)
3(4) | (3) | 3(3)
3(5) | (2)(j) | 3(2)(j)
3(5) | (3) | 3(3)
6(3)(c) | (a) | 6(3)(a)
6(3)(c) | (b) | 6(3)(b)
6(5) | (6) | 6(6)
6(6) | (5) | 6(5)
7(1) | 32 | 32
7(2) | 32 | 32
7(3) | (1) | 7(1)
7(3) | (2) | 7(2)
7(4) | (3) | 7(3)
7(4) | (2) | 7(2)
7(5) | (1) | 7(1)
7(5) | (2) | 7(2)
7(6) | (2) | 7(2)
8(4)(c) | (5) | 8(5)
8(5) | (4) | 8(4)
8(6) | (5)(a) | 8(5)(a)
8(6) | (b) | 8(5)(b)
8(6) | (c) | 8(5)(c)
8(6) | (d) | 8(5)(d)
8(7) | (5) | 8(5)
8(7)(b) | (5)(a) | 8(5)(a)
9(1) | 8(3) | 8(3)
9(2) | (1) | 9(1)
9(2)(d)(i) | 16 | 16
9(2)(d)(i) | 34 | 34
9(3) | (2) | 9(2)
9(4) | (2)(d) | 9(2)(d)
10(2) | 14 | 14
10(2) | 20 | 20
10(5) | 8 | 8
10(5) | 9 | 9
10(6)(b) | 12 | 12
11(2) | (1) | 11(1)
12(2) | (5) | 12(5)
12(3) | (2)(b) | 12(2)(b)
12(4)(a) | (3)(a) | 12(3)(a)
12(4)(b) | (3)(b) | 12(3)(b)
12(4)(c) | (2)(b) | 12(2)(b)
12(4)(c) | (2) | 12(2)
12(4)(c) | (3) | 12(3)
12(5) | (2) | 12(2)
12(6) | (5) | 12(5)
12(7) | (6) | 12(6)
12(8) | (5) | 12(5)
13(2)(b) | (7) | 13(7)
13(4) | (3)(a) | 13(3)(a)
13(4)(d) | (1)(c) | 13(1)(c)
13(6) | (8) | 13(8)
14(1) | (3) | 14(3)
14(1)(c) | 13(6) | 13(6)
14(1)(c) | 15(3) | 15(3)
14(1)(f) | (2) | 14(2)
14(2)(a) | (b)(iv) | 14(2)(b)(iv)
14(2)(a) | 11(2)(e) | 11(2)(e)
14(2)(b)(v) | (iv) | 14(2)(b)(iv)
14(2)(b)(v) | 11(2)(e) | 11(2)(e)
14(4)(a) | (3) | 14(3)
14(4)(b) | (3)(c) | 14(3)(c)
14(4)(b) | (2) | 14(2)
14(5) | (4) | 14(4)
14(6) | 22(7) | 22(7)
14(6) | (2)(b) | 14(2)(b)
14(6) | (5) | 14(5)
15(1)(c) | (a) | 15(1)(a)
15(1)(c) | (b) | 15(1)(b)
15(1)(f) | (a) | 15(1)(a)
15(1)(f) | (b) | 15(1)(b)
15(1)(f) | (c) | 15(1)(c)
15(1)(f) | (d) | 15(1)(d)
16(1) | 14 | 14
17(3) | (1) | 17(1)
17(3) | 12 | 12
18(1) | 8(2) | 8(2)
18(2) | (1) | 18(1)
18(3) | (1) | 18(1)
18(4) | (1) | 18(1)
19(1)(c) | (a) | 19(1)(a)
19(1)(c) | (b) | 19(1)(b)
19(4) | (1) | 19(1)
19(4)(b) | (a) | 19(4)(a)
19(5) | (4) | 19(4)
19(7) | (8) | 19(8)
20(2) | (1) | 20(1)
20(4) | (3) | 20(3)
20(5) | (1) | 20(1)
20(6) | (3) | 20(3)
22(1) | 14 | 14
22(3) | (2) | 22(2)
22(6) | (5) | 22(5)
23(1) | 22 | 22
23(2) | 22 | 22
23(2) | (1) | 23(1)
24(2) | (1)(g) | 24(1)(g)
24(2) | (h) | 24(1)(h)
24(3) | (1)(h) | 24(1)(h)
24(4) | (1) | 24(1)
24(5) | (1) | 24(1)
24(5)(b) | (1)(a) | 24(1)(a)
24(5)(b) | (c) | 24(1)(c)
24(6) | (1)(g) | 24(1)(g)
24(6) | (h) | 24(1)(h)
24(8)(a) | 34 | 34
25(1) | 7 | 7
25(2) | 7 | 7
25(2) | 27 | 27
25(3) | (4) | 25(4)
25(8) | 7 | 7
26(1)(c) | (b) | 26(1)(b)
26(1)(d)(ii) | 13 | 13
26(1)(d)(ii) | 14 | 14
26(1)(d)(iii) | 24(1) | 24(1)
26(1)(d)(iii) | (2) | 24(2)
26(2) | (1) | 26(1)
26(4) | (3) | 26(3)
27(2) | (1) | 27(1)
30(5) | (1) | 30(1)
34(3) | 2(1) | 2(1)
34(3)(a) | 2(2) | 2(2)
34(3)(b) | 2(2) | 2(2)
34(4) | 2(1) | 2(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
25(6) | 5 | Part6Div5
25(6) | 6 | Part6"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Employment of Foreign Manpower Act 1990. -/
noncomputable def toEmploymentOfForeignManpowerAct : Tree Ref := refs% "
25(7) | 21A | 21A
25(7) | 21G | 21G"

theorem toEmploymentOfForeignManpowerAct_checked : Checked provisions EmploymentOfForeignManpowerAct.provisions toEmploymentOfForeignManpowerAct .nil :=
  checked EmploymentOfForeignManpowerAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
27(5) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Liquor Control (Supply and Consumption) Act 2015. -/
noncomputable def toLiquorControlSupplyAndConsumptionAct : Tree Ref := refs% "
29 | 14(1) | 14(1)"

theorem toLiquorControlSupplyAndConsumptionAct_checked : Checked provisions LiquorControlSupplyAndConsumptionAct.provisions toLiquorControlSupplyAndConsumptionAct .nil :=
  checked LiquorControlSupplyAndConsumptionAct.sorted (by decide +kernel)

def counts : Counts := ⟨423, 142, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCriminalProcedureCode.size + toEmploymentOfForeignManpowerAct.size + toLimitedLiabilityPartnershipsAct.size + toLiquorControlSupplyAndConsumptionAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toEmploymentOfForeignManpowerAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toLiquorControlSupplyAndConsumptionAct_checked

end Law.ForeignEmployeeDormitoriesAct
