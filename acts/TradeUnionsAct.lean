import Law
import Tables.TradeUnionsAct
import Tables.IndustrialRelationsAct
import Tables.SingaporeLabourFoundationAct
import Tables.CompaniesAct
/-! Trade Unions Act 1940. 2020 Revised Edition. 123 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.TradeUnionsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 38(1) | 38(1)
Sch | 39(6) | 39(6)
2(b) | 7 | 7
2(b) | 3 | 3
2(b) | 4 | 4
5 | 3 | 3
5 | 4 | 4
8(2) | (1) | 8(1)
8(3) | 2 | 2
8(4) | (3) | 8(3)
8(4)(b) | 2 | 2
8(5) | (4)(a) | 8(4)(a)
8(5) | (b) | 8(4)(b)
10(2) | (1) | 10(1)
11 | 10 | 10
12 | 9 | 9
15(1)(b)(v) | 38 | 38
15(2) | (1)(a) | 15(1)(a)
15(3) | (2) | 15(2)
15(4) | (3) | 15(3)
15(5) | (3) | 15(3)
16(1) | 15(2) | 15(2)
16(3) | (1) | 16(1)
16(3) | (2) | 16(2)
16(4) | (1) | 16(1)
16(4) | (2) | 16(2)
16(5) | (4) | 16(4)
17(b) | 15 | 15
17(c) | 38 | 38
18(1) | 17 | 17
18(3) | 17 | 17
20(1) | 19 | 19
20(2) | (1)(b)(i) | 20(1)(b)(i)
24(2) | (1) | 24(1)
27(3) | (1) | 27(1)
27(3) | (2) | 27(2)
27(7) | (2) | 27(2)
27(7) | (6) | 27(6)
27(7) | (1) | 27(1)
27(8) | (5) | 27(5)
27(8) | (6) | 27(6)
27(9)(c) | (5) | 27(5)
27(9)(c) | (6) | 27(6)
27(11) | (10) | 27(10)
27(12) | (10) | 27(10)
27(13) | (12) | 27(12)
27(14) | (1) | 27(1)
27(14) | (3) | 27(3)
27(14) | (4) | 27(4)
27(14) | (9) | 27(9)
27(16) | (1) | 27(1)
28(1) | (2) | 28(2)
28(4) | (3) | 28(3)
29(2) | (1) | 29(1)
29(3) | (1) | 29(1)
30(2) | (1) | 30(1)
30A(2) | (1) | 30A(1)
31(1) | (2) | 31(2)
31(1) | (4) | 31(4)
31(2) | (1) | 31(1)
31(3) | (2) | 31(2)
31(4) | (1) | 31(1)
32(a) | 30 | 30
32(a) | 31 | 31
32(b) | 30 | 30
32(b) | 31 | 31
35(2) | (1)(a) | 35(1)(a)
35(2) | (b) | 35(1)(b)
35(4) | (3) | 35(3)
35(5) | 10 | 10
35(6) | 17 | 17
35(6) | 18 | 18
37(4) | (3) | 37(3)
38(1) | the Schedule | Sch
38(3) | (4) | 38(4)
39(2) | (1) | 39(1)
39(2) | 27(1) | 27(1)
39(4) | (3) | 39(3)
39(6) | 8 | Sch:8
39(6) | the Schedule | Sch
43(6) | (4) | 43(4)
46(1) | (2) | 46(2)
47(4) | (2) | 47(2)
47(4) | (3) | 47(3)
49(2) | (1)(b)(i) | 49(1)(b)(i)
49(2) | (ii) | 49(1)(b)(ii)
49(2) | (iii) | 49(1)(b)(iii)
51(4) | (3) | 51(3)
51(5) | (1) | 51(1)
51(9) | (6) | 51(6)
51(10) | (7) | 51(7)
52(2)(a) | (1) | 52(1)
53(2) | (1) | 53(1)
53(3) | (1) | 53(1)
53(4) | (1) | 53(1)
53(4) | (3) | 53(3)
53(4) | (1) | 53(1)
53(5) | (4) | 53(4)
53(5) | (1) | 53(1)
53(5) | (1) | 53(1)
53(5) | (3) | 53(3)
53(6) | (1) | 53(1)
53(8) | (1) | 53(1)
53(8) | (2) | 53(2)
53(8) | (3) | 53(3)
55(2) | (1) | 55(1)
55(3) | (1) | 55(1)
55(4) | (1) | 55(1)
56(b) | (a) | 56(a)
58(2) | (1) | 58(1)
66(2) | (1) | 66(1)
66(2)(i) | 17 | 17
66(2)(i) | 18 | 18
66(3) | (h) | 66(2)(h)
66(3) | (2) | 66(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Industrial Relations Act 1960. -/
noncomputable def toIndustrialRelationsAct : Tree Ref := refs% "
27(2) | 30A | 30A
27(5) | 30A | 30A
27(6) | 30A | 30A
27(7) | 3 | Part3
27(16) | 30A | 30A
39(2) | 30A | 30A"

theorem toIndustrialRelationsAct_checked : Checked provisions IndustrialRelationsAct.provisions toIndustrialRelationsAct .nil :=
  checked IndustrialRelationsAct.sorted (by decide +kernel)

/-- To Singapore Labour Foundation Act 1977. -/
noncomputable def toSingaporeLabourFoundationAct : Tree Ref := refs% "
49(3) | 3 | 3"

theorem toSingaporeLabourFoundationAct_checked : Checked provisions SingaporeLabourFoundationAct.provisions toSingaporeLabourFoundationAct .nil :=
  checked SingaporeLabourFoundationAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
49(4) | 6 | 6"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

def counts : Counts := ⟨367, 123, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toIndustrialRelationsAct.size + toSingaporeLabourFoundationAct.size + toCompaniesAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toIndustrialRelationsAct_checked
#print axioms toSingaporeLabourFoundationAct_checked
#print axioms toCompaniesAct_checked

end Law.TradeUnionsAct
