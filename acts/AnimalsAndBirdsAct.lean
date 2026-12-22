import Law
import Tables.AnimalsAndBirdsAct
import Tables.NationalParksBoardAct
import Tables.SaleOfFoodAct
import Tables.CriminalProcedureCode
/-! Animals and Birds Act 1965. 2020 Revised Edition. 179 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.AnimalsAndBirdsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1) | 57 | 57
2(1) | 4 | 4
2(1) | 3(2) | 3(2)
2(1) | 3(1) | 3(1)
3(4) | (3) | 3(3)
3(6) | (2)(d) | 3(2)(d)
7(2) | (1) | 7(1)
8(1) | 7(1) | 7(1)
8(2B) | (2A) | 8(2A)
8(3) | (1) | 8(1)
9(2) | (1) | 9(1)
10(2) | (1) | 10(1)
10(3) | (1) | 10(1)
10(4) | (1) | 10(1)
10(4) | (3) | 10(3)
11(3)(a) | 8 | 8
11(3)(b) | 7(1)(a) | 7(1)(a)
11(4)(a) | (1) | 11(1)
11(4)(b) | (2) | 11(2)
11(4)(c) | (3) | 11(3)
12(2) | (1)(c)(i) | 12(1)(c)(i)
12(3) | (1) | 12(1)
13(3)(a) | (1) | 13(1)
14(2)(a) | (1) | 14(1)
14(2)(b) | (1) | 14(1)
15(2) | (1) | 15(1)
16(3) | (1) | 16(1)
17(2) | (1) | 17(1)
17(3) | (1) | 17(1)
17(4) | (1) | 17(1)
17(4) | (3)(a) | 17(3)(a)
17(4) | (3)(b) | 17(3)(b)
18(2) | (1) | 18(1)
19(3) | (2)(b) | 19(2)(b)
19(4)(a) | (2)(a)(ii) | 19(2)(a)(ii)
19(4)(b) | (2)(a)(ii) | 19(2)(a)(ii)
20(1)(a) | 19 | 19
20(2) | (1) | 20(1)
21(1) | 20 | 20
21(2) | (1) | 21(1)
22(2) | (1) | 22(1)
22(3)(a) | (2) | 22(2)
22(3)(b) | (2)(b) | 22(2)(b)
23(2) | (1) | 23(1)
24(1)(b) | (a) | 24(1)(a)
24(2) | (1) | 24(1)
25(2) | (1) | 25(1)
25(3) | (1) | 25(1)
25(3) | (2) | 25(2)
25(4) | (3) | 25(3)
25(4) | (3) | 25(3)
25(5) | (1) | 25(1)
26(2) | (1) | 26(1)
26(3) | (1) | 26(1)
27(2) | (1) | 27(1)
28(1)(a) | 35 | 35
28(2) | (1) | 28(1)
29(2) | (1) | 29(1)
30(3) | (2) | 30(2)
30(5) | (1) | 30(1)
30(5) | (2) | 30(2)
30(6)(a) | (1) | 30(1)
30(6)(b) | (2) | 30(2)
31 | 32 | 32
31 | 36 | 36
32(2) | (1) | 32(1)
33(2) | (1) | 33(1)
34(2) | (1) | 34(1)
35(2) | (1) | 35(1)
35(3) | (2) | 35(2)
35(4) | (2) | 35(2)
35(5) | (4) | 35(4)
35(6) | (1) | 35(1)
35(6) | (2) | 35(2)
37(4) | (3) | 37(3)
37(5) | (3) | 37(3)
37(6) | (5) | 37(5)
37(7) | (2) | 37(2)
37(8) | (3) | 37(3)
38(2) | (1) | 38(1)
38(5) | (1) | 38(1)
38(5) | (2) | 38(2)
38(5) | (3) | 38(3)
38(6) | (1) | 38(1)
39(2) | (1) | 39(1)
39(3) | (1) | 39(1)
40(2) | (1) | 40(1)
40(5) | (4) | 40(4)
40(6) | (5) | 40(5)
40(7) | (6) | 40(6)
40(9) | (1) | 40(1)
40(9) | (4) | 40(4)
40(10) | (1) | 40(1)
40(11) | (4) | 40(4)
41(c) | 41A | 41A
41A(2) | (1) | 41A(1)
41A(3) | (1) | 41A(1)
41A(3) | (2)(a) | 41A(2)(a)
41A(3) | (b) | 41A(2)(b)
41C(2) | (1)(a) | 41C(1)(a)
41C(2) | (b) | 41C(1)(b)
41C(2) | (c) | 41C(1)(c)
41C(3) | (2) | 41C(2)
41C(4) | (3) | 41C(3)
41C(4) | (2) | 41C(2)
42(2) | (1) | 42(1)
42(4) | (1) | 42(1)
43(2) | (1) | 43(1)
43(3) | (1) | 43(1)
43A(2) | (1) | 43A(1)
43B(1) | 41C(2) | 41C(2)
43B(1) | 42(1) | 42(1)
43B(1) | 43(3) | 43(3)
43B(2) | (1) | 43B(1)
43B(3) | (1) | 43B(1)
43B(4) | (1)(a)(ii) | 43B(1)(a)(ii)
44(1)(b) | 53 | 53
44(2) | (1)(a) | 44(1)(a)
44(3) | (1) | 44(1)
44(4) | (3) | 44(3)
44(5) | (1) | 44(1)
45(3) | (1) | 45(1)
46(a) | 44(1)(c) | 44(1)(c)
46(b) | 45(1) | 45(1)
46(c) | 44(1) | 44(1)
48(2) | (1) | 48(1)
49(2) | (1) | 49(1)
50(2) | (1) | 50(1)
50(2A) | (1) | 50(1)
50(3) | (2) | 50(2)
50(4) | (1)(b) | 50(1)(b)
51(2) | (1) | 51(1)
52(2) | (3) | 52(3)
52A(4) | (1)(b) | 52A(1)(b)
52A(5) | (6) | 52A(6)
52A(5) | (1)(c) | 52A(1)(c)
52A(6) | (5) | 52A(5)
52A(7) | (1)(b) | 52A(1)(b)
52A(7) | (1)(c) | 52A(1)(c)
53(2) | (1) | 53(1)
54(2) | (1) | 54(1)
55(2) | (1) | 55(1)
56(2) | (1) | 56(1)
56(2) | (3) | 56(3)
56(4)(a) | (1) | 56(1)
57(2) | (1) | 57(1)
57(2) | (1) | 57(1)
58(1) | 57 | 57
58(2) | (1) | 58(1)
59(2) | (1) | 59(1)
59(3) | (2)(c) | 59(2)(c)
59(4) | 80(3) | 80(3)
60A(a) | 52A | 52A
60A(b) | 52A | 52A
62(2) | (1) | 62(1)
62(5) | (4) | 62(4)
62(5) | (3) | 62(3)
64(2) | (1) | 64(1)
64(3) | (1) | 64(1)
64(5) | (6) | 64(6)
64(7) | (6) | 64(6)
64(8) | (5) | 64(5)
68(1) | (3) | 68(3)
68(2) | (1) | 68(1)
68(3) | (1) | 68(1)
68(4) | (1) | 68(1)
73(2) | (1) | 73(1)
74(2) | (1)(b) | 74(1)(b)
74(3) | (1)(a) | 74(1)(a)
74(3) | (b) | 74(1)(b)
77(2) | (1) | 77(1)
80(2) | (1) | 80(1)
80(2)(ha) | 41 | 41
80(2)(p) | 69 | 69"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To National Parks Board Act 1996. -/
noncomputable def toNationalParksBoardAct : Tree Ref := refs% "
2(1) | 3 | 3"

theorem toNationalParksBoardAct_checked : Checked provisions NationalParksBoardAct.provisions toNationalParksBoardAct .nil :=
  checked NationalParksBoardAct.sorted (by decide +kernel)

/-- To Sale of Food Act 1973. -/
noncomputable def toSaleOfFoodAct : Tree Ref := refs% "
62(1)(b)(iii) | 2A | Part2A"

theorem toSaleOfFoodAct_checked : Checked provisions SaleOfFoodAct.provisions toSaleOfFoodAct .nil :=
  checked SaleOfFoodAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
67(2) | 151 | 151
67(2) | 153 | 153"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
41C(4) | 42(1)(f) | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨568, 178, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toNationalParksBoardAct.size + toSaleOfFoodAct.size + toCriminalProcedureCode.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toNationalParksBoardAct_checked
#print axioms toSaleOfFoodAct_checked
#print axioms toCriminalProcedureCode_checked

end Law.AnimalsAndBirdsAct
