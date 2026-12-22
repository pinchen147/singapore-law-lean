import Law
import Tables.SocialResidentialHomesAct2025
import Tables.ChildrenAndYoungPersonsAct
import Tables.DestitutePersonsAct
import Tables.PenalCode
import Tables.CompaniesAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.TownCouncilsAct
import Tables.RegistrationOfCriminalsAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.CriminalProcedureCode
import Tables.CentralProvidentFundAct
import Tables.ProbationOfOffendersAct
import Tables.EarlyChildhoodDevelopmentCentresAct
import Tables.InterpretationAct
/-! Social Residential Homes Act 2025. Act 14 of 2025. 839 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SocialResidentialHomesAct2025

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2 | 2
Sch1 | 60(1) | 60(1)
Sch1:1 | 2(1) | 2(1)
Sch2 | 32(1)(a)(iv) | 32(1)(a)(iv)
Sch2 | 35(1)(a)(iv) | 35(1)(a)(iv)
Sch2 | 60(1) | 60(1)
Sch3 | 67 | 67
Sch3:1 | 6 | 6
Sch3:2(1)(b) | 6 | 6
Sch3:2(1)(d) | 7 | 7
Sch3:2(1)(d) | (2) | Sch3:2(2)
Sch3:2(2) | (1)(d) | Sch3:2(1)(d)
Sch3:2(2)(a) | 8 | 8
Sch3:2(2)(b) | 8 | 8
Sch3:3(1) | 2(1) | Sch3:2(1)
Sch3:3(1)(b) | 7 | 7
Sch3:3(1)(b) | (2) | Sch3:3(2)
Sch3:3(2) | (1)(b) | Sch3:3(1)(b)
Sch3:3(2)(a) | 8 | 8
Sch3:3(2)(b) | 8 | 8
Sch3:3(2)(b)(ii) | (i) | Sch3:3(2)(b)(i)
Sch3:3(2)(b)(ii) | 20 | 20
Sch3:3(2)(b)(ii)(A) | 21 | 21
Sch3:3(2)(b)(ii)(B) | 21 | 21
Sch3:4(1) | 2(1) | Sch3:2(1)
Sch3:4(1)(b) | 7 | 7
Sch3:4(1)(b) | (2) | Sch3:4(2)
Sch3:4(2) | (1)(b) | Sch3:4(1)(b)
Sch3:4(2)(a) | 8 | 8
Sch3:4(2)(b) | 8 | 8
Sch3:4(2)(b)(ii) | (i) | Sch3:4(2)(b)(i)
Sch3:4(2)(b)(ii) | 20 | 20
Sch3:4(2)(b)(ii)(A) | 21 | 21
Sch3:4(2)(b)(ii)(B) | 21 | 21
Sch3:5(1) | 19(1) | 19(1)
Sch3:5(1)(a) | 2(1) | Sch3:2(1)
Sch3:5(1)(d) | 7 | 7
Sch3:5(1)(d) | (2) | Sch3:5(2)
Sch3:5(2) | (1)(d) | Sch3:5(1)(d)
Sch3:5(2)(a) | 8 | 8
Sch3:5(2)(b) | 8 | 8
Sch3:5(2)(b)(ii) | (i) | Sch3:5(2)(b)(i)
Sch3:5(2)(b)(ii) | 20 | 20
Sch3:5(2)(b)(ii) | (1) | Sch3:5(1)
Sch3:5(2)(b)(ii)(A) | 21 | 21
Sch3:5(2)(b)(ii)(B) | 21 | 21
Sch4 | 2(1) | 2(1)
Sch4 | 68 | 68
Sch4:1 | 6 | 6
Sch4:1(1)(b) | (2) | Sch4:1(2)
Sch4:1(2) | (1) | Sch4:1(1)
Sch4:1(2)(a)(i) | 14 | 14
Sch4:1(2)(a)(ii) | 15 | 15
Sch4:1(2)(a)(iii) | 30 | 30
Sch4:1(2)(b) | (a)(i) | Sch4:1(2)(a)(i)
Sch4:1(2)(b) | (ii) | Sch4:1(2)(a)(ii)
Sch4:1(2)(b) | (iii) | Sch4:1(2)(a)(iii)
Sch4:1(2)(b) | 7 | 7
Sch4:1(2)(b) | (3) | Sch4:1(3)
Sch4:1(3) | (2)(b) | Sch4:1(2)(b)
Sch4:1(3)(a) | 8 | 8
Sch4:1(3)(b) | 8 | 8
Sch4:2(1)(b) | 7 | 7
Sch4:2(2) | (1) | Sch4:2(1)
Sch4:2(2) | 2 | Part2
Sch4:3(a) | 1(1) | Sch4:1(1)
Sch4:3(b) | 13 | 13
Sch4:1(a) | 63 | 63
Sch4:1(a) | 63 | 63
Sch4:1(b) | 63 | 63
Sch4:1(b) | 25 | 25
Sch4:2(a) | 63 | 63
Sch4:2(b) | 63 | 63
Sch4:2(b) | 42 | 42
Sch4:3(1)(a) | 63 | 63
Sch4:3(1)(b) | 63 | 63
Sch4:3(2) | (3) | Sch4:3(3)
Sch4:3(2)(a) | 73 | 73
Sch4:3(2)(a) | 63 | 63
Sch4:3(2)(b) | (1) | Sch4:3(1)
Sch4:3(2)(b) | 63 | 63
Sch4:3(2)(c) | 30 | 30
Sch4:3(3)(a) | 73 | 73
Sch4:3(3)(a) | 63 | 63
Sch4:3(3)(b) | (1) | Sch4:3(1)
Sch4:3(3)(b) | 63 | 63
Sch4:3(3)(b) | 30(2) | 30(2)
Sch4:4(a) | 63 | 63
Sch4:4(b) | 63 | 63
Sch4:4(b) | 26 | 26
Sch4:5 | 63 | 63
Sch4:6(a) | 63 | 63
Sch4:7 | 1(3)(a) | Sch4:1(3)(a)
Sch4:7 | 2 | Sch4:Part2
Sch4:7 | 1(1) | Sch4:1(1)
Sch4:7 | 2 | Sch4:Part2
Sch4:1(1)(b) | 7 | 7
Sch4:1(1)(b) | (2) | Sch4:1(2)
Sch4:1(2) | (1)(b) | Sch4:1(1)(b)
Sch4:1(2)(a) | 8 | 8
Sch4:1(2)(b) | 8 | 8
Sch4:1(2)(b)(ii) | (i) | Sch4:1(2)(b)(i)
Sch4:1(2)(b)(ii) | 20 | 20
Sch4:1(2)(b)(ii)(A) | 21 | 21
Sch4:1(2)(b)(ii)(B) | 21 | 21
Sch4:2(1) | 1(1) | Sch4:1(1)
Sch4:2(1) | 2 | Sch4:Part2
Sch4:2(1)(b) | 7 | 7
Sch4:2(1)(b) | (2) | Sch4:2(2)
Sch4:2(2) | (1)(b) | Sch4:2(1)(b)
Sch4:2(2)(a) | 8 | 8
Sch4:2(2)(b) | 8 | 8
Sch4:2(2)(b)(ii) | (i) | Sch4:2(2)(b)(i)
Sch4:2(2)(b)(ii) | 20 | 20
Sch4:2(2)(b)(ii)(A) | 21 | 21
Sch4:2(2)(b)(ii)(B) | 21 | 21
Sch4:3(1) | 19(1) | 19(1)
Sch4:3(1)(a) | 1(1) | Sch4:1(1)
Sch4:3(1)(a) | 2 | Sch4:Part2
Sch4:3(1)(d) | 7 | 7
Sch4:3(1)(d) | (2) | Sch4:3(2)
Sch4:3(2) | (1)(d) | Sch4:3(1)(d)
Sch4:3(2)(a) | 8 | 8
Sch4:3(2)(b) | 8 | 8
Sch4:3(2)(b)(ii) | (i) | Sch4:3(2)(b)(i)
Sch4:3(2)(b)(ii) | 20 | 20
Sch4:3(2)(b)(ii) | (1) | Sch4:3(1)
Sch4:3(2)(b)(ii)(A) | 21 | 21
Sch4:3(2)(b)(ii)(B) | 21 | 21
Sch5 | 2(1) | 2(1)
Sch5 | 69 | 69
Sch5:1 | 6 | 6
Sch5:1(1)(b) | (2) | Sch5:1(2)
Sch5:1(2) | (1) | Sch5:1(1)
Sch5:1(2)(a)(i) | 14 | 14
Sch5:1(2)(a)(ii) | 15 | 15
Sch5:1(2)(a)(iii) | 30 | 30
Sch5:1(2)(b) | (a)(i) | Sch5:1(2)(a)(i)
Sch5:1(2)(b) | (ii) | Sch5:1(2)(a)(ii)
Sch5:1(2)(b) | (iii) | Sch5:1(2)(a)(iii)
Sch5:1(2)(b) | 7 | 7
Sch5:1(2)(b) | (3) | Sch5:1(3)
Sch5:1(3) | (2)(b) | Sch5:1(2)(b)
Sch5:1(3)(a) | 8 | 8
Sch5:1(3)(b) | 8 | 8
Sch5:2(1)(b) | 7 | 7
Sch5:2(2) | (1) | Sch5:2(1)
Sch5:2(2) | 2 | Part2
Sch5:3(a) | 1(1) | Sch5:1(1)
Sch5:3(b) | 13 | 13
Sch5:4(1)(a) | 66 | 66
Sch5:4(1)(a) | 66 | 66
Sch5:4(1)(b) | 66 | 66
Sch5:4(2) | (3) | Sch5:4(3)
Sch5:4(2)(a) | 66 | 66
Sch5:4(2)(b) | (1) | Sch5:4(1)
Sch5:4(2)(b) | 66 | 66
Sch5:4(2)(c) | 30 | 30
Sch5:4(3)(a) | 66 | 66
Sch5:4(3)(b) | (1) | Sch5:4(1)
Sch5:4(3)(b) | 66 | 66
Sch5:4(3)(b) | 30(2) | 30(2)
Sch5:5(a) | 66 | 66
Sch5:5(b) | 66 | 66
Sch5:5(b) | 25 | 25
Sch5:6(a) | 66 | 66
Sch5:6(b) | 66 | 66
Sch5:6(b) | 42 | 42
Sch5:7 | 66 | 66
Sch5:8(a) | 66 | 66
Sch5:8(b) | 66 | 66
Sch5:9 | 1(3)(a) | Sch5:1(3)(a)
Sch5:9 | 1(1) | Sch5:1(1)
Sch5:10(1)(b) | 7 | 7
Sch5:10(1)(b) | (2) | Sch5:10(2)
Sch5:10(2) | (1)(b) | Sch5:10(1)(b)
Sch5:10(2)(a) | 8 | 8
Sch5:10(2)(b) | 8 | 8
Sch5:10(2)(b)(ii) | (i) | Sch5:10(2)(b)(i)
Sch5:10(2)(b)(ii) | 20 | 20
Sch5:10(2)(b)(ii)(A) | 21 | 21
Sch5:10(2)(b)(ii)(B) | 21 | 21
Sch5:11(1) | 1(1) | Sch5:1(1)
Sch5:11(1)(b) | 7 | 7
Sch5:11(1)(b) | (2) | Sch5:11(2)
Sch5:11(2) | (1)(b) | Sch5:11(1)(b)
Sch5:11(2)(a) | 8 | 8
Sch5:11(2)(b) | 8 | 8
Sch5:11(2)(b)(ii) | (i) | Sch5:11(2)(b)(i)
Sch5:11(2)(b)(ii) | 20 | 20
Sch5:11(2)(b)(ii)(A) | 21 | 21
Sch5:11(2)(b)(ii)(B) | 21 | 21
Sch5:12(1) | 19(1) | 19(1)
Sch5:12(1)(a) | 1(1) | Sch5:1(1)
Sch5:12(1)(d) | 7 | 7
Sch5:12(1)(d) | (2) | Sch5:12(2)
Sch5:12(2) | (1)(d) | Sch5:12(1)(d)
Sch5:12(2)(a) | 8 | 8
Sch5:12(2)(b) | 8 | 8
Sch5:12(2)(b)(ii) | (i) | Sch5:12(2)(b)(i)
Sch5:12(2)(b)(ii) | 20 | 20
Sch5:12(2)(b)(ii) | (1) | Sch5:12(1)
Sch5:12(2)(b)(ii)(A) | 21 | 21
Sch5:12(2)(b)(ii)(B) | 21 | 21
Sch5:1(1)(b) | 6 | 6
Sch5:1(1)(d) | 7 | 7
Sch5:1(1)(d) | (2) | Sch5:1(2)
Sch5:1(2) | (1)(d) | Sch5:1(1)(d)
Sch5:1(2)(a) | 8 | 8
Sch5:1(2)(b) | 8 | 8
Sch5:2(1) | 1(1) | Sch5:1(1)
Sch5:2(1)(b) | 7 | 7
Sch5:2(1)(b) | (2) | Sch5:2(2)
Sch5:2(2) | (1)(b) | Sch5:2(1)(b)
Sch5:2(2)(a) | 8 | 8
Sch5:2(2)(b) | 8 | 8
Sch5:2(2)(b)(ii) | (i) | Sch5:2(2)(b)(i)
Sch5:2(2)(b)(ii) | 20 | 20
Sch5:2(2)(b)(ii)(A) | 21 | 21
Sch5:2(2)(b)(ii)(B) | 21 | 21
Sch5:3(1) | 1(1) | Sch5:1(1)
Sch5:3(1)(b) | 7 | 7
Sch5:3(1)(b) | (2) | Sch5:3(2)
Sch5:3(2) | (1)(b) | Sch5:3(1)(b)
Sch5:3(2)(a) | 8 | 8
Sch5:3(2)(b) | 8 | 8
Sch5:3(2)(b)(ii) | (i) | Sch5:3(2)(b)(i)
Sch5:3(2)(b)(ii) | 20 | 20
Sch5:3(2)(b)(ii)(A) | 21 | 21
Sch5:3(2)(b)(ii)(B) | 21 | 21
Sch5:4(1) | 19(1) | 19(1)
Sch5:4(1)(a) | 1(1) | Sch5:1(1)
Sch5:4(1)(d) | 7 | 7
Sch5:4(1)(d) | (2) | Sch5:4(2)
Sch5:4(2) | (1)(d) | Sch5:4(1)(d)
Sch5:4(2)(a) | 8 | 8
Sch5:4(2)(b) | 8 | 8
Sch5:4(2)(b)(ii) | (i) | Sch5:4(2)(b)(i)
Sch5:4(2)(b)(ii) | 20 | 20
Sch5:4(2)(b)(ii) | (1) | Sch5:4(1)
Sch5:4(2)(b)(ii)(A) | 21 | 21
Sch5:4(2)(b)(ii)(B) | 21 | 21
Sch6 | 70 | 70
Sch6:1 | 6 | 6
Sch6:2(1)(b) | 6 | 6
Sch6:2(1)(d) | 7 | 7
Sch6:2(1)(d) | (2) | Sch6:2(2)
Sch6:2(2) | (1)(d) | Sch6:2(1)(d)
Sch6:2(2)(a) | 8 | 8
Sch6:2(2)(b) | 8 | 8
Sch6:3(1) | 2(1) | Sch6:2(1)
Sch6:3(1)(b) | 7 | 7
Sch6:3(1)(b) | (2) | Sch6:3(2)
Sch6:3(2) | (1)(b) | Sch6:3(1)(b)
Sch6:3(2)(a) | 8 | 8
Sch6:3(2)(b) | 8 | 8
Sch6:3(2)(b)(ii) | (i) | Sch6:3(2)(b)(i)
Sch6:3(2)(b)(ii) | 20 | 20
Sch6:3(2)(b)(ii)(A) | 21 | 21
Sch6:3(2)(b)(ii)(B) | 21 | 21
Sch6:4(1) | 2(1) | Sch6:2(1)
Sch6:4(1)(b) | 7 | 7
Sch6:4(1)(b) | (2) | Sch6:4(2)
Sch6:4(2) | (1)(b) | Sch6:4(1)(b)
Sch6:4(2)(a) | 8 | 8
Sch6:4(2)(b) | 8 | 8
Sch6:4(2)(b)(ii) | (i) | Sch6:4(2)(b)(i)
Sch6:4(2)(b)(ii) | 20 | 20
Sch6:4(2)(b)(ii)(A) | 21 | 21
Sch6:4(2)(b)(ii)(B) | 21 | 21
Sch6:5(1) | 19(1) | 19(1)
Sch6:5(1)(a) | 2(1) | Sch6:2(1)
Sch6:5(1)(d) | 7 | 7
Sch6:5(1)(d) | (2) | Sch6:5(2)
Sch6:5(2) | (1)(d) | Sch6:5(1)(d)
Sch6:5(2)(a) | 8 | 8
Sch6:5(2)(b) | 8 | 8
Sch6:5(2)(b)(ii) | (i) | Sch6:5(2)(b)(i)
Sch6:5(2)(b)(ii) | 20 | 20
Sch6:5(2)(b)(ii) | (1) | Sch6:5(1)
Sch6:5(2)(b)(ii)(A) | 21 | 21
Sch6:5(2)(b)(ii)(B) | 21 | 21
2(1)(c)(ii) | 21 | 21
2(1)(c)(ii) | 51 | 51
2(1)(c) | 24 | 24
2(1)(c) | 52 | 52
2(1)(b) | Fourth | Sch4
2(1)(b) | Fifth | Sch5
2(1)(d) | First | Sch1
2(1)(d) | 21 | 21
2(1)(b) | 61 | 61
2(1)(a) | 1 | Part7Div1
2(1)(a) | 7 | Part7
2(1)(b) | 2 | Part7Div2
2(1)(b) | 7 | Part7
2(1)(b) | 21 | 21
2(1)(b) | 38(1) | 38(1)
2(1)(c) | 27(4) | 27(4)
2(2)(b) | (a) | 2(2)(a)
2(4)(a) | 30(2)(b) | 30(2)(b)
2(4)(a) | 32(2)(a)(i) | 32(2)(a)(i)
2(4)(b) | 21 | 21
2(4)(b)(iii)(B) | 33(2)(b) | 33(2)(b)
2(4)(b)(iii)(B) | 35(2)(a) | 35(2)(a)
3(1)(a) | 8(2)(a) | 8(2)(a)
3(1)(a) | 13(3) | 13(3)
3(1)(a) | 15(5) | 15(5)
3(1)(a) | 30(1)(d) | 30(1)(d)
3(1)(b)(iii) | 8(2)(a) | 8(2)(a)
3(1)(b)(iii) | 13(3) | 13(3)
3(1)(b)(iii) | 15(5) | 15(5)
3(1)(b)(iii) | 30(1)(d) | 30(1)(d)
3(1)(c) | 21(2) | 21(2)
3(1)(c) | 33(1)(f) | 33(1)(f)
3(1)(d) | 21(2) | 21(2)
3(1)(d) | 33(1)(f) | 33(1)(f)
3(1)(e) | 19(1) | 19(1)
3(1)(e) | 21(2) | 21(2)
3(1)(e) | 33(1)(f) | 33(1)(f)
3(2) | (1) | 3(1)
3(2) | (1)(a) | 3(1)(a)
3(2) | (e) | 3(1)(e)
3(3) | (1) | 3(1)
3(5) | (1) | 3(1)
3(6) | 13 | 13
3(6) | 15(5) | 15(5)
6(1)(c) | 26(3) | 26(3)
6(2) | (1) | 6(1)
6(3) | (2) | 6(2)
6(3)(a) | (2) | 6(2)
7(4)(b) | (5) | 7(5)
7(5) | 3(3) | 3(3)
8(1) | 7 | 7
8(3) | (2) | 8(2)
8(4) | (1) | 8(1)
8(4) | 11(2) | 11(2)
8(4) | (3) | 11(3)
8(4) | (4) | 11(4)
9(a) | 30(2)(b) | 30(2)(b)
9(a) | 32(2)(a)(i) | 32(2)(a)(i)
9(b)(i) | 14 | 14
9(b)(ii) | 15 | 15
9(b)(iii) | 15(6) | 15(6)
9(b)(iii) | 30(1) | 30(1)
10(2)(g)(iii) | 24 | 24
10(2)(g)(iv) | 25 | 25
10(2)(g)(iv) | 26 | 26
10(3) | (2) | 10(2)
11(2) | (5) | 11(5)
11(3) | (2)(b) | 11(2)(b)
11(4)(a) | (3)(a) | 11(3)(a)
11(4)(b) | (3)(b) | 11(3)(b)
11(4)(c) | (2)(b) | 11(2)(b)
11(4)(c) | (2) | 11(2)
11(4)(c) | (3)(b) | 11(3)(b)
11(5) | (2) | 11(2)
12(1) | 10 | 10
12(3) | (2) | 12(2)
12(4)(a) | (5) | 12(5)
12(5) | (4)(a) | 12(4)(a)
12(5) | 11(2) | 11(2)
12(5) | (3) | 11(3)
12(5) | (4) | 11(4)
13(2) | (1) | 13(1)
13(3) | 8(2) | 8(2)
13(3)(a) | (4) | 13(4)
13(3)(a) | (1) | 13(1)
13(4) | (1) | 13(1)
13(4) | 11(2) | 11(2)
13(4) | (3) | 11(3)
13(4) | (4) | 11(4)
13(5)(c) | (4) | 13(4)
14(2) | (1) | 14(1)
15(1) | 30(1) | 30(1)
15(2)(a) | (4) | 15(4)
15(2)(b) | (6) | 15(6)
15(2)(b) | 30(1) | 30(1)
15(5) | (3) | 15(3)
15(5) | 8(2) | 8(2)
15(6) | (5) | 15(5)
15(7) | (6) | 15(6)
17(1) | (3) | 17(3)
17(1) | (4) | 17(4)
17(2) | 21 | 21
17(3) | 33(1) | 33(1)
17(3) | 21 | 21
17(3) | 21 | 21
17(4) | 33(2)(b)(i) | 33(2)(b)(i)
17(4) | 35(1) | 35(1)
17(4) | 21 | 21
17(4) | 21 | 21
17(5) | (2) | 17(2)
17(5) | (3) | 17(3)
17(5) | (4) | 17(4)
18(1) | (4) | 18(4)
18(1) | (5) | 18(5)
18(3) | 21 | 21
18(4) | 33(1) | 33(1)
18(4) | 21 | 21
18(4) | 21 | 21
18(5) | 33(2)(b)(ii) | 33(2)(b)(ii)
18(5) | 35(1) | 35(1)
18(5) | 21 | 21
18(5) | 21 | 21
18(6) | (3) | 18(3)
18(6) | (4) | 18(4)
18(6) | (5) | 18(5)
19(1)(b) | 21 | 21
19(2) | 33(1) | 33(1)
19(2) | 21 | 21
19(3) | 33(2)(b)(iii) | 33(2)(b)(iii)
19(3) | 35(1) | 35(1)
19(3) | 21 | 21
19(5) | (1) | 19(1)
19(5) | (2) | 19(2)
19(5) | (3) | 19(3)
20(4) | (1) | 20(1)
20(4) | (2) | 20(2)
20(4) | (3) | 20(3)
20(5) | (1) | 20(1)
20(5) | (2) | 20(2)
20(5) | (3) | 20(3)
21(1) | 20 | 20
22(1) | 21 | 21
22(3) | 21 | 21
23(2) | (5) | 23(5)
23(3) | (2)(b) | 23(2)(b)
23(4)(a) | (3)(a) | 23(3)(a)
23(4)(b) | (3)(b) | 23(3)(b)
23(4)(c) | (2)(b) | 23(2)(b)
23(4)(c) | (2) | 23(2)
23(4)(c) | (3)(b) | 23(3)(b)
23(5) | (2) | 23(2)
24(1)(c) | (a) | 24(1)(a)
24(1)(c) | (b) | 24(1)(b)
24(1)(c) | (2) | 24(2)
24(2) | (1) | 24(1)
24(5) | (1) | 24(1)
24(5)(b) | (a) | 24(5)(a)
24(6) | (5) | 24(5)
24(8) | (9) | 24(9)
25(2) | (3) | 25(3)
25(2) | (1) | 25(1)
25(2)(b) | (9) | 25(9)
25(3) | (1) | 25(1)
25(3)(a)(ii) | 10 | 10
25(3)(a)(ii) | 22 | 22
25(3)(a)(iii) | 24 | 24
25(3)(a)(iv) | 11(4) | 11(4)
25(3)(a)(iv) | 23(4) | 23(4)
25(3)(a)(iv) | 26(3) | 26(3)
25(3)(a)(iv) | 27(4)(e) | 27(4)(e)
25(3)(b)(ii) | 22 | 22
25(3)(b)(iii) | 23(4) | 23(4)
25(3)(b)(iii) | 26(3) | 26(3)
25(4) | (1)(a) | 25(1)(a)
25(5) | (1) | 25(1)
25(5) | (8) | 25(8)
25(6)(a) | (5) | 25(5)
25(6)(b) | (5)(b) | 25(5)(b)
25(7) | (6) | 25(6)
25(8) | (5) | 25(5)
25(8) | (1) | 25(1)
25(9) | (1) | 25(1)
25(9)(a) | (7) | 25(7)
25(9)(b) | (8) | 25(8)
25(11) | (1) | 25(1)
26(1)(a) | 7(3) | 7(3)
26(1)(b) | 13 | 13
26(1)(c) | 14 | 14
26(1)(d) | 15(6) | 15(6)
26(1)(d) | 30(1) | 30(1)
26(1)(d) | 15(4) | 15(4)
26(1)(e) | 15 | 15
26(1)(f) | 25 | 25
26(1)(g) | 30 | 30
26(3)(c) | (1) | 26(1)
26(4) | (3) | 26(3)
26(4)(a) | (3)(b) | 26(3)(b)
26(4)(a) | (3)(c) | 26(3)(c)
26(4)(a)(ii) | (2) | 26(2)
26(5) | (3) | 26(3)
26(6) | (3) | 26(3)
26(7)(a) | (3) | 26(3)
26(7)(b) | (3) | 26(3)
27(2) | (1) | 27(1)
27(2) | (3) | 27(3)
27(4)(b)(ii) | (a) | 27(4)(a)
27(4)(d) | (a)(iii) | 27(4)(a)(iii)
27(4)(d) | (iv) | 27(4)(a)(iv)
27(4)(d) | (c) | 27(4)(c)
27(4)(d)(i) | (a)(iii) | 27(4)(a)(iii)
27(4)(d)(i) | (iv) | 27(4)(a)(iv)
27(4)(e)(ii) | (a)(v) | 27(4)(a)(v)
27(5) | (1) | 27(1)
27(5) | (3) | 27(3)
27(7) | (8) | 27(8)
27(7) | (9) | 27(9)
27(8) | (4)(a)(iii) | 27(4)(a)(iii)
27(9) | (4)(a)(iv) | 27(4)(a)(iv)
27(10) | (7) | 27(7)
27(10) | (8) | 27(8)
27(10) | (9) | 27(9)
30(1) | 31 | 31
30(1)(a)(iv) | 32 | 32
30(1)(d) | 8(2) | 8(2)
30(2) | (1) | 30(1)
30(2)(c) | 11(2) | 11(2)
30(2)(c) | (3) | 11(3)
30(2)(c) | (4) | 11(4)
30(4) | (1)(g)(iii) | 30(1)(g)(iii)
30(4)(c) | (a) | 30(4)(a)
30(4)(c) | (b) | 30(4)(b)
31(1) | 30(1) | 30(1)
31(1) | (2) | 30(2)
31(1)(a) | 30 | 30
31(1)(b) | 30(1) | 30(1)
31(1)(b) | (2) | 30(2)
31(2) | 30(1) | 30(1)
31(2)(a) | (1) | 31(1)
31(2)(b) | (1)(c) | 31(1)(c)
31(3) | (2) | 31(2)
31(4) | 10 | Part10
31(4) | 30(1) | 30(1)
31(4) | 30(2) | 30(2)
31(4) | (3) | 31(3)
31(5) | 30 | 30
32(1) | 31 | 31
32(1)(a)(iv) | Second | Sch2
32(1)(b)(v) | 31 | 31
32(1)(b)(v) | (i) | 32(1)(b)(i)
32(1)(b)(v) | (ii) | 32(1)(b)(ii)
32(1)(b)(v) | (iii) | 32(1)(b)(iii)
32(1)(b)(v) | (iv) | 32(1)(b)(iv)
32(2) | (1) | 32(1)
32(2)(a)(ii) | (1)(b) | 32(1)(b)
32(3) | (1) | 32(1)
32(3) | (5) | 32(5)
32(4) | (1) | 32(1)
32(5)(a) | (4) | 32(4)
32(5)(b) | (4)(b) | 32(4)(b)
32(6) | (5) | 32(5)
32(7) | 21 | 21
33(1) | 34 | 34
33(1) | 21 | 21
33(1)(d)(iii) | 35 | 35
33(1)(f)(i) | (a) | 33(1)(a)
33(1)(f)(ii) | (b) | 33(1)(b)
33(1)(f)(iii) | (c) | 33(1)(c)
33(2)(b)(iii) | (1)(c) | 33(1)(c)
34(1) | 33(1) | 33(1)
34(1) | (2) | 33(2)
34(1)(a) | 33 | 33
34(1)(b) | 33(1) | 33(1)
34(1)(b) | (2) | 33(2)
34(2) | 33(1) | 33(1)
34(2)(a) | (1) | 34(1)
34(2)(b) | (1)(c) | 34(1)(c)
34(3) | (2) | 34(2)
34(4) | 10 | Part10
34(4)(a) | 33(1) | 33(1)
34(4)(a) | 21 | 21
34(4)(b) | 33(2) | 33(2)
34(4)(b) | (3) | 34(3)
34(5) | 21 | 21
35(1) | 34 | 34
35(1) | 21 | 21
35(1)(a)(iv) | Second | Sch2
35(1)(b) | 21 | 21
35(1)(b)(iv) | 34 | 34
35(1)(b)(iv) | (i) | 35(1)(b)(i)
35(1)(b)(iv) | (ii) | 35(1)(b)(ii)
35(1)(b)(iv) | (iii) | 35(1)(b)(iii)
35(2) | (1) | 35(1)
35(2)(a) | 21 | 21
35(3) | (1) | 35(1)
35(3) | (5) | 35(5)
35(4) | (1) | 35(1)
35(5)(a) | (4) | 35(4)
35(5)(b) | (4)(b) | 35(4)(b)
35(6) | (5) | 35(5)
36(1) | (4) | 36(4)
36(3) | (1) | 36(1)
36(5) | (4) | 36(4)
37(3) | (2) | 37(2)
37(3)(b) | (4) | 37(4)
37(4) | (3)(b) | 37(3)(b)
37(5) | (4) | 37(4)
37(6) | (3) | 37(3)
37(7)(a) | (4) | 37(4)
37(8) | (3)(d) | 37(3)(d)
37(9) | (7) | 37(7)
38(2) | (1) | 38(1)
38(3) | (2)(b) | 38(2)(b)
38(4) | (1) | 38(1)
38(5) | (4) | 38(4)
38(5)(a) | (1) | 38(1)
38(5)(b) | (1) | 38(1)
38(5)(c) | (1) | 38(1)
38(5)(d) | (1) | 38(1)
39(1)(a) | 38(1) | 38(1)
39(1)(b) | 38(1) | 38(1)
39(1)(c) | 38(1) | 38(1)
39(1)(d) | 38(1) | 38(1)
39(2) | (1) | 39(1)
39(3) | (1) | 39(1)
39(3)(a) | 38(4) | 38(4)
39(3)(a) | (1) | 39(1)
39(3)(b) | (1) | 39(1)
40(1)(b) | 7 | Part7
40(2) | 52(2) | 52(2)
40(2) | (7) | 52(7)
40(2) | 52 | 52
41(2) | (1) | 41(1)
41(2)(i) | 40(1) | 40(1)
41(3) | (1) | 41(1)
41(3) | (2) | 41(2)
41(4) | (3)(b) | 41(3)(b)
41(4) | (2) | 41(2)
41(4) | 40(1) | 40(1)
41(5) | (2) | 41(2)
41(6) | (5)(b) | 41(5)(b)
41(7) | (2)(g) | 41(2)(g)
41(8) | (2)(i) | 41(2)(i)
42(1)(f) | 41 | 41
42(2) | (1) | 42(1)
42(2)(a) | 40(1) | 40(1)
42(3) | (1) | 42(1)
42(3) | (2) | 42(2)
42(4) | (2) | 42(2)
42(5)(a) | (2) | 42(2)
42(5)(b) | (2) | 42(2)
42(6) | (4) | 42(4)
42(7) | (4) | 42(4)
43(1) | 40(1) | 40(1)
43(2) | (1)(d) | 43(1)(d)
43(3) | (1) | 43(1)
43(4) | (1) | 43(1)
43(5) | (1) | 43(1)
44(2) | 40 | 40
46(2) | (1) | 46(1)
46(5) | (4) | 46(4)
48(a) | 8 | 8
48(b) | 10 | 10
48(c) | 11 | 11
48(d) | 12 | 12
48(e) | 13 | 13
48(f) | 21 | 21
48(f) | 21 | 21
48(g) | 22 | 22
48(g) | 21 | 21
48(h) | 23 | 23
48(h) | 21 | 21
48(i) | 24 | 24
48(j) | 25 | 25
48(j) | 26 | 26
48(k) | 30(1) | 30(1)
48(l) | 30(2) | 30(2)
48(m) | 32 | 32
48(n) | 33(1) | 33(1)
48(n) | 21 | 21
48(o) | 33(2) | 33(2)
48(o) | 21 | 21
48(p) | 35 | 35
48(p) | 21 | 21
48(a) | (a) | 48(a)
48(b) | (b) | 48(b)
48(b) | (c) | 48(c)
48(b) | (d) | 48(d)
48(b) | (i) | 48(i)
48(c) | 13 | 13
48(c) | (e) | 48(e)
48(d) | 21 | 21
48(d) | (f) | 48(f)
48(e) | 21 | 21
48(e) | (g) | 48(g)
48(e) | (h) | 48(h)
48(f) | 25 | 25
48(f) | 26 | 26
48(f) | (j) | 48(j)
48(g) | (k) | 48(k)
48(g) | (l) | 48(l)
48(g) | (m) | 48(m)
48(h) | 21 | 21
48(h) | (n) | 48(n)
48(h) | (o) | 48(o)
48(h) | (p) | 48(p)
48(h) | 12(1) | 12(1)
48(h) | 21 | 21
48(h) | 21 | 21
49(3) | (2) | 49(2)
49(6) | (4) | 49(4)
50(1) | 49 | 49
50(2) | 49 | 49
50(2) | (1) | 50(1)
51(3) | (2) | 51(2)
52(2) | 42 | 42
52(4) | (3) | 52(3)
52(5)(a) | 42 | 42
52(6) | (5) | 52(5)
52(8)(a) | (3) | 52(3)
52(8)(b) | (5) | 52(5)
52(9) | (5) | 52(5)
52(11) | (1) | 52(1)
53(2) | (1) | 53(1)
53(3)(a) | (1) | 53(1)
53(3)(b) | (1) | 53(1)
55(3) | (2) | 55(2)
55(5) | (2) | 55(2)
56(3) | (2) | 56(2)
56(5) | (2) | 56(2)
56(6)(b) | 55(6) | 55(6)
56(6)(b) | (2) | 56(2)
56(6)(b) | 55(6) | 55(6)
60(1) | First | Sch1
60(1) | Second | Sch2
60(2) | (1) | 60(1)
60(3) | (1) | 60(1)
61(3) | (2)(l) | 61(2)(l)
63(c) | First | Sch1
63(d) | 2(1) | 2(1)
64(a) | 2(1) | 2(1)
64(a) | 2(1) | 2(1)
67 | Third | Sch3
67 | First | Sch1
67 | 6 | 6
68 | Fourth | Sch4
68 | First | Sch1
68 | 6 | 6
69 | Fifth | Sch5
69 | First | Sch1
69 | 6 | 6
70 | Sixth | Sch6
70 | First | Sch1
70 | 6 | 6"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
Sch4:3(2)(a) | 73 | 73 | old law on purpose
Sch4:3(3)(a) | 73 | 73 | old law on purpose"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Children and Young Persons Act 1993. -/
noncomputable def toChildrenAndYoungPersonsAct : Tree Ref := refs% "
Sch1:2(b) | 2(1) | 2(1)
63(b) | 2(1) | 2(1)
63(c) | 2(1) | 2(1)
63(d) | 2(1) | 2(1)
63(e) | 3A | Part3A
63(f) | 62 | 62
63(f) | 66 | 66
63(f) | 69 | 69
63(f) | 78 | 78
63(g) | 67 | 67
63(h) | 67 | 67
63(h) | (1) | 67(1)
63(i) | 68(3) | 68(3)
63(j) | 68(3)(a) | 68(3)(a)
63(k) | 68(3)(a) | 68(3)(a)
63(l) | 68(3)(b) | 68(3)(b)
63(m) | 68 | 68
63(m) | (3) | 68(3)
63(n) | 68(4) | 68(4)
63(o) | 94(1) | 94(1)
63(p) | 94(2)(a) | 94(2)(a)
63(p) | (b) | 94(2)(b)
63(q) | 94(3)(a) | 94(3)(a)
63(q) | (4) | 94(4)"

theorem toChildrenAndYoungPersonsAct_checked : Checked provisions ChildrenAndYoungPersonsAct.provisions toChildrenAndYoungPersonsAct .nil :=
  checked ChildrenAndYoungPersonsAct.sorted (by decide +kernel)

/-- To Destitute Persons Act 1989. -/
noncomputable def toDestitutePersonsAct : Tree Ref := refs% "
Sch1:2(b) | 2(1) | 2(1)
64(a) | 2(1) | 2(1)
64(b) | 2(1) | 2(1)
64(c) | 3(2) | 3(2)
64(c) | (4) | 3(4)
64(c) | 7(2) | 7(2)
64(d) | 7 | 7
64(d) | (2) | 7(2)
64(d) | (3) | 7(3)
64(e) | 8 | 8
64(f) | 9 | 9
64(f) | (a) | 9(a)
64(g) | 16(b) | 16(b)
64(h) | 16(b) | 16(b)
64(h) | 5 | 5
64(i) | 16(c) | 16(c)"

theorem toDestitutePersonsAct_checked : Checked provisions DestitutePersonsAct.provisions toDestitutePersonsAct .nil :=
  checked DestitutePersonsAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
Sch2:1 | 334 | 334
Sch2:1 | 357 | 357
Sch2:1 | 358 | 358
Sch2:1 | 377BA | 377BA
Sch2:1 | 3 | 3
Sch2:1 | 4 | 4
Sch2:1 | 5 | 5
Sch2:1 | 7 | 7
55(4)(a) | 5 | Chap5
55(4)(a) | 5A | Chap5A
56(4)(a) | 5 | Chap5
56(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2(1)(c) | 4(1) | 4(1)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
2(1)(d) | 2(1) | 2(1)
30(4)(b) | 3(2) | Sch5:3(2)
30(4)(b) | Fifth | Sch5"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Town Councils Act 1988. -/
noncomputable def toTownCouncilsAct : Tree Ref := refs% "
2(1)(d) | 4 | 4"

theorem toTownCouncilsAct_checked : Checked provisions TownCouncilsAct.provisions toTownCouncilsAct .nil :=
  checked TownCouncilsAct.sorted (by decide +kernel)

/-- To Registration of Criminals Act 1949. -/
noncomputable def toRegistrationOfCriminalsAct : Tree Ref := refs% "
30(1)(c)(ii) | First | Sch1
32(1)(a)(ii) | First | Sch1
33(1)(e)(ii) | First | Sch1
35(1)(a)(ii) | First | Sch1"

theorem toRegistrationOfCriminalsAct_checked : Checked provisions RegistrationOfCriminalsAct.provisions toRegistrationOfCriminalsAct .nil :=
  checked RegistrationOfCriminalsAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
30(4)(a) | 125(2) | 125(2)
30(4)(c) | 246(2) | 246(2)
30(5) | 245(1) | 245(1)"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
44(1) | 370 | 370
44(1) | 371 | 371
44(1) | 372 | 372
46(3) | 153 | 153
46(5) | 153 | 153"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Central Provident Fund Act 1953. -/
noncomputable def toCentralProvidentFundAct : Tree Ref := refs% "
62 | Third | Sch3"

theorem toCentralProvidentFundAct_checked : Checked provisions CentralProvidentFundAct.provisions toCentralProvidentFundAct .nil :=
  checked CentralProvidentFundAct.sorted (by decide +kernel)

/-- To Probation of Offenders Act 1951. -/
noncomputable def toProbationOfOffendersAct : Tree Ref := refs% "
63(m) | 5 | 5"

theorem toProbationOfOffendersAct_checked : Checked provisions ProbationOfOffendersAct.provisions toProbationOfOffendersAct .nil :=
  checked ProbationOfOffendersAct.sorted (by decide +kernel)

/-- To Early Childhood Development Centres Act 2017. -/
noncomputable def toEarlyChildhoodDevelopmentCentresAct : Tree Ref := refs% "
65 | the Schedule | Sch"

theorem toEarlyChildhoodDevelopmentCentresAct_checked : Checked provisions EarlyChildhoodDevelopmentCentresAct.provisions toEarlyChildhoodDevelopmentCentresAct .nil :=
  checked EarlyChildhoodDevelopmentCentresAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
71(2) | 16 | 16"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch1:2(b) | First | notHeld
Sch1:2(b) | First | notHeld
Sch4:2(1)(a) | 63 | earlierVersion
Sch4:3(a) | 66 | earlierVersion
Sch4:1(a) | 69(1) | earlierVersion
Sch4:2(a) | 70(1) | earlierVersion
Sch4:3(1)(a) | 73(2) | earlierVersion
Sch4:3(1)(b) | 73 | earlierVersion
Sch4:4(a) | 75 | earlierVersion
Sch4:6(a) | 76 | earlierVersion
Sch5:2(1)(a) | 4 | earlierVersion
Sch5:3(a) | 10 | earlierVersion
Sch5:4(1)(a) | 6(2) | earlierVersion
Sch5:4(1)(b) | 6 | earlierVersion
Sch5:4(2)(a) | 6 | earlierVersion
Sch5:4(3)(a) | 6 | earlierVersion
Sch5:5(a) | 15 | earlierVersion
Sch5:6(a) | 16(1) | earlierVersion
Sch5:8(a) | 7 | earlierVersion
Sch5:1(1)(a) | 2 | earlierVersion
6(3)(b)(i) | 4(1) | earlierVersion
6(3)(b)(i) | (4) | earlierVersion
6(3)(b)(ii) | 62(2) | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
Sch4:3(1)(a) | 73 | unclearAct
Sch5:4(1)(a) | 6 | unclearAct
63(d) | (i) | quotedText
63(d) | (i) | quotedText
63(h) | (i) | quotedText
63(i) | (3A) | quotedText
63(m) | (3)(b) | quotedText
64(d) | (1) | quotedText"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨1310, 808, 2, 23, 8⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toChildrenAndYoungPersonsAct.size + toDestitutePersonsAct.size + toPenalCode.size + toCompaniesAct.size + toLimitedLiabilityPartnershipsAct.size + toTownCouncilsAct.size + toRegistrationOfCriminalsAct.size + toInsolvencyRestructuringAndDissolutionAct.size + toCriminalProcedureCode.size + toCentralProvidentFundAct.size + toProbationOfOffendersAct.size + toEarlyChildhoodDevelopmentCentresAct.size + toInterpretationAct.size, ownMissing.size, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toChildrenAndYoungPersonsAct_checked
#print axioms toDestitutePersonsAct_checked
#print axioms toPenalCode_checked
#print axioms toCompaniesAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toTownCouncilsAct_checked
#print axioms toRegistrationOfCriminalsAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toCentralProvidentFundAct_checked
#print axioms toProbationOfOffendersAct_checked
#print axioms toEarlyChildhoodDevelopmentCentresAct_checked
#print axioms toInterpretationAct_checked

end Law.SocialResidentialHomesAct2025
