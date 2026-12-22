import Law
import Tables.PoliticalDonationsAct
import Tables.ParliamentaryElectionsAct
import Tables.PresidentialElectionsAct
import Tables.CriminalProcedureCode
/-! Political Donations Act 2000. 2020 Revised Edition. 165 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PoliticalDonationsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 9(1) | 9(1)
Sch | 12(1) | 12(1)
Sch | 15(1) | 15(1)
Sch | 18(1) | 18(1)
Sch | 19(1) | 19(1)
Sch | 20(2) | 20(2)
Sch | (3) | 20(3)
Sch | 21(2) | 21(2)
Sch | 32(2) | 32(2)
Sch:2 | 5 | 5
Sch:3(b) | 12(2)(a) | 12(2)(a)
Sch:3(b) | 19(2)(a) | 19(2)(a)
Sch:3(c) | 12(2)(b) | 12(2)(b)
Sch:3(c) | 19(2)(b) | 19(2)(b)
Sch:4(b) | 20(1) | 20(1)
Sch:5 | 32 | 32
2(1) | 12 | 12
2(1) | 18 | 18
2(1) | 19 | 19
2(1) | 21 | 21
2(1)(b) | 7 | 7
2(1)(b) | (a) | 2(1)(a)
2(1)(b) | (b) | 2(1)(b)
2(2) | (1) | 2(1)
4(1) | 3 | 3
4(1)(d) | 9(2) | 9(2)
4(1)(d) | 15(2) | 15(2)
4(3) | (1) | 4(1)
5(5) | (3) | 5(3)
5(5) | (3) | 5(3)
5(6) | (5) | 5(5)
8(3) | (1)(a) | 8(1)(a)
9(1)(c) | the Schedule | Sch
9(2) | 6 | 6
9(2) | 8 | 8
9(2)(a) | 10(1) | 10(1)
9(3)(a) | (2)(a) | 9(2)(a)
9(3)(a) | (b) | 9(2)(b)
9(3)(b)(i) | (2)(a) | 9(2)(a)
9(3)(b)(ii) | (2)(b) | 9(2)(b)
10(1) | 8 | 8
10(1)(b) | (a) | 10(1)(a)
10(2) | (1)(c) | 10(1)(c)
11(1) | 8 | 8
11(2) | (1) | 11(1)
11(3) | (2) | 11(2)
11(7) | (2) | 11(2)
11(7) | (6) | 11(6)
11(9) | (1) | 11(1)
11(9) | (3) | 11(3)
11(11) | (9) | 11(9)
12(1) | (2) | 12(2)
12(1) | (3) | 12(3)
12(1) | the Schedule | Sch
13 | 12 | 12
13(b)(ii) | 8(2) | 8(2)
14(3) | (1)(a) | 14(1)(a)
14(4)(a) | 19 | 19
14(4)(b) | 18 | 18
14(4)(b) | 19 | 19
15(1)(c) | the Schedule | Sch
15(2) | 6 | 6
15(2) | 14 | 14
15(2)(a) | 16(1) | 16(1)
15(3)(a) | (2)(a) | 15(2)(a)
15(3)(a) | (b) | 15(2)(b)
15(3)(b)(i) | (2)(a) | 15(2)(a)
15(3)(b)(ii) | (2)(b) | 15(2)(b)
16(1) | 14 | 14
16(1)(b) | (a) | 16(1)(a)
16(2) | (1)(c) | 16(1)(c)
17(1) | 14 | 14
17(2) | (1) | 17(1)
17(3) | (2) | 17(2)
17(7) | (2) | 17(2)
17(7) | (6) | 17(6)
17(8) | (1) | 17(1)
17(8) | (3) | 17(3)
17(10) | (8) | 17(8)
18(1)(a) | (2) | 18(2)
18(1)(a) | (3) | 18(3)
18(1)(a) | the Schedule | Sch
18(1)(b)(iii) | 14(2) | 14(2)
18(4) | (1) | 18(1)
18(4) | (1) | 18(1)
18(5) | (4) | 18(4)
19(1)(a) | (2) | 19(2)
19(1)(a) | (3) | 19(3)
19(1)(a) | the Schedule | Sch
19(1)(b) | (4) | 19(4)
19(1)(b) | (5) | 19(5)
19(4)(c) | 14(2) | 14(2)
19(4)(c) | 14(4) | 14(4)
19(6) | 18(1)(b) | 18(1)(b)
20(1)(b) | (a) | 20(1)(a)
20(1)(b) | (b) | 20(1)(b)
20(2) | (1) | 20(1)
20(2) | the Schedule | Sch
20(3) | the Schedule | Sch
20(4) | (2) | 20(2)
20(4) | (3) | 20(3)
21(2)(c) | the Schedule | Sch
21(2)(c) | 12 | 12
21(3) | (2) | 21(2)
21(4) | (2) | 21(2)
22(1) | 12(1) | 12(1)
22(1) | 13 | 13
22(1) | 19(1) | 19(1)
22(1)(a) | 12(1) | 12(1)
22(1)(a) | 13 | 13
22(1)(b) | 19(1) | 19(1)
22(2) | 12 | 12
22(2) | 19 | 19
22(2) | 12 | 12
22(2) | 19 | 19
22(2)(a) | 12 | 12
22(2)(b) | 19 | 19
22(3) | (1) | 22(1)
22(3) | (2) | 22(2)
22(5) | 11 | 11
22(5) | 17 | 17
22(5) | (4) | 22(4)
22(6) | 13 | 13
22(6) | 18(1)(b) | 18(1)(b)
22(6) | 19(4) | 19(4)
22(6) | (5) | 19(5)
22(7) | (6) | 22(6)
24 | 21 | 21
24(a) | 21 | 21
24(a) | (2) | 21(2)
24(b) | 21(3) | 21(3)
24(b) | 21(4) | 21(4)
24(c) | 21(4) | 21(4)
25(2) | (1) | 25(1)
29(2)(a) | (1)(a) | 29(1)(a)
29(2)(b) | (1)(b) | 29(1)(b)
29(4) | (1) | 29(1)
29(4) | (3) | 29(3)
29(4)(a) | (1) | 29(1)
29(4)(a) | (2)(a) | 29(2)(a)
29(4)(b) | (3) | 29(3)
29(6) | (3) | 29(3)
29(7) | (1) | 29(1)
30(1)(b) | (a) | 30(1)(a)
32(2) | the Schedule | Sch
33 | 32 | 32
33(a) | 8(2) | 8(2)
33(a) | 14(2) | 14(2)
33(b) | 12(2) | 12(2)
33(b) | 19(2)(a) | 19(2)(a)
34(1)(a) | 11 | 11
34(1)(a) | 17 | 17
34(2) | (1) | 34(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Parliamentary Elections Act 1954. -/
noncomputable def toParliamentaryElectionsAct : Tree Ref := refs% "
2(1) | 62(1) | 62(1)
2(1)(b) | 24 | 24
18(1) | 25 | 25
19(1) | 51 | 51
33(b) | 74(1) | 74(1)"

theorem toParliamentaryElectionsAct_checked : Checked provisions ParliamentaryElectionsAct.provisions toParliamentaryElectionsAct .nil :=
  checked ParliamentaryElectionsAct.sorted (by decide +kernel)

/-- To Presidential Elections Act 1991. -/
noncomputable def toPresidentialElectionsAct : Tree Ref := refs% "
2(1) | 43(1) | 43(1)
2(1)(b) | 6 | 6
18(1) | 7 | 7
19(1) | 34(1) | 34(1)
33(b) | 56(1) | 56(1)"

theorem toPresidentialElectionsAct_checked : Checked provisions PresidentialElectionsAct.provisions toPresidentialElectionsAct .nil :=
  checked PresidentialElectionsAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
11(10) | 319(1)(b)(iii) | 319(1)(b)(iii)
17(9) | 319(1)(b)(iii) | 319(1)(b)(iii)"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

def counts : Counts := ⟨322, 165, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toParliamentaryElectionsAct.size + toPresidentialElectionsAct.size + toCriminalProcedureCode.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toParliamentaryElectionsAct_checked
#print axioms toPresidentialElectionsAct_checked
#print axioms toCriminalProcedureCode_checked

end Law.PoliticalDonationsAct
