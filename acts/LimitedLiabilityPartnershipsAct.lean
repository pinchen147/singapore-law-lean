import Law
import Tables.LimitedLiabilityPartnershipsAct
import Tables.AccountantsAct
import Tables.CompaniesAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.StateCourtsAct
import Tables.TrustCompaniesAct
import Tables.FinancialAdvisersAct
import Tables.SecuritiesAndFuturesAct
import Tables.BusinessNamesRegistrationAct
import Tables.LimitedPartnershipsAct
import Tables.NationalRegistrationAct
import Tables.AccountingAndCorporateRegulatoryAuthorityAct
import Tables.TrusteesAct
import Tables.EvidenceAct
import Tables.SupremeCourtOfJudicatureAct
/-! Limited Liability Partnerships Act 2005. 2020 Revised Edition. 678 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.LimitedLiabilityPartnershipsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 14 | 14
Sch2 | 26 | 26
Sch2:1 | 26(5) | 26(5)
Sch2:3(b) | 19(1) | 19(1)
Sch2:4 | 3 | Sch2:3
Sch2:5(2) | 3 | Sch2:3
Sch2:6 | 4 | Sch2:4
Sch2:6(a) | 2 | Part2
Sch2:7 | 6(b) | Sch2:6(b)
Sch2:12 | 10 | Sch2:10
Sch2:12 | 11 | Sch2:11
Sch2:13(2) | 6 | Sch2:6
Sch2:13(2) | 13 | Sch2:13
Sch2:15(1) | 6 | Sch2:6
Sch2:15(1) | 13 | Sch2:13
Sch2:15(2) | (1) | Sch2:15(1)
Sch2:16(2) | (1) | Sch2:16(1)
Sch3 | 27 | 27
Sch3:1 | 27(5) | 27(5)
Sch3:3(b) | 19(1) | 19(1)
Sch3:4 | 3 | Sch3:3
Sch3:5(2) | 3 | Sch3:3
Sch3:6 | 4 | Sch3:4
Sch3:6(a) | 2 | Part2
Sch3:7 | 6(b) | Sch3:6(b)
Sch3:12 | 10 | Sch3:10
Sch3:12 | 11 | Sch3:11
Sch3:13(2) | 6 | Sch3:6
Sch3:13(2) | 13 | Sch3:13
Sch3:15(2) | (1) | Sch3:15(1)
Sch4 | 38 | 38
Sch4 | 40 | 40
Sch4:2(2) | (1)(a) | Sch4:2(1)(a)
Sch4:2(2) | (g) | Sch4:2(1)(g)
Sch4:3(2) | (1) | Sch4:3(1)
Sch4:4(3) | (2)(c) | Sch4:4(2)(c)
Sch4:7(2) | (1) | Sch4:7(1)
Sch4:8(1) | 9 | Sch4:9
Sch4:8(1)(b) | 9 | Sch4:9
Sch4:8(1)(c)(ii) | (i) | Sch4:8(1)(c)(i)
Sch4:8(2) | (1) | Sch4:8(1)
Sch4:8(2) | (1)(b) | Sch4:8(1)(b)
Sch4:8(2) | (c) | Sch4:8(1)(c)
Sch4:8(2) | (3) | Sch4:8(3)
Sch4:8(3) | 9 | Sch4:9
Sch4:9(1) | 8 | Sch4:8
Sch4:10(4) | (2) | Sch4:10(2)
Sch4:11(1) | 76(6) | Sch5:76(6)
Sch4:11(1) | (8) | Sch5:76(8)
Sch4:11(1) | Fifth | Sch5
Sch4:11(2) | (1) | Sch4:11(1)
Sch4:11(3) | (1) | Sch4:11(1)
Sch4:11(3) | 76(1)(c) | Sch5:76(1)(c)
Sch4:11(3) | (d) | Sch5:76(1)(d)
Sch4:11(3) | (e) | Sch5:76(1)(e)
Sch4:11(3) | (f) | Sch5:76(1)(f)
Sch4:11(3) | (g) | Sch5:76(1)(g)
Sch4:11(3) | Fifth | Sch5
Sch5 | 24 | 24
Sch5 | 30 | 30
Sch5 | 39 | 39
Sch5 | 40 | 40
Sch5 | 59 | 59
Sch5 | 60 | 60
Sch5 | 61 | 61
Sch5 | 63 | 63
Sch5 | 91 | 91
Sch5:2(1)(e) | 3(1)(b) | Sch5:3(1)(b)
Sch5:2(1)(e) | (f) | Sch5:3(1)(f)
Sch5:2(1)(e) | (g) | Sch5:3(1)(g)
Sch5:2(2) | (1) | Sch5:2(1)
Sch5:3(1)(g) | 29(4) | 29(4)
Sch5:3(2) | (1)(c) | Sch5:3(1)(c)
Sch5:3(2)(d) | 30 | 30
Sch5:3(2)(d) | 30(1)(a) | 30(1)(a)
Sch5:3(3) | (1)(f) | Sch5:3(1)(f)
Sch5:3(4) | 2(1)(e) | Sch5:2(1)(e)
Sch5:3(4) | (1)(f) | Sch5:3(1)(f)
Sch5:3(5) | (4) | Sch5:3(4)
Sch5:9(4) | 70 | Sch5:70
Sch5:9(5) | (1) | Sch5:9(1)
Sch5:9(5) | (2) | Sch5:9(2)
Sch5:10(2) | (1)(a) | Sch5:10(1)(a)
Sch5:10(2) | (c) | Sch5:10(1)(c)
Sch5:10(4) | (1) | Sch5:10(1)
Sch5:11(c) | (b) | Sch5:11(b)
Sch5:11(c) | (b) | Sch5:11(b)
Sch5:11(d) | 3(1)(f) | Sch5:3(1)(f)
Sch5:16(3)(c) | (a) | Sch5:16(3)(a)
Sch5:16(3)(c) | (b) | Sch5:16(3)(b)
Sch5:16(4) | (3)(a) | Sch5:16(3)(a)
Sch5:16(5) | (3)(b) | Sch5:16(3)(b)
Sch5:20(1)(b) | 76 | Sch5:76
Sch5:22(2) | (1) | Sch5:22(1)
Sch5:22(3) | (1) | Sch5:22(1)
Sch5:25(9) | (3) | Sch5:25(3)
Sch5:25(10) | (9) | Sch5:25(9)
Sch5:25(10) | (3) | Sch5:25(3)
Sch5:26(4) | (3) | Sch5:26(3)
Sch5:31(2) | (1) | Sch5:31(1)
Sch5:31(4) | 32 | Sch5:32
Sch5:31(4) | 32 | Sch5:32
Sch5:32(6) | (1) | Sch5:32(1)
Sch5:36(3) | (2) | Sch5:36(2)
Sch5:38(a) | 37(1) | Sch5:37(1)
Sch5:42(1) | 40 | Sch5:40
Sch5:42(1) | (2) | Sch5:42(2)
Sch5:42(2) | (1) | Sch5:42(1)
Sch5:42(3) | (2) | Sch5:42(2)
Sch5:42(4) | (1) | Sch5:42(1)
Sch5:42(5) | (1) | Sch5:42(1)
Sch5:42(5) | (1) | Sch5:42(1)
Sch5:43(6) | (4)(b) | Sch5:43(4)(b)
Sch5:44(2) | (1) | Sch5:44(1)
Sch5:45(1) | 42 | Sch5:42
Sch5:45(1) | 43 | Sch5:43
Sch5:45(2) | (1) | Sch5:45(1)
Sch5:45(3) | 25 | Sch5:25
Sch5:52(1)(a) | 20(1)(b) | Sch5:20(1)(b)
Sch5:52(1)(a) | (c) | Sch5:20(1)(c)
Sch5:52(1)(a) | (d) | Sch5:20(1)(d)
Sch5:52(1)(a) | (e) | Sch5:20(1)(e)
Sch5:55(4) | (3) | Sch5:55(3)
Sch5:55(4) | (3) | Sch5:55(3)
Sch5:55(6) | (5) | Sch5:55(5)
Sch5:64(2) | (1) | Sch5:64(1)
Sch5:65(2) | (1) | Sch5:65(1)
Sch5:65(3) | (1) | Sch5:65(1)
Sch5:66(2) | (1) | Sch5:66(1)
Sch5:67(2) | (1) | Sch5:67(1)
Sch5:67(3) | (2) | Sch5:67(2)
Sch5:67(3) | (1) | Sch5:67(1)
Sch5:67(5) | (2) | Sch5:67(2)
Sch5:69(7) | (6) | Sch5:69(6)
Sch5:70 | 3(1)(f) | Sch5:3(1)(f)
Sch5:72 | 43(9) | Sch5:43(9)
Sch5:75(2) | 76 | Sch5:76
Sch5:76(1)(a) | 5 | Sch5:5
Sch5:76(1)(a) | 64 | Sch5:64
Sch5:76(1)(b) | (2) | Sch5:76(2)
Sch5:76(1)(c) | (2) | Sch5:76(2)
Sch5:76(2) | (1)(b) | Sch5:76(1)(b)
Sch5:76(2) | (c) | Sch5:76(1)(c)
Sch5:76(3) | (2) | Sch5:76(2)
Sch5:76(3) | (1)(b) | Sch5:76(1)(b)
Sch5:76(3) | (c) | Sch5:76(1)(c)
Sch5:76(4) | (1)(b) | Sch5:76(1)(b)
Sch5:76(5) | (1) | Sch5:76(1)
Sch5:76(7) | (1)(a) | Sch5:76(1)(a)
Sch5:76(7) | (b) | Sch5:76(1)(b)
Sch5:76(7) | (c) | Sch5:76(1)(c)
Sch5:76(7) | (e) | Sch5:76(1)(e)
Sch5:76(7) | (f) | Sch5:76(1)(f)
Sch5:76(7) | (6) | Sch5:76(6)
Sch5:76(8) | (1) | Sch5:76(1)
Sch5:76(9) | (8) | Sch5:76(8)
Sch5:76(10) | (1) | Sch5:76(1)
Sch5:76(10)(a) | (1)(d) | Sch5:76(1)(d)
Sch5:76(10)(b) | (1)(g) | Sch5:76(1)(g)
Sch5:76(10)(b) | (1)(g) | Sch5:76(1)(g)
Sch5:77(1) | 79 | Sch5:79
Sch5:77(1) | 81 | Sch5:81
Sch5:77(1) | 79 | Sch5:79
Sch5:77(3) | (2) | Sch5:77(2)
Sch5:77(4) | 79 | Sch5:79
Sch5:77(4) | 81 | Sch5:81
Sch5:78(1) | 79 | Sch5:79
Sch5:78(1) | 81 | Sch5:81
Sch5:78(1) | 79 | Sch5:79
Sch5:78(3) | 79 | Sch5:79
Sch5:78(3) | 81 | Sch5:81
Sch5:78(4) | (3)(b) | Sch5:78(3)(b)
Sch5:78(5) | (4) | Sch5:78(4)
Sch5:78(7) | 85 | Sch5:85
Sch5:78(7) | 77 | Sch5:77
Sch5:78(7) | 78 | Sch5:78
Sch5:79(2) | (1)(a) | Sch5:79(1)(a)
Sch5:79(2) | (b) | Sch5:79(1)(b)
Sch5:79(2) | (c) | Sch5:79(1)(c)
Sch5:79(2) | 77 | Sch5:77
Sch5:79(2) | 78 | Sch5:78
Sch5:79(3) | (2) | Sch5:79(2)
Sch5:79(4) | (2) | Sch5:79(2)
Sch5:80(1) | 78 | Sch5:78
Sch5:80(1) | 79 | Sch5:79
Sch5:80(11)(b) | (a) | Sch5:80(11)(a)
Sch5:80(11)(b) | (b) | Sch5:80(11)(b)
Sch5:80(12) | 77 | Sch5:77
Sch5:80(12) | 78 | Sch5:78
Sch5:81(1) | 77(2) | Sch5:77(2)
Sch5:81(1) | 78(2) | Sch5:78(2)
Sch5:81(2) | 77 | Sch5:77
Sch5:81(2) | 78 | Sch5:78
Sch5:81(3) | 77 | Sch5:77
Sch5:81(3) | 78 | Sch5:78
Sch5:81(4)(a) | 77 | Sch5:77
Sch5:84(2)(b) | 11(3) | 11(3)
Sch5:84(3) | (1) | Sch5:84(1)
Sch5:84(3) | 47 | Sch5:47
Sch5:86(6)(b) | (a) | Sch5:86(6)(a)
Sch5:86(7) | (6) | Sch5:86(6)
Sch5:87 | 88 | Sch5:88
Sch5:87 | 89 | Sch5:89
Sch5:89(1) | (3) | Sch5:89(3)
Sch5:89(2) | (3) | Sch5:89(3)
Sch5:90(2) | (1)(a) | Sch5:90(1)(a)
Sch5:90(2) | (b) | Sch5:90(1)(b)
Sch5:90(2) | (d) | Sch5:90(1)(d)
Sch5:90(2) | (1)(c)(i) | Sch5:90(1)(c)(i)
Sch5:90(2) | (vii) | Sch5:90(1)(c)(vii)
Sch5:90(2) | (viii) | Sch5:90(1)(c)(viii)
Sch5:90(2) | (1)(f) | Sch5:90(1)(f)
Sch5:90(2) | (1)(c)(iii) | Sch5:90(1)(c)(iii)
Sch5:90(2) | (iv) | Sch5:90(1)(c)(iv)
Sch5:90(3) | (1)(c)(viii) | Sch5:90(1)(c)(viii)
Sch5:94(2) | 93(3) | Sch5:93(3)
Sch5:94(3) | (1) | Sch5:94(1)
Sch5:94(3) | (2) | Sch5:94(2)
Sch5:94(4) | (3) | Sch5:94(3)
Sch5:94(5) | (1) | Sch5:94(1)
Sch5:94(6) | (5) | Sch5:94(5)
Sch5:94(8) | (1) | Sch5:94(1)
Sch5:94(8) | (2) | Sch5:94(2)
Sch5:96(4) | (2) | Sch5:96(2)
Sch5:96(4) | (3) | Sch5:96(3)
Sch5:96(5) | (2) | Sch5:96(2)
Sch5:96(7) | (6) | Sch5:96(6)
Sch5:96(8) | (6) | Sch5:96(6)
Sch5:96(10) | (9) | Sch5:96(9)
Sch5:100(1) | 99 | Sch5:99
Sch5:100(3) | (1) | Sch5:100(1)
Sch5:100(4) | 69 | Sch5:69
Sch6 | 42(1) | 42(1)
Sch6 | 44 | 44
Sch6 | 57(1) | 57(1)
Sch6:1 | 6A | Sch6:Part6A
Sch6:1(b)(v) | (i) | Sch6:1(b)(i)
Sch6:1(b)(v) | (ii) | Sch6:1(b)(ii)
Sch6:1(b)(v) | (iii) | Sch6:1(b)(iii)
Sch6:1(b)(v) | (iv) | Sch6:1(b)(iv)
Sch6:1(b)(vi) | (ii) | Sch6:1(b)(ii)
Sch6:2 | 1 | Sch6:1
Sch6:2(a) | (b) | Sch6:2(b)
Sch6:2(a) | (c) | Sch6:2(c)
Sch7 | 43 | 43
Sch7 | 57(1) | 57(1)
Sch7:1 | 6A | Part6A
Sch7:2 | 6A | Part6A
2(1) | 37 | 37
2(1)(b) | 4(1) | 4(1)
2(1)(b) | 29(2) | 29(2)
2(1)(f) | 3(2)(a) | 3(2)(a)
2(1)(f) | 3(2)(b) | 3(2)(b)
2(5) | 20(6) | 20(6)
2(5) | 21(2) | 21(2)
2(5) | 23(5) | 23(5)
2(5) | 24(9) | 24(9)
2(5) | (10) | 24(10)
6(2) | 7 | 7
6(2) | 8 | 8
7(2) | (1) | 7(1)
7(3) | (1) | 7(1)
7(3) | (2) | 7(2)
7(4) | (1) | 7(1)
8 | 7(1)(a) | 7(1)(a)
8 | (b) | 7(1)(b)
8 | (3) | 7(3)
9(1) | 8 | 8
11(2) | (1) | 11(1)
12(2) | (1) | 12(1)
12(3) | (1) | 12(1)
12(3) | (2) | 12(2)
13(2) | (1) | 13(1)
14(1)(b) | First | Sch1
15(2) | (1) | 15(1)
16(a) | 58 | 58
17(2) | (1) | 17(1)
19(2) | (1) | 19(1)
20(1) | 19 | 19
20(2) | (1) | 20(1)
20(2) | 2 | Part2
20(3) | 19 | 19
20(4) | (1) | 20(1)
21(2) | (1) | 21(1)
22(2) | 20 | 20
22(2) | 34 | 34
23(2) | (1) | 23(1)
23(2)(b) | 24(1) | 24(1)
23(2)(b) | (2) | 24(2)
23(2)(b) | (3) | 24(3)
23(3) | (1) | 23(1)
23(4) | (1) | 23(1)
23(5)(a) | (1) | 23(1)
23(5)(b) | (4)(a) | 23(4)(a)
24(1) | (3) | 24(3)
24(1) | 25 | 25
24(1)(c)(i) | 23 | 23
24(2) | (1) | 24(1)
24(2)(a)(i) | 39 | 39
24(2)(a)(i) | Fifth | Sch5
24(2)(a)(ii) | 63 | 63
24(3) | (1) | 24(1)
24(4) | 25 | 25
24(4)(a) | (1)(a) | 24(1)(a)
24(4)(a) | (b) | 24(1)(b)
24(4)(a) | (d) | 24(1)(d)
24(4)(b) | (2) | 24(2)
24(4)(c) | (3) | 24(3)
24(5) | (4) | 24(4)
24(6) | (4) | 24(4)
24(7) | (6) | 24(6)
24(7) | (4)(d) | 24(4)(d)
24(7) | 25 | 25
24(8) | (4) | 24(4)
24(9)(a) | (4) | 24(4)
24(9)(b) | (4) | 24(4)
24(9)(b) | (6) | 24(6)
24(10) | (4) | 24(4)
24(10) | (9) | 24(9)
24(10) | (4)(e) | 24(4)(e)
25(3) | 24 | 24
26(1) | Second | Sch2
26(2) | Second | Sch2
26(3) | Second | Sch2
26(4) | (3) | 26(3)
26(5) | Second | Sch2
27(1) | Third | Sch3
27(2) | Third | Sch3
27(3) | Third | Sch3
27(4) | (3) | 27(3)
27(5) | Third | Sch3
28(2) | 12(1) | 12(1)
28(2) | (2) | 12(2)
29(3)(a) | 30 | 30
29(3)(a) | 33 | 33
29(3)(a) | 34 | 34
29(4) | (1) | 29(1)
29(5) | (2) | 29(2)
30(2) | (1) | 30(1)
30(3) | (1) | 30(1)
30(4) | (3) | 30(3)
30(4) | (1) | 30(1)
30(5) | (1) | 30(1)
30(5) | (3) | 30(3)
30(5) | (4) | 30(4)
30(5)(b) | 3(2)(d) | Sch5:3(2)(d)
30(5)(b) | Fifth | Sch5
30(6) | (1)(a) | 30(1)(a)
31(2) | (1) | 31(1)
31(3) | (1) | 31(1)
31(4) | (1) | 31(1)
31(5) | (1) | 31(1)
31(5) | (2) | 31(2)
31(5) | (3) | 31(3)
31(6) | (4) | 31(4)
33(2) | (1) | 33(1)
34(1)(a) | 19(1)(d) | 19(1)(d)
34(1)(b) | 19(1)(f) | 19(1)(f)
34(2) | (1)(a) | 34(1)(a)
34(2) | (e) | 34(1)(e)
34(3) | (1)(c) | 34(1)(c)
34(5) | (4) | 34(4)
34(6) | (1) | 34(1)
34(8)(a) | (1) | 34(1)
34(8)(b) | (4) | 34(4)
35(1)(a) | 34(1)(a) | 34(1)(a)
35(1)(b) | 34(1)(d) | 34(1)(d)
35(2) | (1) | 35(1)
35(2) | (3) | 35(3)
35(2)(a) | 19(1)(d) | 19(1)(d)
35(2)(a) | (e) | 19(1)(e)
35(2)(b) | 19(1)(f) | 19(1)(f)
35(2)(b) | (g) | 19(1)(g)
35(3) | (2) | 35(2)
36(1) | 37 | 37
36(2) | (1) | 36(1)
36(3) | (1) | 36(1)
36(3) | 82 | 82
37(1) | 36 | 36
37(1) | (2) | 37(2)
37(2) | (1) | 37(1)
37(3) | (2) | 37(2)
37(5) | (1) | 37(1)
37(5) | (3)(a) | 37(3)(a)
37(6) | (2) | 37(2)
37(7) | (6) | 37(6)
37(8) | (1) | 37(1)
37(8) | (2) | 37(2)
37(9) | (8) | 37(8)
37(12) | (9) | 37(9)
37(12) | (11) | 37(11)
37(13)(a) | (8) | 37(8)
37(13)(b) | (8) | 37(8)
37(13)(b) | (2) | 37(2)
37(16) | (8) | 37(8)
37(16) | (11) | 37(11)
38 | Fourth | Sch4
39(1) | Fifth | Sch5
39(2) | Fifth | Sch5
40(1) | (2) | 40(2)
40(1) | (3) | 40(3)
40(1) | Fourth | Sch4
40(1) | Fifth | Sch5
40(2) | Fourth | Sch4
40(2) | Fifth | Sch5
40(3) | Fourth | Sch4
40(3) | Fifth | Sch5
40(4) | (1) | 40(1)
41(2) | (1) | 41(1)
42(1) | Sixth | Sch6
43 | 47(1) | 47(1)
43 | (2) | 47(2)
43 | (3) | 47(3)
43 | Seventh | Sch7
43 | Seventh | Sch7
44(c)(i) | 47 | 47
44(c)(ii) | Sixth | Sch6
46(1)(d) | (a) | 46(1)(a)
46(1)(d) | (b) | 46(1)(b)
46(1)(e) | (c) | 46(1)(c)
46(2) | (1) | 46(1)
47(7) | (6)(a) | 47(6)(a)
47(8) | 53 | 53
47(9)(a) | (1) | 47(1)
47(9)(a) | (2) | 47(2)
47(9)(a) | (3) | 47(3)
47(9)(b) | (4) | 47(4)
47(9)(b) | (5) | 47(5)
47(9)(b) | (6) | 47(6)
47(9)(b) | (8) | 47(8)
48(3) | (2) | 48(2)
48(4) | (2) | 48(2)
48(5) | (2) | 48(2)
48(5) | (3) | 48(3)
48(6) | (2) | 48(2)
48(7) | (2) | 48(2)
48(7) | (6) | 48(6)
49(2) | (1) | 49(1)
49(3) | 48(3)(a) | 48(3)(a)
49(3) | (b) | 48(3)(b)
49(4) | (1) | 49(1)
49(5) | (1) | 49(1)
49(5) | (2) | 49(2)
49(5) | 48(3)(a) | 48(3)(a)
49(5) | (b) | 48(3)(b)
49(5) | (3) | 49(3)
49(6) | (1) | 49(1)
50(2) | (1) | 50(1)
50(3) | 48(3)(a) | 48(3)(a)
50(3) | (b) | 48(3)(b)
50(4) | (1) | 50(1)
50(5) | (1) | 50(1)
50(5) | (2) | 50(2)
50(5) | 48(3)(a) | 48(3)(a)
50(5) | (b) | 48(3)(b)
50(5) | (3) | 50(3)
50(6) | (1) | 50(1)
51(2) | (1) | 51(1)
51(3) | (1) | 51(1)
51(3) | 48(2) | 48(2)
51(4) | (1) | 51(1)
51(4) | (2) | 51(2)
52(2) | (1) | 52(1)
52(3) | (1) | 52(1)
52(3) | 49(1) | 49(1)
52(4) | (1) | 52(1)
52(4) | (2) | 52(2)
53(2) | (1) | 53(1)
53(2)(a) | (1)(a) | 53(1)(a)
53(2)(a) | (1)(b) | 53(1)(b)
53(2)(b) | (1)(b) | 53(1)(b)
53(3) | (1) | 53(1)
53(3) | (2) | 53(2)
53(4) | (1) | 53(1)
53(4) | (2) | 53(2)
53(5) | 77 | 77
53(5) | 78 | 78
54(2) | (1) | 54(1)
54(2)(b)(i) | 47 | 47
54(2)(b)(ii) | (i) | 54(2)(b)(i)
54(3) | (2)(b) | 54(2)(b)
54(4) | (2)(b) | 54(2)(b)
54(4) | (3) | 54(3)
55(4) | (3) | 55(3)
57(1)(a) | Sixth | Sch6
57(1)(b) | Seventh | Sch7
58(2) | (1) | 58(1)
59(1)(a) | (11) | 59(11)
59(1)(b) | (2) | 59(2)
59(2) | (1) | 59(1)
59(3)(b) | (a) | 59(3)(a)
59(3)(b) | (2)(b) | 59(2)(b)
59(3)(b) | (c) | 59(2)(c)
59(5) | (4) | 59(4)
59(6)(a)(ii) | 37 | Sch5:37
59(6)(a)(ii) | Fifth | Sch5
59(6)(b) | 3(2) | Sch5:3(2)
59(6)(b) | Fifth | Sch5
59(7) | (2)(c) | 59(2)(c)
59(7)(a) | (8) | 59(8)
59(7)(b) | (9) | 59(9)
59(8) | (7)(a) | 59(7)(a)
59(9) | (7)(b) | 59(7)(b)
59(9)(c) | 8(1) | Sch5:8(1)
59(9)(c) | Fifth | Sch5
59(10) | (8) | 59(8)
59(10) | (9) | 59(9)
59(14) | (1) | 59(1)
59(15) | (14) | 59(14)
60(1) | (2) | 60(2)
60(1) | (3) | 60(3)
60(1) | 3(1)(f) | Sch5:3(1)(f)
60(1) | Fifth | Sch5
60(2) | (1) | 60(1)
60(3) | (1) | 60(1)
60(4) | (1) | 60(1)
61(1) | (3) | 61(3)
61(2)(b) | 93 | Sch5:93
61(2)(b) | Fifth | Sch5
61(3) | (5) | 61(5)
61(3)(a) | (1) | 61(1)
61(3)(b) | (2) | 61(2)
61(4)(a) | (3) | 61(3)
61(4)(a) | (2) | 61(2)
61(4)(b) | (3) | 61(3)
61(5)(a) | (1) | 61(1)
61(5)(b) | (2) | 61(2)
61(6) | (5) | 61(5)
61(7) | (3) | 61(3)
61(8) | 87 | 87
62(1) | (2) | 62(2)
62(3) | (2) | 62(2)
62(4) | (1) | 62(1)
63(2) | 66 | 66
63(3)(c) | 2 | Sch5:Part2
63(3)(c) | Fifth | Sch5
63(3)(c) | (2) | 63(2)
63(5) | (4) | 63(4)
63(7) | (6) | 63(6)
63(9)(a) | (1) | 63(1)
63(9)(b) | (2) | 63(2)
63(9)(b) | (3) | 63(3)
63(9)(b) | (4) | 63(4)
63(10) | Fifth | Sch5
64(2) | (1) | 64(1)
64(3) | (1) | 64(1)
64(3) | 66 | 66
64(3) | (4) | 64(4)
64(5) | (4)(b) | 64(4)(b)
64(6) | (5) | 64(5)
64(7) | (6) | 64(6)
64(8)(a) | (1) | 64(1)
64(8)(b) | (4) | 64(4)
64(8)(b) | (5) | 64(5)
65(1) | 64 | 64
65(2) | (1) | 65(1)
66(1) | 63(2) | 63(2)
66(1) | 64(4) | 64(4)
66(1) | 63(1) | 63(1)
66(1) | 64(1) | 64(1)
66(2) | (1) | 66(1)
66(3) | (1) | 66(1)
67(1) | 63 | 63
67(1) | 63(6) | 63(6)
68(1) | 67 | 67
68(3) | (2)(b)(ii) | 68(2)(b)(ii)
68(4) | 67 | 67
68(5) | (4) | 68(4)
68(5)(b) | 70(3) | 70(3)
69(1) | 63 | 63
69(1) | 64 | 64
69(2) | (1) | 69(1)
69(2) | 64 | 64
70(1) | 68(2) | 68(2)
70(1) | 69 | 69
70(1) | 68(5) | 68(5)
70(2) | 30(5) | 30(5)
70(2) | 30(1) | 30(1)
70(2) | 30(3) | 30(3)
70(2) | (4) | 30(4)
71(1) | 63 | 63
71(1) | 64 | 64
71(2) | (1) | 71(1)
73(2) | (1) | 73(1)
74(1) | 73 | 73
74(2) | (1) | 74(1)
74(2)(a) | (1)(a) | 74(1)(a)
74(2)(b) | (1)(b) | 74(1)(b)
74(3) | (2) | 74(2)
74(4) | (2) | 74(2)
75(2) | (1) | 75(1)
75(3) | (2) | 75(2)
75(3) | (2)(b) | 75(2)(b)
75(4) | (3) | 75(3)
75(4) | (2)(b) | 75(2)(b)
75(5) | (3) | 75(3)
75(5) | (2)(b) | 75(2)(b)
76(1)(b) | (a) | 76(1)(a)
78(2) | (1) | 78(1)
83(1)(c) | 75(7) | 75(7)
85(2) | (1) | 85(1)
86(2) | (1) | 86(1)
88(1) | (3) | 88(3)
88(2) | (1) | 88(1)
88(3) | (1) | 88(1)
88(4) | (1) | 88(1)
90(2) | (1) | 90(1)
91(b) | Fifth | Sch5
94 | 37 | 37"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
Sch5:84(2)(b) | 11(3) | 11(3) | renumbered"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Accountants Act 2004. -/
noncomputable def toAccountantsAct : Tree Ref := refs% "
Sch4:1 | 2 | 2
Sch5:1 | 2 | 2"

theorem toAccountantsAct_checked : Checked provisions AccountantsAct.provisions toAccountantsAct .nil :=
  checked AccountantsAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
Sch4:9(5)(a) | 4(1) | 4(1)
Sch5:18(6) | 4(1) | 4(1)
2(1) | 4(1) | 4(1)
2(1)(e) | 4(1) | 4(1)
2(1)(f) | 4(1) | 4(1)
9(1) | 41(1) | 41(1)
9(1) | (8) | 41(8)
9(2) | 144(1)(a) | 144(1)(a)
24(1)(c)(iv) | 27(12B) | 27(12B)
24(1)(c)(iv) | 27(12B) | 27(12B)
24(1)(c)(iv) | 357(2) | 357(2)
24(1)(c)(iv) | 378(15) | 378(15)
24(2)(c)(ii) | 344 | 344
24(2)(c)(ii) | 344A | 344A
24(2)(d) | 377(2) | 377(2)
24(3)(a) | 2 | Part11Div2
24(3)(a) | 11 | Part11
24(3)(a)(i) | 377(1) | 377(1)
24(3)(a)(ii) | 377(8) | 377(8)
24(3)(a)(ii) | (9) | 377(9)
24(3)(a)(ii) | (10) | 377(10)
44(c)(iii) | 11A | Part11A
44(c)(iv) | Fourteenth | Sch14
44(c)(v) | Fifteenth | Sch15
46(2)(a) | 6 | 6
62(1) | 149 | 149
62(1) | 149A | 149A
62(1) | 154 | 154
62(2) | 149 | 149
62(2) | 154 | 154"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
Sch5:1 | 2(1) | 2(1)
2(1)(f) | 2(1) | 2(1)
24(2)(c)(i) | 8 | Part8"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To State Courts Act 1970. -/
noncomputable def toStateCourtsAct : Tree Ref := refs% "
Sch5:76(4) | 4 | 4"

theorem toStateCourtsAct_checked : Checked provisions StateCourtsAct.provisions toStateCourtsAct .nil :=
  checked StateCourtsAct.sorted (by decide +kernel)

/-- To Trust Companies Act 2005. -/
noncomputable def toTrustCompaniesAct : Tree Ref := refs% "
Sch6:2(a) | 15 | 15"

theorem toTrustCompaniesAct_checked : Checked provisions TrustCompaniesAct.provisions toTrustCompaniesAct .nil :=
  checked TrustCompaniesAct.sorted (by decide +kernel)

/-- To Financial Advisers Act 2001. -/
noncomputable def toFinancialAdvisersAct : Tree Ref := refs% "
Sch6:2(b) | 20(1)(g) | 20(1)(g)"

theorem toFinancialAdvisersAct_checked : Checked provisions FinancialAdvisersAct.provisions toFinancialAdvisersAct .nil :=
  checked FinancialAdvisersAct.sorted (by decide +kernel)

/-- To Securities and Futures Act 2001. -/
noncomputable def toSecuritiesAndFuturesAct : Tree Ref := refs% "
Sch6:2(c) | 99(1)(h) | 99(1)(h)
43 | 2(1) | 2(1)"

theorem toSecuritiesAndFuturesAct_checked : Checked provisions SecuritiesAndFuturesAct.provisions toSecuritiesAndFuturesAct .nil :=
  checked SecuritiesAndFuturesAct.sorted (by decide +kernel)

/-- To Business Names Registration Act 2014. -/
noncomputable def toBusinessNamesRegistrationAct : Tree Ref := refs% "
2(1)(e) | 2(1) | 2(1)
24(1)(c)(ii) | 16 | 16
24(2)(b) | 22 | 22
24(11) | 2(1) | 2(1)"

theorem toBusinessNamesRegistrationAct_checked : Checked provisions BusinessNamesRegistrationAct.provisions toBusinessNamesRegistrationAct .nil :=
  checked BusinessNamesRegistrationAct.sorted (by decide +kernel)

/-- To Limited Partnerships Act 2008. -/
noncomputable def toLimitedPartnershipsAct : Tree Ref := refs% "
24(1)(c)(iii) | 17(4) | 17(4)
24(2)(e)(i) | 14(1) | 14(1)
24(2)(e)(i) | 19(4) | 19(4)
24(2)(e)(ii) | 19(2) | 19(2)
24(3)(b) | 19(1) | 19(1)"

theorem toLimitedPartnershipsAct_checked : Checked provisions LimitedPartnershipsAct.provisions toLimitedPartnershipsAct .nil :=
  checked LimitedPartnershipsAct.sorted (by decide +kernel)

/-- To National Registration Act 1965. -/
noncomputable def toNationalRegistrationAct : Tree Ref := refs% "
34(5) | 10 | 10
37(1) | 11 | 11
37(15) | 11 | 11"

theorem toNationalRegistrationAct_checked : Checked provisions NationalRegistrationAct.provisions toNationalRegistrationAct .nil :=
  checked NationalRegistrationAct.sorted (by decide +kernel)

/-- To Accounting and Corporate Regulatory Authority Act 2004. -/
noncomputable def toAccountingAndCorporateRegulatoryAuthorityAct : Tree Ref := refs% "
37(17)(a) | Second | Sch2
43 | 31 | 31
76(1)(b) | 6A | Part6A"

theorem toAccountingAndCorporateRegulatoryAuthorityAct_checked : Checked provisions AccountingAndCorporateRegulatoryAuthorityAct.provisions toAccountingAndCorporateRegulatoryAuthorityAct .nil :=
  checked AccountingAndCorporateRegulatoryAuthorityAct.sorted (by decide +kernel)

/-- To Trustees Act 1967. -/
noncomputable def toTrusteesAct : Tree Ref := refs% "
44(c)(vii) | 7 | Part7"

theorem toTrusteesAct_checked : Checked provisions TrusteesAct.provisions toTrusteesAct .nil :=
  checked TrusteesAct.sorted (by decide +kernel)

/-- To Evidence Act 1893. -/
noncomputable def toEvidenceAct : Tree Ref := refs% "
46(2)(b) | 128A(6) | 128A(6)
46(2)(c) | 3(7) | 3(7)"

theorem toEvidenceAct_checked : Checked provisions EvidenceAct.provisions toEvidenceAct .nil :=
  checked EvidenceAct.sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
91 | 80 | 80"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch2:14 | 6 | earlierVersion
Sch2:14 | 13 | earlierVersion
Sch3:14 | 6 | earlierVersion
Sch3:14 | 13 | earlierVersion
Sch6:2(a) | 5(1)(i) | subsidiary
Sch6:2(a) | Second | subsidiary
Sch6:2(a) | regulation 4 | subsidiary
Sch6:2(b) | regulation 27(1)(d) | subsidiary
Sch6:2(c) | 7(1)(b) | subsidiary
Sch6:2(c) | Second | subsidiary"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨1728, 668, 1, 10, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toAccountantsAct.size + toCompaniesAct.size + toInsolvencyRestructuringAndDissolutionAct.size + toStateCourtsAct.size + toTrustCompaniesAct.size + toFinancialAdvisersAct.size + toSecuritiesAndFuturesAct.size + toBusinessNamesRegistrationAct.size + toLimitedPartnershipsAct.size + toNationalRegistrationAct.size + toAccountingAndCorporateRegulatoryAuthorityAct.size + toTrusteesAct.size + toEvidenceAct.size + toSupremeCourtOfJudicatureAct.size, ownMissing.size, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toAccountantsAct_checked
#print axioms toCompaniesAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toStateCourtsAct_checked
#print axioms toTrustCompaniesAct_checked
#print axioms toFinancialAdvisersAct_checked
#print axioms toSecuritiesAndFuturesAct_checked
#print axioms toBusinessNamesRegistrationAct_checked
#print axioms toLimitedPartnershipsAct_checked
#print axioms toNationalRegistrationAct_checked
#print axioms toAccountingAndCorporateRegulatoryAuthorityAct_checked
#print axioms toTrusteesAct_checked
#print axioms toEvidenceAct_checked
#print axioms toSupremeCourtOfJudicatureAct_checked

end Law.LimitedLiabilityPartnershipsAct
