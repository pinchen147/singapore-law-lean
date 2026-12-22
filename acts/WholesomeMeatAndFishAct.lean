import Law
import Tables.WholesomeMeatAndFishAct
import Tables.SaleOfFoodAct
import Tables.CustomsAct
import Tables.PropertyTaxAct
/-! Wholesome Meat and Fish Act 1999. 2020 Revised Edition. 131 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.WholesomeMeatAndFishAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1) | 3(5) | 3(5)
2(1) | 3(2) | 3(2)
2(1)(c) | 42 | 42
3(6) | (5) | 3(5)
3(7) | (2) | 3(2)
6(4) | (1) | 6(1)
6(4) | (2) | 6(2)
6(4) | (3) | 6(3)
6(5) | (6) | 6(6)
6(5) | (4) | 6(4)
6(6) | (5) | 6(5)
6(7) | 5 | 5
7(1) | 5 | 5
7(1) | 6 | 6
7(2) | 5 | 5
7(3) | (2) | 7(2)
7(4) | (1) | 7(1)
7(5) | (4) | 7(4)
7(5) | 5 | 5
7(6) | (4)(b) | 7(4)(b)
7(7) | (4)(a) | 7(4)(a)
7(8) | (4)(a) | 7(4)(a)
7(9)(b) | 8 | 8
7(10) | (1) | 7(1)
7(10) | (9) | 7(9)
8(1) | 7 | 7
8(2) | (1) | 8(1)
9(1)(a) | 7 | 7
9(1)(b) | 7 | 7
9(1)(c) | 8 | 8
9(2) | (1) | 9(1)
9(2)(a) | 7 | 7
9(2)(b) | 8 | 8
9(3) | (1) | 9(1)
10(2) | (1) | 10(1)
10(3) | (1) | 10(1)
10(3) | (2)(b) | 10(2)(b)
10(4) | (b) | 10(2)(b)
10(4) | (2) | 10(2)
11(2) | (1) | 11(1)
11(3) | (1) | 11(1)
12(2) | (1) | 12(1)
13(1) | 11(1)(a) | 11(1)(a)
13(1) | 12(1) | 12(1)
13(1) | 11(1)(b) | 11(1)(b)
13(2) | (1) | 13(1)
13(3) | (2)(b) | 13(2)(b)
13(4) | 11(1)(a) | 11(1)(a)
13(4) | 12(1) | 12(1)
13(5) | (4) | 13(4)
13(6) | (2)(a) | 13(2)(a)
13(7)(b) | 14 | 14
13(8) | (1) | 13(1)
13(8) | (7) | 13(7)
14(1) | 13 | 13
14(2) | (1) | 14(1)
15(1)(a) | 13 | 13
15(1)(b) | 13 | 13
15(1)(c) | 14 | 14
15(2) | (1) | 15(1)
15(2)(a) | 13 | 13
15(2)(b) | 14 | 14
15(3) | (1) | 15(1)
16(2) | (1) | 16(1)
16(3) | (1) | 16(1)
17(2) | (1) | 17(1)
17(3) | (1)(a) | 17(1)(a)
18(2) | (1) | 18(1)
19(2) | (1) | 19(1)
20(1) | 11(1)(a) | 11(1)(a)
20(2)(a) | (1) | 20(1)
20(3) | (4) | 20(4)
20(3) | (2)(d) | 20(2)(d)
20(4) | (3) | 20(3)
21(2) | (1)(a) | 21(1)(a)
21(3) | (1) | 21(1)
22(3) | 13 | 13
22(3) | 14 | 14
22(3) | 15 | 15
22(3) | 11 | 11
22(3) | 12 | 12
23(1)(a) | 5 | 5
23(1)(a) | 6 | 6
23(1)(b) | 10 | 10
23(1)(c) | 11 | 11
23(1)(c) | 17 | 17
23(1)(c) | 18 | 18
23(1)(d)(ii) | 13 | 13
23(1)(e) | 20 | 20
23(1)(g) | 13 | 13
23(2) | (1) | 23(1)
23(3) | (4) | 23(4)
23(3) | (2) | 23(2)
23(4) | (3) | 23(3)
24(2) | (1)(b) | 24(1)(b)
24(3) | (1)(a) | 24(1)(a)
24(3) | (b) | 24(1)(b)
24A(2) | (1)(b) | 24A(1)(b)
24A(3) | (1) | 24A(1)
24A(4) | (1) | 24A(1)
25(1)(b) | (a) | 25(1)(a)
25(1)(c) | (a) | 25(1)(a)
25(1)(d) | (a) | 25(1)(a)
25(2) | (1)(a) | 25(1)(a)
25(3) | (1)(d) | 25(1)(d)
25(4) | (1)(d) | 25(1)(d)
25(6) | (1)(d) | 25(1)(d)
25(7) | (1)(d) | 25(1)(d)
25(8) | (2)(a) | 25(2)(a)
25(9)(a) | (1)(d) | 25(1)(d)
25(9)(a) | (7) | 25(7)
25(9)(b) | (7) | 25(7)
26(1) | 25(1)(c) | 25(1)(c)
26(2) | (1) | 26(1)
27(2) | (3) | 27(3)
32(2) | (1) | 32(1)
32(3) | (1) | 32(1)
32(5) | (6) | 32(6)
32(7) | (6) | 32(6)
32(8) | (5) | 32(5)
35(2) | (1) | 35(1)
38(1) | (3) | 38(3)
38(2) | (1) | 38(1)
38(3) | (1) | 38(1)
38(4) | (1) | 38(1)
42(2) | (1) | 42(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Sale of Food Act 1973. -/
noncomputable def toSaleOfFoodAct : Tree Ref := refs% "
2(1) | 3(1) | 3(1)
8(1)(b)(iii) | 2A | Part2A
14(1)(b)(iii) | 2A | Part2A"

theorem toSaleOfFoodAct_checked : Checked provisions SaleOfFoodAct.provisions toSaleOfFoodAct .nil :=
  checked SaleOfFoodAct.sorted (by decide +kernel)

/-- To Customs Act 1960. -/
noncomputable def toCustomsAct : Tree Ref := refs% "
2(1) | 4(1) | 4(1)"

theorem toCustomsAct_checked : Checked provisions CustomsAct.provisions toCustomsAct .nil :=
  checked CustomsAct.sorted (by decide +kernel)

/-- To Property Tax Act 1960. -/
noncomputable def toPropertyTaxAct : Tree Ref := refs% "
2(1)(a) | 10 | 10"

theorem toPropertyTaxAct_checked : Checked provisions PropertyTaxAct.provisions toPropertyTaxAct .nil :=
  checked PropertyTaxAct.sorted (by decide +kernel)

def counts : Counts := ⟨382, 131, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toSaleOfFoodAct.size + toCustomsAct.size + toPropertyTaxAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toSaleOfFoodAct_checked
#print axioms toCustomsAct_checked
#print axioms toPropertyTaxAct_checked

end Law.WholesomeMeatAndFishAct
