import Law
import Tables.PrivateLotteriesAct
import Tables.PropertyTaxAct
import Tables.StampDutiesAct
import Tables.GoodsAndServicesTaxAct
import Tables.IncomeTaxAct
/-! Private Lotteries Act 2011. 2020 Revised Edition. 104 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PrivateLotteriesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 5 | 5
2(b) | 8 | 8
2(b) | 4 | 4
2(b) | 26 | 26
2(b) | 4 | 4
3(2) | 2 | 2
4(3) | 26 | 26
6(5) | (2) | 6(2)
6(6)(b) | (5) | 6(5)
6(7) | 32(2) | 32(2)
6(9) | (1) | 6(1)
6(9) | (2) | 6(2)
6(9) | (4) | 6(4)
6(9) | (8) | 6(8)
6(9)(b) | (1) | 6(1)
6(9)(b) | (2) | 6(2)
6(9)(b) | (3) | 6(3)
9(2) | (1) | 9(1)
9(3) | (1) | 9(1)
9(4) | (1) | 9(1)
9(4) | (a) | 9(1)(a)
9(4) | (b) | 9(1)(b)
9(4) | (3) | 9(3)
10 | 8 | 8
10(b) | 9 | 9
11(3)(b) | 15(4) | 15(4)
11(4) | (1) | 11(1)
12(2) | (1) | 12(1)
13(1) | 20(2) | 20(2)
13(1) | (3) | 20(3)
14(1)(a) | 12 | 12
14(4) | (1) | 14(1)
14(4) | (2) | 14(2)
14(5) | (4) | 14(4)
15(2) | (1) | 15(1)
15(3) | (1) | 15(1)
15(7)(a) | (4) | 15(4)
15(7)(b) | (a) | 15(7)(a)
15(8) | (7) | 15(7)
15(9) | (4) | 15(4)
15(9) | (7) | 15(7)
15(10) | (7) | 15(7)
19(2) | (1) | 19(1)
19(3) | (2) | 19(2)
19(3) | (1) | 19(1)
19(3) | 22 | 22
19(5) | (1) | 19(1)
19(7) | (6) | 19(6)
20(1) | 12 | 12
21(5) | (1) | 21(1)
21(5) | (2) | 21(2)
23(1)(f) | (a) | 23(1)(a)
23(1)(f) | (e) | 23(1)(e)
23(2) | (1)(a) | 23(1)(a)
23(3) | (1)(b) | 23(1)(b)
23(3) | (c) | 23(1)(c)
23(4) | (1)(g)(i) | 23(1)(g)(i)
23(4) | (h)(i) | 23(1)(h)(i)
23(4) | (i)(i) | 23(1)(i)(i)
24(1) | 23(1)(a) | 23(1)(a)
24(2) | 23(1)(g)(i) | 23(1)(g)(i)
24(3) | 23(1)(h)(i) | 23(1)(h)(i)
24(4) | 23(1)(i)(i) | 23(1)(i)(i)
24(5) | (1) | 24(1)
24(5) | (4) | 24(4)
24(5) | 23(1) | 23(1)
24(7) | (6) | 24(6)
26(1) | 21 | 21
26(3) | (1) | 26(1)
26(3) | (2) | 26(2)
27(2) | (1) | 27(1)
27(3) | (5) | 27(5)
28(1)(a) | 21 | 21
28(1)(b) | 21 | 21
28(3) | 21 | 21
29(1)(a) | 11(4) | 11(4)
29(1)(b) | 13(4) | 13(4)
29(1)(b) | 20(1) | 20(1)
29(1)(c) | 20(2) | 20(2)
29(1)(d) | 20(3) | 20(3)
29(1)(e) | 32(2) | 32(2)
29(2)(a) | 21(2) | 21(2)
29(2)(a) | (5) | 21(5)
29(2)(a) | 21(2) | 21(2)
29(2)(b) | 32(1) | 32(1)
29A(1) | (3) | 29A(3)
31(2)(a) | 7 | 7
31(2)(a) | 21 | 21
31(2)(a) | 32(1) | 32(1)
31(2)(b) | 12 | 12
31(2)(b) | 20 | 20
31(2)(b) | 32(2) | 32(2)
32(1)(b) | 7 | 7
32(2)(c) | 6(7) | 6(7)
32(2)(c) | 11 | 11
32(2)(c) | 12 | 12
32(2)(c) | 15 | 15
32(3) | (1) | 32(1)
32(3) | (2) | 32(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Property Tax Act 1960. -/
noncomputable def toPropertyTaxAct : Tree Ref := refs% "
2 | 3(1) | 3(1)
2 | 3(1) | 3(1)"

theorem toPropertyTaxAct_checked : Checked provisions PropertyTaxAct.provisions toPropertyTaxAct .nil :=
  checked PropertyTaxAct.sorted (by decide +kernel)

/-- To Stamp Duties Act 1929. -/
noncomputable def toStampDutiesAct : Tree Ref := refs% "
2 | 3(1) | 3(1)"

theorem toStampDutiesAct_checked : Checked provisions StampDutiesAct.provisions toStampDutiesAct .nil :=
  checked StampDutiesAct.sorted (by decide +kernel)

/-- To Goods and Services Tax Act 1993. -/
noncomputable def toGoodsAndServicesTaxAct : Tree Ref := refs% "
2 | 4 | 4"

theorem toGoodsAndServicesTaxAct_checked : Checked provisions GoodsAndServicesTaxAct.provisions toGoodsAndServicesTaxAct .nil :=
  checked GoodsAndServicesTaxAct.sorted (by decide +kernel)

/-- To Income Tax Act 1947. -/
noncomputable def toIncomeTaxAct : Tree Ref := refs% "
2 | 3(1) | 3(1)"

theorem toIncomeTaxAct_checked : Checked provisions IncomeTaxAct.provisions toIncomeTaxAct .nil :=
  checked IncomeTaxAct.sorted (by decide +kernel)

def counts : Counts := ⟨287, 104, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPropertyTaxAct.size + toStampDutiesAct.size + toGoodsAndServicesTaxAct.size + toIncomeTaxAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPropertyTaxAct_checked
#print axioms toStampDutiesAct_checked
#print axioms toGoodsAndServicesTaxAct_checked
#print axioms toIncomeTaxAct_checked

end Law.PrivateLotteriesAct
