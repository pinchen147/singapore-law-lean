import Law
import Tables.LiquorControlSupplyAndConsumptionAct
import Tables.PublicOrderAct
/-! Liquor Control (Supply and Consumption) Act 2015. 2020 Revised Edition. 116 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.LiquorControlSupplyAndConsumptionAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1) | 3(2)(a) | 3(2)(a)
2(1) | 3(2)(b) | 3(2)(b)
2(1) | 13 | 13
2(1) | 3(1) | 3(1)
2(1)(c) | 26 | 26
2(1)(c) | 15(1) | 15(1)
2(1)(c) | 18(1) | 18(1)
2(1)(c) | 8(1) | 8(1)
2(1)(c) | 12 | 12
2(2)(b) | 4(3) | 4(3)
2(2)(c) | 12(4) | 12(4)
2(2)(d) | 14(1) | 14(1)
2(2)(e) | 14(2) | 14(2)
4(2) | (1) | 4(1)
4(3) | 16 | 16
4(3) | (1) | 4(1)
5(2) | (1) | 5(1)
6(1) | (2) | 6(2)
6(1)(b) | (a) | 6(1)(a)
6(3) | (2) | 6(2)
6(4) | (1) | 6(1)
6(5) | (2) | 6(2)
7(2) | (1) | 7(1)
8(1) | (2) | 8(2)
8(3) | (2)(a) | 8(2)(a)
8(6) | (5) | 8(5)
9(1)(c) | 8(2) | 8(2)
9(1)(c) | 8(3) | 8(3)
9(2) | (1) | 9(1)
10(1) | 23 | 23
10(2) | (1) | 10(1)
11(1)(a) | (2) | 11(2)
11(2) | (1) | 11(1)
11(2)(c) | 8(6) | 8(6)
11(2)(c) | 9(2) | 9(2)
11(2)(c) | (b) | 11(2)(b)
11(3) | (2) | 11(2)
11(4) | (1)(a) | 11(1)(a)
11(4) | (2) | 11(2)
12(2) | (1) | 12(1)
12(3) | (1) | 12(1)
12(4) | 16 | 16
12(4) | (1) | 12(1)
13(1) | (3) | 13(3)
13(2) | (1) | 13(1)
13(7) | (5) | 13(5)
13(7) | (6) | 13(6)
14(1) | 16 | 16
14(2) | 16 | 16
14(4) | 16 | 16
14(4) | (3)(a) | 14(3)(a)
14(5)(a) | (1) | 14(1)
14(5)(a) | (2) | 14(2)
15(2) | (1) | 15(1)
15(3) | (1) | 15(1)
15(4) | (3) | 15(3)
15(5) | (3) | 15(3)
15(5) | (4) | 15(4)
16 | 4 | 4
16 | 12 | 12
17(1)(a) | 4(1) | 4(1)
17(1)(b) | 4(1) | 4(1)
17(2) | (1) | 17(1)
17(3) | (1) | 17(1)
18(1) | 12 | 12
18(2)(a) | 12 | 12
18(2)(a) | 14 | 14
18(2)(b) | 12 | 12
18(2)(b) | 14 | 14
18(2)(c) | 12 | 12
18(2)(c) | 14 | 14
20(1)(a) | 21 | 21
20(1)(a) | 22 | 22
20(1)(b) | 12 | 12
20(1)(b) | 14 | 14
20(3) | (4) | 20(4)
20(3) | (2) | 20(2)
20(4) | (2) | 20(2)
21(2) | (1) | 21(1)
22(2) | (1) | 22(1)
22(3) | (1) | 22(1)
22(4) | (3) | 22(3)
23(1) | 10 | 10
23(1) | 14 | 14
23(1) | 20 | 20
23(1) | 21 | 21
23(1) | 22 | 22
23(1)(b) | (a) | 23(1)(a)
25(2) | (1) | 25(1)
25(4)(a) | 8(1) | 8(1)
25(4)(b) | 8(5) | 8(5)
25(4)(c) | 9(1) | 9(1)
26(1) | 25(1) | 25(1)
27(2) | (1) | 27(1)
27(3) | (1) | 27(1)
27(4) | (5)(f) | 27(5)(f)
27(4) | 17(1) | 17(1)
27(5)(a) | 11(2)(b) | 11(2)(b)
27(5)(a) | 11(2)(c) | 11(2)(c)
27(5)(b) | 13(1) | 13(1)
27(5)(c) | 13(5) | 13(5)
27(5)(d) | 13(6) | 13(6)
27(5)(e) | 17(1) | 17(1)
27(5)(f) | 18(6) | 18(6)
27(5)(g) | 18(6) | 18(6)
29(2) | 4(2)(d) | 4(2)(d)
29(2) | 12(3)(c) | 12(3)(c)
32(2) | (1) | 32(1)
35(2) | (1) | 35(1)
35(3) | (1) | 35(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Public Order Act 2009. -/
noncomputable def toPublicOrderAct : Tree Ref := refs% "
13(8) | 3 | Part3"

theorem toPublicOrderAct_checked : Checked provisions PublicOrderAct.provisions toPublicOrderAct .nil :=
  checked PublicOrderAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
2(2)(b) | 71 | earlierVersion
2(2)(b) | 72 | earlierVersion
2(2)(c) | 4(1) | subsidiary
2(2)(d) | 18 | earlierVersion
2(2)(e) | 510 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨307, 111, 0, 5, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPublicOrderAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPublicOrderAct_checked

end Law.LiquorControlSupplyAndConsumptionAct
