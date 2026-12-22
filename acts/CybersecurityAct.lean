import Law
import Tables.CybersecurityAct
import Tables.CompaniesAct
import Tables.EnlistmentAct
import Tables.PoliceForceAct
import Tables.CriminalProcedureCode
import Tables.PenalCode
import Tables.LimitedLiabilityPartnershipsAct
/-! Cybersecurity Act 2018. 2020 Revised Edition. 269 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CybersecurityAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2(1) | 2(1)
Sch1 | 47(1) | 47(1)
Sch2 | 2(1) | 2(1)
Sch2 | 47(1) | 47(1)
1(2) | 5 | Part5
1(2) | Second | Sch2
2(1) | 4(1)(b) | 4(1)(b)
2(1) | 25(2) | 25(2)
2(1)(d) | 11(1) | 11(1)
2(1)(d) | 4(1)(a) | 4(1)(a)
2(1)(b) | 7(1) | 7(1)
2(1)(c) | 4(3) | 4(3)
2(1)(k) | 4(1)(b) | 4(1)(b)
2(1)(k) | First | Sch1
2(1)(k) | 26 | 26
2(1)(k) | Second | Sch2
2(1)(k) | 11(1) | 11(1)
3(1) | 3 | Part3
3(1) | 8 | 8
3(2) | 8 | 8
3(3) | (4) | 3(4)
4(2) | (1)(b) | 4(1)(b)
4(5) | 7 | 7
4(5) | 9 | 9
4(6)(a) | 6 | 6
4(6)(a) | 7 | 7
4(6)(a) | 9 | 9
4(6)(a) | 20(5) | 20(5)
4(6)(b) | 6 | 6
4(6)(b) | 7 | 7
4(6)(b) | 9 | 9
4(6)(b) | 11 | 11
4(6)(b) | 12 | 12
4(6)(b) | 20(5) | 20(5)
6(1) | 4 | Part4
6(2) | 4 | Part4
6(3) | (1)(b) | 6(1)(b)
6(3) | (c) | 6(1)(c)
7(2) | (1) | 7(1)
7(3) | (1) | 7(1)
7(4) | (1) | 7(1)
7(4) | (5) | 7(5)
7(5) | (4)(a) | 7(4)(a)
7(5) | (b) | 7(4)(b)
7(5) | (1) | 7(1)
7(5) | (4)(b) | 7(4)(b)
7(6) | (5) | 7(5)
7(6) | (4)(b) | 7(4)(b)
7(6) | (4)(b) | 7(4)(b)
7(7)(a) | (5) | 7(5)
7(7)(a) | (4)(b) | 7(4)(b)
7(7)(b) | (4)(b) | 7(4)(b)
8(3) | (2) | 8(2)
8(4) | (2) | 8(2)
8(5) | (2) | 8(2)
10(2) | (1) | 10(1)
10(3) | (1) | 10(1)
10(4) | (3) | 10(3)
10(4) | (1) | 10(1)
10(5) | (1) | 10(1)
10(6) | (5) | 10(5)
10(7) | (5) | 10(5)
11(1)(b) | (a) | 11(1)(a)
11(3) | (1) | 11(1)
11(4) | (3) | 11(3)
11(6) | (4) | 11(4)
11(6) | (7) | 11(7)
12(2) | (1) | 12(1)
12(3) | (1) | 12(1)
12(4) | (1) | 12(1)
12(6) | (1) | 12(1)
13(2) | (1) | 13(1)
13(3) | (1) | 13(1)
14(3) | (1) | 14(1)
15(1)(a) | 7 | 7
15(1)(b) | 7 | 7
15(2) | (1)(a) | 15(1)(a)
15(2) | (1)(b) | 15(1)(b)
15(3) | (2) | 15(2)
15(4)(b) | 10 | 10
15(5) | (2) | 15(2)
15(6) | 10(5) | 10(5)
15(6) | (1) | 15(1)
15(7)(a) | (1) | 15(1)
15(7)(b) | (3) | 15(3)
15(7)(b) | (5)(a) | 15(5)(a)
15(7)(b) | (6) | 15(6)
15(7)(c) | (4) | 15(4)
15(7)(c) | (5)(b) | 15(5)(b)
15(8) | (2) | 15(2)
16(3) | (2) | 16(2)
17(1)(a) | 7(1) | 7(1)
17(1)(b) | 12 | 12
17(1)(b) | 16(2) | 16(2)
17(2) | (1) | 17(1)
17(3) | (1) | 17(1)
17(3) | (2) | 17(2)
17(4) | (1) | 17(1)
17(5) | (3) | 17(3)
17(5) | (4) | 17(4)
17(8) | (7) | 17(7)
18(1) | 17(1) | 17(1)
19(1) | (2) | 19(2)
19(2) | (1) | 19(1)
19(2)(c) | (b) | 19(2)(b)
19(3) | (2)(b) | 19(2)(b)
19(5) | (2)(a) | 19(2)(a)
19(6) | (2) | 19(2)
19(6) | (5) | 19(5)
19(7) | (2) | 19(2)
19(7) | (5) | 19(5)
19(7) | (6) | 19(6)
19(8)(a) | (2) | 19(2)
19(8)(b) | (5) | 19(5)
19(9) | 20 | 20
19(9) | 21 | 21
19(9) | 22 | 22
19(9) | 20 | 20
20(1) | (3) | 20(3)
20(1) | (2) | 20(2)
20(2) | (1) | 20(1)
20(2)(a) | 19(2)(a) | 19(2)(a)
20(2)(a) | (b) | 19(2)(b)
20(2)(a) | (c) | 19(2)(c)
20(2)(a) | (d) | 19(2)(d)
20(2)(c) | (a) | 20(2)(a)
20(2)(c) | (b) | 20(2)(b)
20(2)(h) | (5) | 20(5)
20(3) | (1) | 20(1)
20(4) | (2)(e) | 20(2)(e)
20(5) | (2)(h) | 20(2)(h)
20(6) | (2)(h) | 20(2)(h)
20(7)(a) | 19(2) | 19(2)
20(7)(b) | 19(5) | 19(5)
20(7)(c) | (2)(b) | 20(2)(b)
20(7)(c) | (c) | 20(2)(c)
22(1) | 19 | 19
22(1) | 20 | 20
22(2) | 19 | 19
22(2) | 20 | 20
22(5) | (4) | 22(4)
23(2) | (1) | 23(1)
23(2)(c) | (b) | 23(2)(b)
23(2)(d) | (1) | 23(1)
23(3) | (1) | 23(1)
23(3)(b) | (a) | 23(3)(a)
23(4) | (1) | 23(1)
23(5)(a) | (1) | 23(1)
23(6)(a) | (1) | 23(1)
23(7)(a) | (1) | 23(1)
23(7)(b) | (1) | 23(1)
23(8)(a) | (1) | 23(1)
23(8)(b) | (1) | 23(1)
23(9) | (8) | 23(8)
24(1) | 26 | 26
24(2) | (1) | 24(1)
24(3) | (1) | 24(1)
26(3) | (1) | 26(1)
26(4) | (1) | 26(1)
26(5) | (4) | 26(4)
26(9) | (8)(b)(iii) | 26(8)(b)(iii)
26(9) | (8)(a)(i) | 26(8)(a)(i)
26(9) | (v) | 26(8)(a)(v)
27(2) | (1) | 27(1)
27(3) | (1) | 27(1)
27(5) | (4)(b) | 27(4)(b)
29(3)(b) | (2) | 29(2)
29(4) | (3) | 29(3)
30(1) | (4) | 30(4)
30(2) | (4) | 30(4)
30(3)(a) | (1) | 30(1)
30(3)(a) | (2) | 30(2)
30(4) | (1) | 30(1)
30(4) | (2) | 30(2)
30(5) | (1) | 30(1)
30(5) | (2) | 30(2)
30(6) | (1) | 30(1)
30(6) | (2) | 30(2)
30(6)(a) | (5) | 30(5)
30(6)(b) | (5) | 30(5)
30(8) | 26(8) | 26(8)
32(2) | (1) | 32(1)
32(2) | 30(1) | 30(1)
32(2) | (2) | 30(2)
32(3) | (2) | 32(2)
33(1) | (2) | 33(2)
33(1) | (6) | 33(6)
33(1) | 32(2) | 32(2)
33(2)(a) | 32(2) | 32(2)
33(3) | (2)(b) | 33(2)(b)
33(3) | (2) | 33(2)
33(4) | (2)(b) | 33(2)(b)
33(5) | (2)(b) | 33(2)(b)
33(6) | (2)(b) | 33(2)(b)
34(1) | 32(2) | 32(2)
34(2) | 32(2) | 32(2)
34(2) | (1) | 34(1)
35(2) | 27(3) | 27(3)
35(3) | 30(1) | 30(1)
35(3) | (2) | 30(2)
35(4) | 32(2) | 32(2)
35(6) | 30(6)(b) | 30(6)(b)
35(6) | 32(2) | 32(2)
36(3) | (2) | 36(2)
36(5) | (2) | 36(2)
37(3) | (2) | 37(2)
37(5) | (2) | 37(2)
38(1) | 23 | 23
38(2) | (1)(d) | 38(1)(d)
38(3) | (1)(d) | 38(1)(d)
38(4) | (1)(c) | 38(1)(c)
38(5) | (1) | 38(1)
38(6)(b) | (1) | 38(1)
38(7) | 39 | 39
38(7) | 39 | 39
39(1)(a) | 38 | 38
39(1)(b) | 38 | 38
39(3) | (1) | 39(1)
39(3)(b) | (1) | 39(1)
39(8)(a) | (3)(b) | 39(3)(b)
39(8)(a) | (d) | 39(3)(d)
39(10) | (1) | 39(1)
43(1) | (3) | 43(3)
43(1) | (7) | 43(7)
43(1)(c) | (5) | 43(5)
43(2) | (1) | 43(1)
43(3) | 23 | 23
43(4) | (1) | 43(1)
43(4) | (2) | 43(2)
43(6) | (5) | 43(5)
43(7) | (1) | 43(1)
43(7) | (1) | 43(1)
43(7)(b)(ii) | (8) | 43(8)
43(7)(b)(v) | (9) | 43(9)
43(8) | (7)(b)(ii) | 43(7)(b)(ii)
43(9) | (7)(b)(v) | 43(7)(b)(v)
43(10)(b) | 6 | 6
43(10)(c) | 18 | 18
43(10)(d) | 22 | 22
44(1) | 6 | 6
44(1) | 18 | 18
45(1) | 3 | Part3
45(2) | (1) | 45(1)
46(2) | (1) | 46(1)
47(1) | First | Sch1
47(1) | Second | Sch2
47(2) | (1) | 47(1)
47(3) | (1) | 47(1)
48(2) | (1) | 48(1)
49(1) | 5 | Part5
49(1)(a) | 5 | Part5
49(1)(b) | (a) | 49(1)(a)
49(1)(b) | 26 | 26"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2(1)(a) | 4(1) | 4(1)
24(4) | 6 | 6"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Enlistment Act 1970. -/
noncomputable def toEnlistmentAct : Tree Ref := refs% "
2(1)(k) | 12 | 12"

theorem toEnlistmentAct_checked : Checked provisions EnlistmentAct.provisions toEnlistmentAct .nil :=
  checked EnlistmentAct.sorted (by decide +kernel)

/-- To Police Force Act 2004. -/
noncomputable def toPoliceForceAct : Tree Ref := refs% "
22(1)(c) | 66 | 66"

theorem toPoliceForceAct_checked : Checked provisions PoliceForceAct.provisions toPoliceForceAct .nil :=
  checked PoliceForceAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
23(2)(a) | 39(1)(a) | 39(1)(a)
23(2)(a) | (b) | 39(1)(b)
23(2)(a) | (2)(a) | 39(2)(a)
23(2)(a) | (b) | 39(2)(b)
23(2)(a) | 40(2)(a) | 40(2)(a)
23(2)(a) | (b) | 40(2)(b)
23(2)(a) | (c) | 40(2)(c)"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
36(4)(a) | 5 | Chap5
36(4)(a) | 5A | Chap5A
37(4)(a) | 5 | Chap5
37(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
36(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

def counts : Counts := ⟨683, 269, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCompaniesAct.size + toEnlistmentAct.size + toPoliceForceAct.size + toCriminalProcedureCode.size + toPenalCode.size + toLimitedLiabilityPartnershipsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCompaniesAct_checked
#print axioms toEnlistmentAct_checked
#print axioms toPoliceForceAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toPenalCode_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.CybersecurityAct
