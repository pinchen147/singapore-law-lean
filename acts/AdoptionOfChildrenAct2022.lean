import Law
import Tables.AdoptionOfChildrenAct2022
import Tables.ChildrenAndYoungPersonsAct
import Tables.PenalCode
import Tables.MisuseOfDrugsAct
import Tables.CivilLawAct
import Tables.LegalProfessionAct
import Tables.CriminalProcedureCode
import Tables.FamilyJusticeAct
import Tables.ChildDevelopmentCoSavingsAct
import Tables.MentalCapacityAct
import Tables.WomensCharter
import Tables.WorkInjuryCompensationAct
import Tables.InterpretationAct
/-! Adoption of Children Act 2022. Act 20 of 2022. 433 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.AdoptionOfChildrenAct2022

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1) | 23(1) | 23(1)
2(1)(b) | 12 | 12
2(1)(c) | 13 | 13
2(1)(e) | 14 | 14
2(1)(e) | 2 | Part2
2(1)(e) | 4 | 4
2(1)(e) | 10 | 10
2(1)(e) | 9 | 9
2(1)(b) | 48 | 48
2(1)(b) | 51 | 51
2(1)(b) | 66 | 66
2(1)(b) | 69 | 69
2(1)(b) | 70 | 70
2(1)(b) | 72 | 72
2(1)(b) | 73 | 73
2(1)(b) | 8 | 8
2(1)(b) | 27 | 27
2(1)(a) | 11 | 11
2(1)(c) | 31 | 31
2(1)(c) | 75 | 75
2(1)(c) | 5 | Part5
3(3)(h) | 26 | 26
4(1) | 5 | 5
4(2)(a) | (1)(a) | 4(1)(a)
4(2)(b) | (1)(b) | 4(1)(b)
4(2)(b) | (1)(a) | 4(1)(a)
4(3) | (1)(a)(iii) | 4(1)(a)(iii)
4(3) | (iv) | 4(1)(a)(iv)
4(3) | (b) | 4(1)(b)
5(1) | (2) | 5(2)
5(2) | (1) | 5(1)
5(2) | 4 | 4
5(2)(a) | (1)(a) | 5(1)(a)
5(2)(a) | (b) | 5(1)(b)
5(2)(b) | 4(1)(a)(i) | 4(1)(a)(i)
5(2)(c) | (1) | 5(1)
5(2)(c) | 4(1)(a)(iii) | 4(1)(a)(iii)
5(2)(c) | (iv) | 4(1)(a)(iv)
5(2)(c) | (b) | 4(1)(b)
5(3) | (2)(c) | 5(2)(c)
6(2) | (1) | 6(1)
8(4) | (5) | 8(5)
8(4) | 9 | 9
8(5) | (4) | 8(4)
8(6) | (4) | 8(4)
8(7) | (4) | 8(4)
9(2) | (1) | 9(1)
9(5) | (3) | 9(3)
10(3) | (4) | 10(4)
10(3) | (5) | 10(5)
10(3) | (1) | 10(1)
10(8)(a) | (1) | 10(1)
10(8)(b) | (4) | 10(4)
10(8)(c) | (1) | 10(1)
10(8)(c) | (4) | 10(4)
10(8)(d) | (5) | 10(5)
11(a) | 12 | 12
11(b) | 13 | 13
11(c) | 14 | 14
14(2)(b) | 12 | 12
14(3)(c) | 20 | 20
15(1)(b) | (3) | 15(3)
15(2)(a)(i) | (3) | 15(3)
15(2)(b)(i) | (3) | 15(3)
15(3) | (1) | 15(1)
15(3) | (2) | 15(2)
15(4) | (3)(c) | 15(3)(c)
16(a) | 15(1) | 15(1)
16(b) | 15(1) | 15(1)
16(b) | (2)(a) | 15(2)(a)
16(b) | 15(2)(b) | 15(2)(b)
17(1)(b) | 15(1) | 15(1)
17(1)(c) | 15(1) | 15(1)
17(5)(a) | (3) | 17(3)
17(5)(a) | (4) | 17(4)
17(7) | (6)(a) | 17(6)(a)
17(7) | (b) | 17(6)(b)
18(a) | 17 | 17
18(b) | 17(6)(b) | 17(6)(b)
19(1) | (2) | 19(2)
19(2) | (1) | 19(1)
19(2)(a)(i) | (1)(a) | 19(1)(a)
19(2)(a)(i) | (b) | 19(1)(b)
19(2)(a)(ii) | (1)(a) | 19(1)(a)
19(2)(a)(ii) | (b) | 19(1)(b)
19(2)(b)(i) | (1)(a) | 19(1)(a)
19(2)(b)(i) | (b) | 19(1)(b)
19(2)(b)(ii) | (1)(a) | 19(1)(a)
19(2)(b)(ii) | (b) | 19(1)(b)
19(2)(c) | (1)(a) | 19(1)(a)
19(3) | (2)(a) | 19(2)(a)
19(3) | (1)(a) | 19(1)(a)
19(4) | (2)(a) | 19(2)(a)
19(4) | (1)(b) | 19(1)(b)
19(5)(a) | (2) | 19(2)
19(5)(b) | (2) | 19(2)
19(6)(b) | (2)(a)(ii) | 19(2)(a)(ii)
19(7) | 14(1) | 14(1)
20(2) | 15(5) | 15(5)
20(2) | 17(6)(c) | 17(6)(c)
21 | 75 | 75
21(e) | 17 | 17
22(3) | (1) | 22(1)
22(3) | (2) | 22(2)
22(4)(a)(i) | (1) | 22(1)
22(4)(a)(ii) | (2) | 22(2)
22(4)(b) | (1) | 22(1)
22(4)(b) | (2) | 22(2)
25(2) | (1) | 25(1)
25(3) | (1) | 25(1)
25(4) | (1) | 25(1)
25(4) | (2) | 25(2)
26(2) | (1) | 26(1)
27(2) | (1) | 27(1)
27(2)(d) | 26 | 26
27(2)(f) | (e) | 27(2)(e)
27(3)(d) | 26 | 26
27(4) | (3) | 27(3)
29(1) | 27(1) | 27(1)
29(2) | (1) | 29(1)
29(2) | 27(1) | 27(1)
29(2)(b) | (a) | 29(2)(a)
29(3) | (2) | 29(2)
29(3)(a) | (1) | 29(1)
29(3)(b) | (1) | 29(1)
29(4) | (1) | 29(1)
29(5) | (1) | 29(1)
29(5)(a) | 26 | 26
29(5)(b)(i) | 26 | 26
29(5)(b)(ii) | 26 | 26
29(6)(a) | (1) | 29(1)
29(6)(b) | (1) | 29(1)
29(7)(b) | (1)(a)(ii) | 29(1)(a)(ii)
30(4) | (1) | 30(1)
30(4) | (2) | 30(2)
30(4) | (3) | 30(3)
30(5) | (1) | 30(1)
30(5) | (2) | 30(2)
30(5) | (3) | 30(3)
31(1) | (3) | 31(3)
31(2) | (1) | 31(1)
31(3) | (1) | 31(1)
31(3) | 26 | 26
31(4) | (1) | 31(1)
33(1)(a) | 22(1) | 22(1)
33(1)(a) | (2) | 22(2)
33(1)(a) | 30(1) | 30(1)
33(1)(a) | (2) | 30(2)
33(1)(a) | (3) | 30(3)
33(1)(c)(ii) | 29(2) | 29(2)
33(1)(d)(iv) | 29(2) | 29(2)
33(2) | 32(1) | 32(1)
33(4) | (3) | 33(3)
33(4)(b) | 57(4) | 57(4)
34(1) | (2) | 34(2)
34(2) | (1) | 34(1)
34(2)(b) | 26 | 26
34(3) | (1) | 34(1)
34(4) | (1) | 34(1)
34(5) | (1) | 34(1)
34(6) | (1) | 34(1)
34(6) | 26 | 26
34(7) | (1) | 34(1)
34(8) | (1) | 34(1)
35(2) | (1) | 35(1)
35(3) | (1) | 35(1)
35(4) | (1) | 35(1)
37(1) | 26 | 26
37(2) | (1)(h) | 37(1)(h)
37(3) | (1) | 37(1)
39 | 37(1)(c) | 37(1)(c)
39(b) | (a)(ii) | 39(a)(ii)
40 | 37(1)(e) | 37(1)(e)
41(1) | 40(e) | 40(e)
42(1)(a) | 26 | 26
42(2) | (1)(b) | 42(1)(b)
43(3) | (2) | 43(2)
43(4) | (2) | 43(2)
43(5) | (2) | 43(2)
44(5) | (4) | 44(4)
44(6) | (1) | 44(1)
45(3) | (2) | 45(2)
46(1)(b) | (a) | 46(1)(a)
46(2)(a) | (1)(a) | 46(1)(a)
46(2)(a) | (b) | 46(1)(b)
46(2)(a) | (c) | 46(1)(c)
46(4) | (3) | 46(3)
47(6) | (7) | 47(7)
47(7) | (6) | 47(6)
47(7) | (6)(b) | 47(6)(b)
48(1) | (2) | 48(2)
48(1) | (3) | 48(3)
48(2) | (1) | 48(1)
48(3) | (1) | 48(1)
48(4) | (1) | 48(1)
48(5) | (4) | 48(4)
48(5)(a) | (1) | 48(1)
48(5)(b) | (1) | 48(1)
48(5)(c) | (1) | 48(1)
48(5)(d) | (1) | 48(1)
48(6) | (1) | 48(1)
48(7) | 49 | 49
48(7) | 51 | 51
48(7) | 52 | 52
49(1) | (2) | 49(2)
49(1)(a) | 48(1) | 48(1)
49(1)(b) | 48(1) | 48(1)
49(1)(c) | 48(1) | 48(1)
49(1)(d) | 48(1) | 48(1)
49(2) | (1) | 49(1)
49(3) | (1) | 49(1)
49(4) | (1) | 49(1)
49(4) | 48(4) | 48(4)
49(4) | (1) | 49(1)
51(3) | (2) | 51(2)
51(4) | (3) | 51(3)
51(5) | (2) | 51(2)
51(6) | (4) | 51(4)
51(6) | (5) | 51(5)
51(6)(a) | (2) | 51(2)
51(6)(a) | (4) | 51(4)
51(6)(b) | (2) | 51(2)
51(6)(b) | (4) | 51(4)
51(6)(c) | (2) | 51(2)
51(6)(c) | (4) | 51(4)
51(6)(d) | (2) | 51(2)
51(6)(d) | (4) | 51(4)
52(1)(a) | 51(2) | 51(2)
52(1)(a) | (4) | 51(4)
52(1)(b) | 51(2) | 51(2)
52(1)(b) | (4) | 51(4)
52(1)(c) | 51(2) | 51(2)
52(1)(c) | (4) | 51(4)
52(1)(d) | 51(2) | 51(2)
52(1)(d) | (4) | 51(4)
52(2) | (1) | 52(1)
52(3) | (1) | 52(1)
52(3)(a) | 51(4) | 51(4)
52(3)(a) | (5) | 51(5)
52(3)(a) | (1) | 52(1)
52(3)(b) | (1) | 52(1)
53(2) | (1) | 53(1)
53(3) | (2)(a) | 53(2)(a)
54(1)(c) | (b) | 54(1)(b)
54(2) | (1) | 54(1)
54(3) | (1) | 54(1)
54(4) | (1) | 54(1)
54(4) | (3) | 54(3)
54(5) | (4) | 54(4)
54(5) | 53 | 53
55(1) | (2) | 55(2)
55(2)(a)(i) | 12 | 12
55(2)(a)(ii) | 13 | 13
55(3) | (1) | 55(1)
56(1)(c) | 26 | 26
56(2) | (1) | 56(1)
56(3) | (1)(c) | 56(1)(c)
56(3) | (2) | 56(2)
56(4) | (3) | 56(3)
57(1) | (3) | 57(3)
57(2) | (3) | 57(3)
57(3) | (1) | 57(1)
57(3) | (2) | 57(2)
57(3)(a) | 14 | 14
57(3)(b)(i) | 14 | 14
57(3)(b)(ii)(B) | (A) | 57(3)(b)(ii)(A)
57(4) | (1) | 57(1)
57(4) | (2) | 57(2)
57(4)(c) | 54(1)(b) | 54(1)(b)
57(4)(c) | 56(2)(a) | 56(2)(a)
57(5) | (1) | 57(1)
57(5) | (2) | 57(2)
57(6) | (3) | 57(3)
57(6) | (4) | 57(4)
57(7) | (6) | 57(6)
57(7) | (5) | 57(5)
57(8) | (6) | 57(6)
57(9) | (6) | 57(6)
57(10) | (6) | 57(6)
57(11) | 58 | 58
57(11)(a) | 12 | 12
58 | 57(4) | 57(4)
58 | 57 | 57
58(d)(iii) | (ii) | 58(d)(ii)
59(1)(a)(i)(A) | 15 | 15
59(1)(a)(i)(A) | 17 | 17
59(1)(a)(i)(A) | 19 | 19
59(1)(a)(i)(A) | 27 | 27
59(1)(a)(i)(A) | 29 | 29
59(1)(a)(i)(B) | 22(2) | 22(2)
59(1)(a)(i)(B) | 30 | 30
59(1)(a)(i)(C) | 34(1) | 34(1)
59(1)(a)(ii)(A) | 14 | 14
59(1)(a)(ii)(A) | 15 | 15
59(1)(a)(ii)(A) | 19 | 19
59(1)(a)(ii)(A) | 29 | 29
59(1)(a)(ii)(B) | 22(1) | 22(1)
59(1)(a)(ii)(B) | (2) | 22(2)
59(2) | (1) | 59(1)
59(3) | (1) | 59(1)
60(1) | 43 | 43
60(1) | 48 | 48
60(1) | 65 | 65
60(1)(d) | (c) | 60(1)(c)
60(2) | 43 | 43
60(2) | 48 | 48
60(2) | 65 | 65
60(3) | (1) | 60(1)
60(3) | (2) | 60(2)
60(4) | (3) | 60(3)
60(5) | (1) | 60(1)
60(5) | (2) | 60(2)
60(5) | 59(1) | 59(1)
60(5) | 65(1) | 65(1)
61(2)(b) | (a) | 61(2)(a)
61(2)(c) | (1) | 61(1)
61(2)(d) | (a) | 61(2)(a)
61(3) | (2)(c) | 61(2)(c)
61(3) | (d) | 61(2)(d)
61(3) | (e) | 61(2)(e)
61(3) | (h) | 61(2)(h)
61(4) | (3)(b) | 61(3)(b)
61(5) | (2)(a) | 61(2)(a)
61(6) | (2)(e) | 61(2)(e)
61(6) | (f) | 61(2)(f)
61(7) | (2)(g) | 61(2)(g)
61(8) | (2)(g) | 61(2)(g)
63(2) | (1)(b) | 63(1)(b)
65(2) | (1) | 65(1)
65(3) | (1) | 65(1)
66(2) | (1) | 66(1)
66(5) | (4) | 66(4)
67(4) | (2) | 67(2)
67(4) | (3) | 67(3)
67(5) | (2) | 67(2)
67(5) | (3) | 67(3)
67(7) | 75 | 75
68(2) | (1) | 68(1)
69(1) | (2) | 69(2)
69(1) | 43(5) | 43(5)
69(1) | 57(10) | 57(10)
69(2) | 43(5) | 43(5)
69(2) | 57(10) | 57(10)
69(3) | 43(5) | 43(5)
69(3) | 57(10) | 57(10)
71(1) | (2) | 71(2)
71(1) | (5) | 71(5)
71(4) | (6) | 71(6)
71(5) | (6) | 71(6)
71(6) | (4) | 71(4)
71(6) | (5) | 71(5)
72(2) | (1) | 72(1)
72(2) | 60(1) | 60(1)
72(3)(a) | (1) | 72(1)
72(3)(a) | 60(1) | 60(1)
72(3)(a) | (2) | 60(2)
72(3)(b) | (1) | 72(1)
72(3)(b) | 60(1) | 60(1)
72(3)(b) | (2) | 60(2)
73(1) | (2) | 73(2)
73(1)(b) | 27(3) | 27(3)
73(1)(c) | 35 | 35
73(1)(c) | 45 | 45
73(1)(d) | 43 | 43
73(1)(d) | 57 | 57
73(3)(a) | 19(2)(b) | 19(2)(b)
73(3)(b) | 19(2)(c) | 19(2)(c)
73(3)(c) | 29(1)(b) | 29(1)(b)
73(3)(d) | 29(1)(d) | 29(1)(d)
75(2) | (1) | 75(1)
75(3) | 74 | 74
82(b) | 44(1) | 44(1)
85(1) | 76 | 76
85(1)(a) | 12 | 12
85(1)(a) | 76 | 76
85(1)(b) | 76 | 76
85(2) | 80 | 80
85(2) | (1) | 85(1)
85(2) | 80 | 80
85(3) | 74 | 74
85(3) | 76 | 76
85(3) | 74 | 74
85(3) | 76 | 76
85(4) | 76 | 76
85(5) | 2 | Part2
85(6) | (1) | 85(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Children and Young Persons Act 1993. -/
noncomputable def toChildrenAndYoungPersonsAct : Tree Ref := refs% "
2(1)(a) | 54(1)(b) | 54(1)(b)
2(1)(a) | 56(2)(a) | 56(2)(a)
2(1)(b) | 56(2)(a) | 56(2)(a)
2(1)(b) | 57 | 57
2(1)(b) | 3(3) | 3(3)
2(1)(c) | 3(3) | 3(3)
36(a) | 2 | Part2
37(1)(a) | 56(2)(a) | 56(2)(a)
37(1)(a) | 56(2)(a) | 56(2)(a)
37(1)(a) | 57 | 57
57(4)(c) | 56(2)(a) | 56(2)(a)
57(4)(c) | 57 | 57
57(11) | 2(1) | 2(1)
78 | 112 | 112
78 | (1) | 112(1)"

theorem toChildrenAndYoungPersonsAct_checked : Checked provisions ChildrenAndYoungPersonsAct.provisions toChildrenAndYoungPersonsAct .nil :=
  checked ChildrenAndYoungPersonsAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
36(d) | 320 | 320
36(b) | 16 | Chap16
60(5) | 177 | 177
67(6)(a) | 5 | Chap5
67(6)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Misuse of Drugs Act 1973. -/
noncomputable def toMisuseOfDrugsAct : Tree Ref := refs% "
37(1)(f) | 2 | 2"

theorem toMisuseOfDrugsAct_checked : Checked provisions MisuseOfDrugsAct.provisions toMisuseOfDrugsAct .nil :=
  checked MisuseOfDrugsAct.sorted (by decide +kernel)

/-- To Civil Law Act 1909. -/
noncomputable def toCivilLawAct : Tree Ref := refs% "
47(5) | 20 | 20
47(5) | 21 | 21
79 | 20(10) | 20(10)"

theorem toCivilLawAct_checked : Checked provisions CivilLawAct.provisions toCivilLawAct .nil :=
  checked CivilLawAct.sorted (by decide +kernel)

/-- To Legal Profession Act 1966. -/
noncomputable def toLegalProfessionAct : Tree Ref := refs% "
60(6) | 2(1) | 2(1)"

theorem toLegalProfessionAct_checked : Checked provisions LegalProfessionAct.provisions toLegalProfessionAct .nil :=
  checked LegalProfessionAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
63(1)(a) | 364 | 364
66(3) | 153 | 153
66(5)(a) | 153 | 153"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Family Justice Act 2014. -/
noncomputable def toFamilyJusticeAct : Tree Ref := refs% "
74(1) | 46(1) | 46(1)
80 | 2(1) | 2(1)
85(3) | 46 | 46"

theorem toFamilyJusticeAct_checked : Checked provisions FamilyJusticeAct.provisions toFamilyJusticeAct .nil :=
  checked FamilyJusticeAct.sorted (by decide +kernel)

/-- To Child Development Co-Savings Act 2001. -/
noncomputable def toChildDevelopmentCoSavingsAct : Tree Ref := refs% "
77 | 2(1) | 2(1)"

theorem toChildDevelopmentCoSavingsAct_checked : Checked provisions ChildDevelopmentCoSavingsAct.provisions toChildDevelopmentCoSavingsAct .nil :=
  checked ChildDevelopmentCoSavingsAct.sorted (by decide +kernel)

/-- To Mental Capacity Act 2008. -/
noncomputable def toMentalCapacityAct : Tree Ref := refs% "
81 | 26 | 26
81 | (d) | 26(d)"

theorem toMentalCapacityAct_checked : Checked provisions MentalCapacityAct.provisions toMentalCapacityAct .nil :=
  checked MentalCapacityAct.sorted (by decide +kernel)

/-- To Women’s Charter 1961. -/
noncomputable def toWomensCharter : Tree Ref := refs% "
83(a) | 141(2) | 141(2)
83(b) | 145(4) | 145(4)"

theorem toWomensCharter_checked : Checked provisions WomensCharter.provisions toWomensCharter .nil :=
  checked WomensCharter.sorted (by decide +kernel)

/-- To Work Injury Compensation Act 2019. -/
noncomputable def toWorkInjuryCompensationAct : Tree Ref := refs% "
84 | 2 | 2"

theorem toWorkInjuryCompensationAct_checked : Checked provisions WorkInjuryCompensationAct.provisions toWorkInjuryCompensationAct .nil :=
  checked WorkInjuryCompensationAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
85(8) | 16 | 16"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
44(3) | 11 | earlierLaw
44(4) | 11 | earlierLaw
44(4) | 12 | earlierLaw
48(7) | 3 | earlierLaw
82 | 14(1) | notHeld
85(3) | 10(1) | earlierLaw"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
78 | (1) | quotedText
80 | (b) | quotedText
82(b) | 12(1) | quotedText"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨995, 424, 0, 6, 3⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toChildrenAndYoungPersonsAct.size + toPenalCode.size + toMisuseOfDrugsAct.size + toCivilLawAct.size + toLegalProfessionAct.size + toCriminalProcedureCode.size + toFamilyJusticeAct.size + toChildDevelopmentCoSavingsAct.size + toMentalCapacityAct.size + toWomensCharter.size + toWorkInjuryCompensationAct.size + toInterpretationAct.size, 0, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toChildrenAndYoungPersonsAct_checked
#print axioms toPenalCode_checked
#print axioms toMisuseOfDrugsAct_checked
#print axioms toCivilLawAct_checked
#print axioms toLegalProfessionAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toFamilyJusticeAct_checked
#print axioms toChildDevelopmentCoSavingsAct_checked
#print axioms toMentalCapacityAct_checked
#print axioms toWomensCharter_checked
#print axioms toWorkInjuryCompensationAct_checked
#print axioms toInterpretationAct_checked

end Law.AdoptionOfChildrenAct2022
