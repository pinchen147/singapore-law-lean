import Law
import Tables.TobaccoControlOfAdvertisementsAndSaleAct
import Tables.HealthSciencesAuthorityAct
import Tables.TradeMarksAct
import Tables.FinancialProcedureAct
import Tables.RegisteredDesignsAct
/-! Tobacco (Control of Advertisements and Sale) Act 1993. 2020 Revised Edition. 168 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.TobaccoControlOfAdvertisementsAndSaleAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1)(e) | 19 | 19
2(1)(e) | 16(1) | 16(1)
2(1)(e) | (2) | 16(2)
2(1)(e) | 18(1) | 18(1)
2(1)(e) | (2) | 18(2)
2(1)(e) | 18(3) | 18(3)
2(1)(d) | (c) | 2(1)(c)
2(1)(d) | (d) | 2(1)(d)
2(1)(d) | 3(1)(a) | 3(1)(a)
2(1)(d) | (b) | 3(1)(b)
2(1)(d) | (c) | 3(1)(c)
2(1)(d) | (d) | 3(1)(d)
2(1)(a) | 3(2) | 3(2)
2(1)(b) | 3(6) | 3(6)
2(1)(c) | 22 | 22
2(1)(c) | 3(1) | 3(1)
2(1)(b) | (a) | 2(1)(a)
2(1)(c) | (b) | 2(1)(b)
3(1) | (2) | 3(2)
3(1) | (6) | 3(6)
3(2) | (1) | 3(1)
3(3) | (1) | 3(1)
3(3)(a) | (b) | 3(3)(b)
3(4) | (3) | 3(3)
3(4)(a) | (3) | 3(3)
3(5) | (1) | 3(1)
3(7) | (6) | 3(6)
3(9) | (6) | 3(6)
4 | 3(1) | 3(1)
4(b) | 3(1) | 3(1)
5 | 3(1) | 3(1)
6 | 3(1)(a) | 3(1)(a)
6 | (c) | 3(1)(c)
6 | (d) | 3(1)(d)
6 | 3(1) | 3(1)
7(1) | 3(1)(a) | 3(1)(a)
7(1) | (c) | 3(1)(c)
7(2) | (1) | 7(1)
7(3) | (2) | 7(2)
8 | 7(1) | 7(1)
9(4) | (1) | 9(1)
9(4) | (2) | 9(2)
9(4) | (3) | 9(3)
9A(2) | (1) | 9A(1)
9A(3) | (1) | 9A(1)
10(1)(d) | (a) | 10(1)(a)
10(1)(e) | (b) | 10(1)(b)
10(1)(f) | (c) | 10(1)(c)
10(2) | (1) | 10(1)
11(2) | (1) | 11(1)
12(2) | (1) | 12(1)
12(3) | (1) | 12(1)
12(4) | (1) | 12(1)
12(4)(a) | (b) | 12(4)(b)
12A(1) | (3) | 12A(3)
12A(1) | 22 | 22
12A(1)(c) | (b) | 12A(1)(b)
12A(2) | (3) | 12A(3)
12A(2) | 22 | 22
12A(4) | (3) | 12A(3)
12A(5) | (1)(a) | 12A(1)(a)
12A(5) | (b) | 12A(1)(b)
12A(5) | (2) | 12A(2)
12A(6) | (1)(c) | 12A(1)(c)
13(3) | (1) | 13(1)
15(1) | (4) | 15(4)
15(2) | (4) | 15(4)
15(3)(a) | (4) | 15(4)
15(3)(c) | (1) | 15(1)
15(3)(c) | (2) | 15(2)
15(4) | (1) | 15(1)
15(4) | (2) | 15(2)
15(4) | (3) | 15(3)
15(5) | (2) | 15(2)
15(6) | (1) | 15(1)
15(6) | (2) | 15(2)
15(7) | (3) | 15(3)
16(2) | (1) | 16(1)
16(3)(c) | (1) | 16(1)
16(3)(c) | (2) | 16(2)
16(4) | (1) | 16(1)
16(4)(a) | (b) | 16(4)(b)
16(5) | (4) | 16(4)
16(5)(a) | (4) | 16(4)
16(6) | (2) | 16(2)
16(7) | (3) | 16(3)
16(8) | (1) | 16(1)
16(8) | (2) | 16(2)
17(1)(b) | (3) | 17(3)
17(2) | (1)(a) | 17(1)(a)
17(2)(b) | (3) | 17(3)
17(4) | (1) | 17(1)
17(4)(a) | (b) | 17(4)(b)
17(5) | (4) | 17(4)
17(5)(a) | (4) | 17(4)
18(4)(a) | (2) | 18(2)
18(4)(b) | (3) | 18(3)
18(5) | (1) | 18(1)
18(5) | (2) | 18(2)
18(5) | (3) | 18(3)
18(5) | (4) | 18(4)
18(5)(a) | (b) | 18(5)(b)
18(6) | (5) | 18(5)
18(6)(a) | (5) | 18(5)
18(8) | (9) | 18(9)
18(11) | (1) | 18(1)
18(11) | (2) | 18(2)
18(11) | 15 | 15
20 | 3(3) | 3(3)
22(2) | (1) | 22(1)
23(2) | (1)(d) | 23(1)(d)
23(3) | (1) | 23(1)
23(3) | 32 | 32
23(4) | (3) | 23(3)
23(5) | (3) | 23(3)
23(5) | (2) | 23(2)
23(6) | (3) | 23(3)
23(7) | (6) | 23(6)
23(7)(a) | (2) | 23(2)
23(7)(b) | (3) | 23(3)
23(8) | (7) | 23(7)
24(2) | (1)(a) | 24(1)(a)
24(2) | (b) | 24(1)(b)
24(3) | (1)(a) | 24(1)(a)
24(3) | (b) | 24(1)(b)
24(4) | (5) | 24(5)
24(4) | (1)(b) | 24(1)(b)
24(5) | (1)(b) | 24(1)(b)
24(5) | (c) | 24(1)(c)
26(1)(f) | (e) | 26(1)(e)
26(2) | 3(1) | 3(1)
26(3) | (2) | 26(2)
26(6) | (1) | 26(1)
26(7) | (6)(c) | 26(6)(c)
26(8) | (1) | 26(1)
27(1)(b) | 25 | 25
27(2) | (1) | 27(1)
28(a) | 26(4) | 26(4)
28(b) | 26(4) | 26(4)
29(4) | (5) | 29(5)
34(1) | (4) | 34(4)
35(1) | (2) | 35(2)
35(2) | 34 | 34
35A(1) | 34 | 34
35A(1)(b) | 34 | 34
35A(2) | (1) | 35A(1)
36(2) | (1) | 36(1)
37(2) | (1) | 37(1)
37(2)(a) | 18 | 18
37(3) | (2)(e) | 37(2)(e)
38 | 17 | 17
39(1) | 17 | 17"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Health Sciences Authority Act 2001. -/
noncomputable def toHealthSciencesAuthorityAct : Tree Ref := refs% "
2(1)(e) | 15 | 15"

theorem toHealthSciencesAuthorityAct_checked : Checked provisions HealthSciencesAuthorityAct.provisions toHealthSciencesAuthorityAct .nil :=
  checked HealthSciencesAuthorityAct.sorted (by decide +kernel)

/-- To Trade Marks Act 1998. -/
noncomputable def toTradeMarksAct : Tree Ref := refs% "
2(1)(d) | 2(1) | 2(1)
38(a) | 5(2)(e)(ii) | 5(2)(e)(ii)
38(c) | (a) | 2(1)(a)
38(c) | 2(1) | 2(1)
38(c) | 8(11) | 8(11)
38(d) | 22 | 22
38(d) | 23 | 23"

theorem toTradeMarksAct_checked : Checked provisions TradeMarksAct.provisions toTradeMarksAct .nil :=
  checked TradeMarksAct.sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
35A(2) | 20 | 20"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

/-- To Registered Designs Act 2000. -/
noncomputable def toRegisteredDesignsAct : Tree Ref := refs% "
39(1)(b) | 27 | 27
39(2) | 2(1) | 2(1)"

theorem toRegisteredDesignsAct_checked : Checked provisions RegisteredDesignsAct.provisions toRegisteredDesignsAct .nil :=
  checked RegisteredDesignsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
3(4)(b) | 3(1) | earlierVersion
16(5)(b) | 16(2) | earlierVersion
17(5)(b) | 17(2) | earlierVersion
17(5)(b) | 17A(4) | earlierVersion
18(6)(b) | 18(4) | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨362, 163, 0, 5, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toHealthSciencesAuthorityAct.size + toTradeMarksAct.size + toFinancialProcedureAct.size + toRegisteredDesignsAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toHealthSciencesAuthorityAct_checked
#print axioms toTradeMarksAct_checked
#print axioms toFinancialProcedureAct_checked
#print axioms toRegisteredDesignsAct_checked

end Law.TobaccoControlOfAdvertisementsAndSaleAct
