import Law
import Tables.HirePurchaseAct
import Tables.RoadTrafficAct
import Tables.InsuranceAct
import Tables.SaleOfGoodsAct
import Tables.UnfairContractTermsAct
/-! Hire-Purchase Act 1969. 2020 Revised Edition. 106 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.HirePurchaseAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 1(4) | 1(4)
Sch1 | 2(1) | 2(1)
Sch2 | 1(4) | 1(4)
Sch2 | 3(1) | 3(1)
Sch2 | (3) | 3(3)
Sch3 | 1(4) | 1(4)
Sch3 | 4(1) | 4(1)
Sch4 | 1(4) | 1(4)
Sch4 | 15(1) | 15(1)
Sch5 | 1(4) | 1(4)
Sch5 | 13(2) | 13(2)
Sch5 | 15(3) | 15(3)
1(5) | (4) | 1(4)
2(1)(b)(iii) | First | Sch1
3(1) | Second | Sch2
3(2) | (1) | 3(1)
3(3)(e)(vi) | (i) | 3(3)(e)(i)
3(3)(e)(vi) | (iii) | 3(3)(e)(iii)
3(3)(e)(vi) | (iv) | 3(3)(e)(iv)
3(3)(e)(vi) | (v) | 3(3)(e)(v)
3(3)(e)(viii) | (vi) | 3(3)(e)(vi)
3(3)(e)(viii) | (vii) | 3(3)(e)(vii)
3(3)(e)(x) | Second | Sch2
4(1)(b) | Third | Sch3
5(2) | 3(3)(b) | 3(3)(b)
5(2) | (e) | 3(3)(e)
5(2) | 4 | 4
5(3) | (2) | 5(2)
5(3)(a) | 3 | 3
5(3)(a) | 4 | 4
5(3)(b) | (a) | 5(3)(a)
6(1) | (2) | 6(2)
6(3) | (1)(a) | 6(1)(a)
6(3) | (1)(b) | 6(1)(b)
6(3) | (2)(a) | 6(2)(a)
6(3) | (2)(b) | 6(2)(b)
6A(2) | (1) | 6A(1)
6B(1) | 6C | 6C
6B(5) | (2) | 6B(2)
6B(8) | (1) | 6B(1)
6B(8) | (7) | 6B(7)
6B(9) | (2) | 6B(2)
6B(9) | (6) | 6B(6)
6C(2) | (1) | 6C(1)
6D(1)(a) | 6A | 6A
6D(1)(a) | 6B | 6B
6D(1)(a) | 6C(1)(a) | 6C(1)(a)
6D(1)(a) | (c) | 6C(1)(c)
6D(3)(a) | (1)(b) | 6D(1)(b)
6F(3) | (2) | 6F(2)
7(2) | (1) | 7(1)
8(2) | (1) | 8(1)
8(3) | (1) | 8(1)
9(2) | (1) | 9(1)
10(2) | (1) | 10(1)
11(2) | (1) | 11(1)
11(4) | (3) | 11(3)
11A(3) | (1) | 11A(1)
13(2)(b) | Fifth | Sch5
14(3) | (5) | 14(5)
14(5) | (3) | 14(3)
15(1) | Fourth | Sch4
15(2) | (1) | 15(1)
15(3) | Fifth | Sch5
15(5) | (4) | 15(4)
15(6) | (3) | 15(3)
15(7) | (3) | 15(3)
16(a) | 15(3) | 15(3)
16(b) | 17(1)(a) | 17(1)(a)
17(1)(a) | 15(3) | 15(3)
17(1)(a)(i) | 18 | 18
17(5) | 15(3) | 15(3)
17(5)(a) | 15(3) | 15(3)
17(5)(b) | (a) | 17(5)(a)
17(6) | (5) | 17(5)
17(7) | (6) | 17(6)
18(1) | 17(1)(a) | 17(1)(a)
18(3) | (1) | 18(1)
19 | 17 | 17
20(3) | (2) | 20(2)
21(2) | (1) | 21(1)
21(3) | (2) | 21(2)
25 | 26 | 26
27(2) | (1) | 27(1)
28 | 4 | 4
32(1) | (4) | 32(4)
32(4) | (5) | 32(5)
32(5)(a) | 15(3) | 15(3)
32(6) | (1) | 32(1)
32(6) | (2) | 32(2)
32(6) | (3) | 32(3)
38(a) | 3(3)(c) | 3(3)(c)
38(a) | (e) | 3(3)(e)
40(1) | (2) | 40(2)
41(2) | (1) | 41(1)
47(2)(b) | 3(1) | 3(1)
47(2)(c) | 4 | 4
47(2)(d) | 8(1) | 8(1)
47(2)(e) | 15(1) | 15(1)
47(2)(e) | (3) | 15(3)
49(2) | (1) | 49(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Road Traffic Act 1961. -/
noncomputable def toRoadTrafficAct : Tree Ref := refs% "
2(1) | 10A | 10A"

theorem toRoadTrafficAct_checked : Checked provisions RoadTrafficAct.provisions toRoadTrafficAct .nil :=
  checked RoadTrafficAct.sorted (by decide +kernel)

/-- To Insurance Act 1966. -/
noncomputable def toInsuranceAct : Tree Ref := refs% "
2(1)(b)(iii) | 11 | 11"

theorem toInsuranceAct_checked : Checked provisions InsuranceAct.provisions toInsuranceAct .nil :=
  checked InsuranceAct.sorted (by decide +kernel)

/-- To Sale of Goods Act 1979. -/
noncomputable def toSaleOfGoodsAct : Tree Ref := refs% "
6F(1) | 11(3) | 11(3)"

theorem toSaleOfGoodsAct_checked : Checked provisions SaleOfGoodsAct.provisions toSaleOfGoodsAct .nil :=
  checked SaleOfGoodsAct.sorted (by decide +kernel)

/-- To Unfair Contract Terms Act 1977. -/
noncomputable def toUnfairContractTermsAct : Tree Ref := refs% "
6G(b) | 1 | Part1"

theorem toUnfairContractTermsAct_checked : Checked provisions UnfairContractTermsAct.provisions toUnfairContractTermsAct .nil :=
  checked UnfairContractTermsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
1(3) | 9 | amendingAct"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨419, 105, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toRoadTrafficAct.size + toInsuranceAct.size + toSaleOfGoodsAct.size + toUnfairContractTermsAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toRoadTrafficAct_checked
#print axioms toInsuranceAct_checked
#print axioms toSaleOfGoodsAct_checked
#print axioms toUnfairContractTermsAct_checked

end Law.HirePurchaseAct
