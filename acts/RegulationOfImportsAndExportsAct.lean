import Law
import Tables.RegulationOfImportsAndExportsAct
import Tables.EnterpriseSingaporeBoardAct
import Tables.CustomsAct
import Tables.CopyrightAct
import Tables.TradeMarksAct
/-! Regulation of Imports and Exports Act 1995. 2020 Revised Edition. 93 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.RegulationOfImportsAndExportsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1) | 8 | 8
2(1)(d) | 8 | 8
2(1)(d) | 8(1) | 8(1)
2(1)(d) | 8 | 8
3(2) | (1) | 3(1)
3(2)(n) | (m) | 3(2)(m)
3(2)(o) | (m) | 3(2)(m)
3(3) | (2) | 3(2)
4(1) | 3 | 3
4(2) | 3 | 3
6(1) | 3 | 3
6(2) | (1)(a) | 6(1)(a)
7(1) | 3 | 3
7(3) | (2) | 7(2)
7(3) | 8 | 8
7(4) | (2) | 7(2)
8(2) | (11) | 8(11)
8(3) | (11) | 8(11)
8(6)(b) | (7) | 8(7)
8(6)(b) | (11) | 8(11)
8(8) | (6) | 8(6)
8(10) | 31 | 31
8(10) | 31 | 31
8(10) | 31 | 31
9(1)(d) | 8 | 8
9(2) | (1) | 9(1)
11(1) | 3 | 3
12(3) | (2) | 12(2)
16(3) | (2) | 16(2)
16(3) | (d) | 16(2)(d)
16(6)(a) | 3 | 3
16(6)(b)(ii) | 3 | 3
17(1)(a) | 3 | 3
17(1)(b) | (2) | 17(2)
17(2) | (1) | 17(1)
18(1)(a) | 3 | 3
18(1)(b) | (2) | 18(2)
18(2)(a) | (1) | 18(1)
18(2)(b) | (1) | 18(1)
19(1) | 17 | 17
19(1) | 18 | 18
19(3) | (1) | 19(1)
20(1) | 3 | 3
20(2) | (1) | 20(1)
20(3) | (2) | 20(2)
22(2) | (1) | 22(1)
23 | 22 | 22
24 | 19 | 19
24 | 20 | 20
24 | 22 | 22
24 | 23 | 23
24 | 28A | 28A
24(a) | 19 | 19
24(a) | 20 | 20
24(a) | 22 | 22
24(a) | 23 | 23
24(a) | 28A | 28A
24(b)(ii) | (a) | 24(a)
25(1) | 17 | 17
25(1) | 22 | 22
27(b) | 3 | 3
28(2) | (1) | 28(1)
28A(2) | (1) | 28A(1)
28A(3) | (1) | 28A(1)
28A(4) | (1) | 28A(1)
28A(5) | (1) | 28A(1)
28A(5)(a) | (1) | 28A(1)
28A(6) | (3) | 28A(3)
29(2) | (1) | 29(1)
29(2) | 8 | 8
30(2) | (1) | 30(1)
31(1)(i) | (2) | 31(2)
31(1)(j) | (2) | 31(2)
31(1)(l) | (8) | 31(8)
31(1)(m) | (9) | 31(9)
31(2) | (1) | 31(1)
31(2) | (i) | 31(1)(i)
31(2) | (j) | 31(1)(j)
31(3) | (2) | 31(2)
31(4) | (1)(j) | 31(1)(j)
31(5) | (1) | 31(1)
31(5) | (1) | 31(1)
31(6) | (1) | 31(1)
31(8) | (1)(l) | 31(1)(l)
31(9) | (1)(m) | 31(1)(m)
31(10) | (1)(m) | 31(1)(m)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Enterprise Singapore Board Act 2018. -/
noncomputable def toEnterpriseSingaporeBoardAct : Tree Ref := refs% "
2(1)(d) | 3 | 3"

theorem toEnterpriseSingaporeBoardAct_checked : Checked provisions EnterpriseSingaporeBoardAct.provisions toEnterpriseSingaporeBoardAct .nil :=
  checked EnterpriseSingaporeBoardAct.sorted (by decide +kernel)

/-- To Customs Act 1960. -/
noncomputable def toCustomsAct : Tree Ref := refs% "
2(1)(d) | 4(1) | 4(1)
2(1)(d) | 143(1)(d) | 143(1)(d)"

theorem toCustomsAct_checked : Checked provisions CustomsAct.provisions toCustomsAct .nil :=
  checked CustomsAct.sorted (by decide +kernel)

/-- To Copyright Act 2021. -/
noncomputable def toCopyrightAct : Tree Ref := refs% "
31(1)(k) | 353 | 353"

theorem toCopyrightAct_checked : Checked provisions CopyrightAct.provisions toCopyrightAct .nil :=
  checked CopyrightAct.sorted (by decide +kernel)

/-- To Trade Marks Act 1998. -/
noncomputable def toTradeMarksAct : Tree Ref := refs% "
31(1)(k) | 85B | 85B
31(1)(k) | 93E | 93E"

theorem toTradeMarksAct_checked : Checked provisions TradeMarksAct.provisions toTradeMarksAct .nil :=
  checked TradeMarksAct.sorted (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
2(1)(d) | VII | unclearAct"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨305, 92, 0, 0, 1⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toEnterpriseSingaporeBoardAct.size + toCustomsAct.size + toCopyrightAct.size + toTradeMarksAct.size, 0, 0, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toEnterpriseSingaporeBoardAct_checked
#print axioms toCustomsAct_checked
#print axioms toCopyrightAct_checked
#print axioms toTradeMarksAct_checked

end Law.RegulationOfImportsAndExportsAct
