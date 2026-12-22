import Law
import Tables.TownCouncilsAct
import Tables.EducationAct
import Tables.ParliamentaryElectionsAct
import Tables.CompaniesAct
import Tables.HousingAndDevelopmentAct
import Tables.CentralProvidentFundAct
import Tables.InterpretationAct
import Tables.LandTitlesAct
import Tables.RoadTrafficAct
import Tables.PenalCode
/-! Town Councils Act 1988. 2020 Revised Edition. 386 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.TownCouncilsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1) | 8 | 8
2(1) | 9(8) | 9(8)
2(1) | 53 | 53
2(1)(h) | 77(4) | 77(4)
2(1)(h) | 77 | 77
2(1)(b) | 51 | 51
2(1)(d) | 57 | 57
2(1)(d) | 62 | 62
2(1)(d) | (a) | 2(1)(a)
2(1)(d) | (b) | 2(1)(b)
2(1)(e) | 45 | 45
2(1)(k) | 22 | 22
2(1)(k) | 47 | 47
2(1)(k) | 3 | 3
2(1)(k) | 4 | 4
2(1)(k) | 47 | 47
2(3) | (2) | 2(2)
3(2) | (1) | 3(1)
3(3) | (1) | 3(1)
3(4) | (1) | 3(1)
3(4) | (5) | 3(5)
3(4) | (6) | 3(6)
3(4) | (7) | 3(7)
3(4)(g) | (5) | 3(5)
3(5) | (1) | 3(1)
3(6) | (5) | 3(5)
3(7) | (5) | 3(5)
3(7)(a) | 48 | 48
8(1)(b) | (2) | 8(2)
8(1)(b) | (3) | 8(3)
8(2) | (1)(b) | 8(1)(b)
8(3) | (1)(b) | 8(1)(b)
9(1) | (3) | 9(3)
9(2) | (4) | 9(4)
9(2) | (1) | 9(1)
9(2)(a) | 3(1) | 3(1)
9(2)(a) | 3(3) | 3(3)
9(2)(c) | 3 | 3
9(3) | (1)(b) | 9(1)(b)
9(3) | (2) | 9(2)
9(4) | (3) | 9(3)
9(4) | (2) | 9(2)
9(8) | (7) | 9(7)
9(9) | (7) | 9(7)
9(9)(b) | (7) | 9(7)
9(10)(a) | (9)(b) | 9(9)(b)
9(10)(b) | (11) | 9(11)
9(12) | 82 | 82
9(13) | (12) | 9(12)
12(3) | (2) | 12(2)
12(5) | 9 | 9
12(6) | (1) | 12(1)
12(6) | (2) | 12(2)
12(6) | 9(7) | 9(7)
13(1)(a) | 3(1) | 3(1)
13(1)(a) | 3(3) | 3(3)
13(1)(c) | 3 | 3
13(3) | (2) | 13(2)
13(4) | 82 | 82
14(1) | (2) | 14(2)
14(1) | (4) | 14(4)
14(1) | (5) | 14(5)
14(1) | (6) | 14(6)
14(1) | (8) | 14(8)
14(2) | 9(2) | 9(2)
14(2) | (4) | 9(4)
14(8)(b) | 52(1) | 52(1)
14(9) | (8)(f) | 14(8)(f)
14(10) | (1) | 14(1)
14(10) | (3) | 14(3)
14(10) | 82 | 82
15(2) | (1) | 15(1)
15(5) | (4) | 15(4)
15(5)(c)(ii) | (i) | 15(5)(c)(i)
15(6) | 16 | 16
15(7)(b) | (2) | 15(2)
16(2) | (1)(a) | 16(1)(a)
16(2) | (b) | 16(1)(b)
16(2) | (c) | 16(1)(c)
16(3) | (1) | 16(1)
16(4) | (1) | 16(1)
17(1) | (2) | 17(2)
19(2)(a) | 9(9) | 9(9)
19(2)(a) | 13(2) | 13(2)
19(2)(a) | 14(2) | 14(2)
19(3)(a) | (1)(a) | 19(1)(a)
19(3)(b)(iv) | (i) | 19(3)(b)(i)
19(3)(b)(iv) | (ii) | 19(3)(b)(ii)
19(3)(b)(iv) | (iii) | 19(3)(b)(iii)
19(3)(b)(iv) | (4) | 19(4)
19(4) | (3) | 19(3)
20(1) | 24 | 24
20(1) | 25 | 25
20(2) | (1) | 20(1)
21(1) | (2) | 21(2)
21(1) | (6) | 21(6)
21(1) | (7) | 21(7)
21(1) | 24 | 24
21(1) | 25 | 25
21(1)(d) | 82 | 82
21(2) | (1) | 21(1)
21(5) | (3) | 21(3)
21(6) | (1)(g) | 21(1)(g)
21(7) | (1)(d) | 21(1)(d)
21(7)(b) | 82 | 82
21(7)(b) | (1)(d) | 21(1)(d)
21(8) | (7) | 21(7)
21(9) | (8) | 21(8)
22(2) | (1) | 22(1)
22(2)(a) | 52(1) | 52(1)
22(3) | 82 | 82
22(5) | (4) | 22(4)
22(5)(a) | 52(1) | 52(1)
22(6) | 82 | 82
23(3) | (2) | 23(2)
24(2)(a) | (1)(b) | 24(1)(b)
24(2)(a) | (1)(a) | 24(1)(a)
24(2)(a) | (b) | 24(1)(b)
24(3) | (2) | 24(2)
24(4) | (3) | 24(3)
24(4) | (2) | 24(2)
24(6) | 25 | 25
24(7) | 21(3) | 21(3)
24(7) | (4) | 21(4)
25(2) | (1)(b) | 25(1)(b)
25(3) | (1) | 25(1)
25(4) | (1) | 25(1)
25(5) | (1) | 25(1)
25(6) | (1) | 25(1)
27(1)(a) | 23 | 23
27(1)(a) | 26 | 26
27(3) | (2) | 27(2)
27(4) | (1) | 27(1)
27(4) | (2) | 27(2)
28(2) | (1) | 28(1)
28(3)(a) | (1) | 28(1)
28(3)(b) | (1) | 28(1)
28(5) | (4) | 28(4)
28(9) | (1) | 28(1)
29 | 32 | 32
29 | 30 | 30
30(2) | (1) | 30(1)
30(3) | (1) | 30(1)
31(1) | 30 | 30
31(3)(a) | (2)(b) | 31(2)(b)
32(1) | 31(3)(b) | 31(3)(b)
32(2) | 31(2)(b) | 31(2)(b)
32(3) | (4) | 32(4)
32(3) | (2) | 32(2)
32(4) | (3) | 32(3)
32(5) | 33 | 33
32(5)(a) | (3) | 32(3)
33(1) | 32 | 32
34(1) | 32 | 32
34(1) | 33(1) | 33(1)
34(2) | (5) | 34(5)
34(3) | (1) | 34(1)
34(3) | (5) | 34(5)
34(4) | (1) | 34(1)
34(5) | (1) | 34(1)
34(6) | (7) | 34(7)
34(6) | (1) | 34(1)
34(6)(b) | (5) | 34(5)
34(7) | (5) | 34(5)
34(8) | (7) | 34(7)
34(9) | (5) | 34(5)
34(10) | (5) | 34(5)
34(11) | (1) | 34(1)
34(11) | (5) | 34(5)
34(11)(b) | (1) | 34(1)
35 | 34(5) | 34(5)
35(b) | 34(4) | 34(4)
35(c) | 34(4) | 34(4)
35(e)(ii) | 32 | 32
40(5) | (4) | 40(4)
42(2) | (1) | 42(1)
45(2) | (3) | 45(3)
45(2) | (4) | 45(4)
45(4)(a) | 52(1) | 52(1)
45(5) | 82 | 82
45(8) | (1) | 45(1)
47(3) | (1) | 47(1)
47(4) | (8)(a) | 47(8)(a)
47(5)(a)(ii) | 4A | Part4A
47(5)(b) | (a) | 47(5)(a)
47(6) | (4) | 47(4)
47(7)(a) | 53 | 53
47(7)(b) | 56 | 56
47(7)(b) | (4) | 47(4)
47(7)(b) | (5) | 47(5)
47(8)(a)(vi) | (12) | 47(12)
47(8)(b) | (5)(a) | 47(5)(a)
47(8)(b) | (b) | 47(5)(b)
47(8)(c)(iii) | (12) | 47(12)
47(9) | (8)(a) | 47(8)(a)
47(9) | (b) | 47(8)(b)
47(9) | (c) | 47(8)(c)
47(12) | (4) | 47(4)
47(12)(a) | (4) | 47(4)
47(12)(a) | (5) | 47(5)
47(12)(b) | (4) | 47(4)
47(12)(b) | (5) | 47(5)
47(13) | 3(1) | 3(1)
47(14) | (4) | 47(4)
47(14) | (5) | 47(5)
48(1)(b) | 47 | 47
48(1)(b) | (2) | 48(2)
48(2) | (1) | 48(1)
48(3) | (7) | 48(7)
48(4)(a) | 3 | 3
48(4)(a) | 4 | 4
48(4)(b) | (5) | 48(5)
48(4)(b) | (6) | 48(6)
48(4)(b) | (7) | 48(7)
48(5) | (7) | 48(7)
48(6) | (7) | 48(7)
48(9)(c) | 47(4) | 47(4)
48(9)(c) | 47(5) | 47(5)
49(1)(b) | 47(1) | 47(1)
49(1)(b) | (4) | 47(4)
49(1)(b) | (5) | 47(5)
51(6) | (1) | 51(1)
52(2) | (1) | 52(1)
52(10) | (9) | 52(9)
52(12) | (11) | 52(11)
52(13) | (11) | 52(11)
52(14) | (11) | 52(11)
52(15) | (11) | 52(11)
53(2) | (1) | 53(1)
53(3) | (1) | 53(1)
53(5) | (1) | 53(1)
53(7) | (6) | 53(6)
53(9) | 75(1) | 75(1)
53(12) | (11) | 53(11)
53(12) | 56 | 56
54(a) | 47(5)(a) | 47(5)(a)
54(a) | (8)(a) | 47(8)(a)
57(1)(i)(ii) | 47(4) | 47(4)
57(1)(i)(iii) | 47(5) | 47(5)
57(1)(j) | 48 | 48
58(1) | 82 | 82
58(3) | (2) | 58(2)
58(5)(e) | (a) | 58(5)(a)
58(5)(e) | (d) | 58(5)(d)
58(6) | (5) | 58(5)
58(6)(b) | (a) | 58(6)(a)
58(6)(e) | (a) | 58(6)(a)
58(6)(e) | (b) | 58(6)(b)
58(6)(e) | (c) | 58(6)(c)
58(6)(e) | (d) | 58(6)(d)
59(1)(b) | 58 | 58
59(2) | (1) | 59(1)
59(3) | (2) | 59(2)
60(2)(e) | (a) | 60(2)(a)
60(2)(e) | (d) | 60(2)(d)
60(4) | (2) | 60(2)
60(4) | (3) | 60(3)
60(5) | (3) | 60(3)
60(6) | (3) | 60(3)
60(9) | (3) | 60(3)
60(10) | (2) | 60(2)
60(10) | (3) | 60(3)
60(10) | (8) | 60(8)
60(10) | (9) | 60(9)
61(1) | 58 | 58
61(1) | 59 | 59
62(4) | 58 | 58
62(4) | 60 | 60
63(1) | 58(6) | 58(6)
63(1) | 60(3) | 60(3)
63(2)(a) | 58(6) | 58(6)
63(2)(a) | 60(3) | 60(3)
63(2)(b) | 58(6) | 58(6)
63(2)(b) | 60(3) | 60(3)
63(3) | 58(6) | 58(6)
63(3) | 60(3) | 60(3)
63(6) | (5) | 63(5)
64(4) | (1) | 64(1)
64(6) | (5) | 64(5)
65(1) | 64 | 64
65(2) | 64 | 64
65(2) | 6 | 6
65(4) | 64 | 64
65(5) | (3) | 65(3)
66(1) | 53 | 53
66(1) | 53(6) | 53(6)
66(2) | (1) | 66(1)
66(3) | (1) | 66(1)
66(4) | (5) | 66(5)
66(4) | (1) | 66(1)
66(5) | (4) | 66(4)
66(6) | (4) | 66(4)
66(7) | (4) | 66(4)
66(8) | (4) | 66(4)
66(8)(b) | (3) | 66(3)
66(8)(c) | (3) | 66(3)
66(8)(e)(ii) | 32 | 32
66(9) | (1) | 66(1)
66(10) | (1) | 66(1)
66(10)(b) | (4) | 66(4)
66(11) | (5) | 66(5)
68 | 72 | 72
69(2) | (1) | 69(1)
69(3) | (1) | 69(1)
69(4) | (3) | 69(3)
69(5) | (1) | 69(1)
69(5) | (3) | 69(3)
70(3) | (1) | 70(1)
70(4) | (3)(a) | 70(3)(a)
70(5) | (3)(a) | 70(3)(a)
71(1) | 24(4) | 24(4)
71(1) | 61(4) | 61(4)
71(3) | (2) | 71(2)
71(3)(a) | 21(8) | 21(8)
71(3)(a) | 25(6) | 25(6)
71(3)(a) | 47(9) | 47(9)
71(3)(a) | 52(15) | 52(15)
71(3)(b) | 57 | 57
71(3)(c) | 82 | 82
71(4) | (1) | 71(1)
71(4) | (2) | 71(2)
72(1) | 28(1) | 28(1)
72(2) | 82 | 82
72(3) | (1) | 72(1)
72(3) | (2) | 72(2)
75(2) | (1) | 75(1)
75(3) | (1) | 75(1)
77(1)(b) | 2(1) | 2(1)
77(2) | (4) | 77(4)
77(2) | (5) | 77(5)
77(4)(a) | (1)(a) | 77(1)(a)
77(4)(b) | (1)(b) | 77(1)(b)
77(4)(b)(i) | (1)(b)(i) | 77(1)(b)(i)
77(4)(b)(ii) | (1)(b)(ii) | 77(1)(b)(ii)
77(4)(b)(iii) | (1)(b)(iii) | 77(1)(b)(iii)
77(4)(b)(iv) | (1)(b)(iv) | 77(1)(b)(iv)
78(2) | 75 | 75
78(2) | 3 | 3
80(1)(b) | (a)(i) | 80(1)(a)(i)
80(2) | (1)(a) | 80(1)(a)
80(3) | (2) | 80(2)
81(4) | (5) | 81(5)
81(5)(a) | 80(1)(b) | 80(1)(b)
81(5)(b) | 80(1) | 80(1)
81(5)(b) | (3) | 80(3)
81(5)(c) | 80(1) | 80(1)
81(5)(c) | (3) | 80(3)
81(5)(d) | 80(1) | 80(1)
81(5)(d) | (3) | 80(3)
81(7)(b) | 53(6) | 53(6)
81(7)(c) | 34(6) | 34(6)
81(7)(c) | 66(4) | 66(4)
82(2) | (1) | 82(1)
82(2)(b) | 21(1)(d) | 21(1)(d)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Education Act 1957. -/
noncomputable def toEducationAct : Tree Ref := refs% "
2(1)(f) | 23 | 23"

theorem toEducationAct_checked : Checked provisions EducationAct.provisions toEducationAct .nil :=
  checked EducationAct.sorted (by decide +kernel)

/-- To Parliamentary Elections Act 1954. -/
noncomputable def toParliamentaryElectionsAct : Tree Ref := refs% "
2(4) | 51 | 51
3(2)(a) | 8 | 8
3(2)(a) | 20A(1) | 20A(1)
9(2)(b)(i) | 49(7E)(a) | 49(7E)(a)
9(2)(b)(i) | 49A(5) | 49A(5)
13(1)(b) | 49(7E)(a) | 49(7E)(a)
13(1)(b) | 49A(5) | 49A(5)
48(9)(c) | 24 | 24"

theorem toParliamentaryElectionsAct_checked : Checked provisions ParliamentaryElectionsAct.provisions toParliamentaryElectionsAct .nil :=
  checked ParliamentaryElectionsAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2(5)(c) | 81 | 81"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Housing and Development Act 1959. -/
noncomputable def toHousingAndDevelopmentAct : Tree Ref := refs% "
32(4) | 78(3) | 78(3)
35(d) | 82 | 82
35(f) | 78 | 78
47(8)(a)(iv) | 4A | Part4A
66(8)(d) | 82 | 82
66(8)(f) | 78 | 78
67 | 59 | 59
67 | 66 | 66
67 | 67 | 67"

theorem toHousingAndDevelopmentAct_checked : Checked provisions HousingAndDevelopmentAct.provisions toHousingAndDevelopmentAct .nil :=
  checked HousingAndDevelopmentAct.sorted (by decide +kernel)

/-- To Central Provident Fund Act 1953. -/
noncomputable def toCentralProvidentFundAct : Tree Ref := refs% "
34(4)(c) | 21 | 21
34(4)(c) | 21B | 21B
35(b) | 21 | 21
35(b) | 21B | 21B
66(3)(c) | 21 | 21
66(3)(c) | 21B | 21B
66(8)(b) | 21 | 21
66(8)(b) | 21B | 21B"

theorem toCentralProvidentFundAct_checked : Checked provisions CentralProvidentFundAct.provisions toCentralProvidentFundAct .nil :=
  checked CentralProvidentFundAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
55 | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Land Titles Act 1993. -/
noncomputable def toLandTitlesAct : Tree Ref := refs% "
66(9) | 80 | 80"

theorem toLandTitlesAct_checked : Checked provisions LandTitlesAct.provisions toLandTitlesAct .nil :=
  checked LandTitlesAct.sorted (by decide +kernel)

/-- To Road Traffic Act 1961. -/
noncomputable def toRoadTrafficAct : Tree Ref := refs% "
70(6)(c) | 28 | 28"

theorem toRoadTrafficAct_checked : Checked provisions RoadTrafficAct.provisions toRoadTrafficAct .nil :=
  checked RoadTrafficAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
71(5)(a) | 5 | Chap5
71(5)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

def counts : Counts := ⟨937, 386, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toEducationAct.size + toParliamentaryElectionsAct.size + toCompaniesAct.size + toHousingAndDevelopmentAct.size + toCentralProvidentFundAct.size + toInterpretationAct.size + toLandTitlesAct.size + toRoadTrafficAct.size + toPenalCode.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toEducationAct_checked
#print axioms toParliamentaryElectionsAct_checked
#print axioms toCompaniesAct_checked
#print axioms toHousingAndDevelopmentAct_checked
#print axioms toCentralProvidentFundAct_checked
#print axioms toInterpretationAct_checked
#print axioms toLandTitlesAct_checked
#print axioms toRoadTrafficAct_checked
#print axioms toPenalCode_checked

end Law.TownCouncilsAct
