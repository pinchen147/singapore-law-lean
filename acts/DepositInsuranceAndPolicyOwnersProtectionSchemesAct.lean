import Law
import Tables.DepositInsuranceAndPolicyOwnersProtectionSchemesAct
import Tables.InsuranceAct
import Tables.PublicTrusteeAct
import Tables.MonetaryAuthorityOfSingaporeAct
import Tables.BankingAct
import Tables.CompaniesAct
import Tables.CentralProvidentFundAct
import Tables.ElectronicTransactionsAct
import Tables.FinanceCompaniesAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.CoOperativeSocietiesAct
import Tables.IncomeTaxAct
import Tables.ConveyancingAndLawOfPropertyAct
/-! Deposit Insurance and Policy Owners’ Protection Schemes Act 2011. 2020 Revised Edition. 631 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.DepositInsuranceAndPolicyOwnersProtectionSchemesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2(1) | 2(1)
Sch1 | 90(1) | 90(1)
Sch1:(a)(iii) | (i) | Sch1:(a)(i)
Sch1:(a)(iii) | (ii) | Sch1:(a)(ii)
Sch1:(a)(iii) | (iii) | Sch1:(a)(iii)
Sch2 | 38(6) | 38(6)
Sch2 | 47(2) | 47(2)
Sch2 | 90(1) | 90(1)
Sch3 | 2(1) | 2(1)
Sch3 | 54(8) | 54(8)
Sch3 | 90(1) | 90(1)
Sch3 | Fourth | Sch4
Sch3:1 | 38 | 38
Sch3:1(a) | 2(a) | Sch4:2(a)
Sch3:1(a) | Fourth | Sch4
Sch3:1(b) | 2(b) | Sch4:2(b)
Sch3:1(b) | Fourth | Sch4
Sch3:1(b) | 2(c) | Sch4:2(c)
Sch3:1(b) | Fourth | Sch4
Sch3:1(c) | 2(d) | Sch4:2(d)
Sch3:1(c) | Fourth | Sch4
Sch3:1(d)(i) | 2(e)(i) | Sch4:2(e)(i)
Sch3:1(d)(i) | Fourth | Sch4
Sch3:1(d)(i) | 2(e)(ii) | Sch4:2(e)(ii)
Sch3:1(d)(i) | Fourth | Sch4
Sch3:1(d)(ii) | 2(e)(iii) | Sch4:2(e)(iii)
Sch3:1(d)(ii) | Fourth | Sch4
Sch3:2 | 48A | 48A
Sch3:3 | 54 | 54
Sch3:4 | 54 | 54
Sch3:5 | 54 | 54
Sch3:5(a) | 2(a) | Sch4:2(a)
Sch3:5(a) | Fourth | Sch4
Sch3:5(b) | 2(b) | Sch4:2(b)
Sch3:5(b) | Fourth | Sch4
Sch3:5(b) | 2(c) | Sch4:2(c)
Sch3:5(b) | Fourth | Sch4
Sch3:5(c) | 2(d) | Sch4:2(d)
Sch3:5(c) | Fourth | Sch4
Sch3:5(d)(i)(A) | 2(e)(i) | Sch4:2(e)(i)
Sch3:5(d)(i)(A) | Fourth | Sch4
Sch3:5(d)(i)(B) | 2(e)(ii) | Sch4:2(e)(ii)
Sch3:5(d)(i)(B) | Fourth | Sch4
Sch3:5(d)(ii) | 2(e)(iii) | Sch4:2(e)(iii)
Sch3:5(d)(ii) | Fourth | Sch4
Sch3:6 | 54 | 54
Sch3:6(a) | 2(a) | Sch4:2(a)
Sch3:6(a) | Fourth | Sch4
Sch3:6(b)(i) | 2(b) | Sch4:2(b)
Sch3:6(b)(i) | Fourth | Sch4
Sch3:6(b)(ii)(A) | 2(c) | Sch4:2(c)
Sch3:6(b)(ii)(A) | Fourth | Sch4
Sch3:6(c) | 2(d) | Sch4:2(d)
Sch3:6(c) | Fourth | Sch4
Sch3:6(d)(i)(A) | 2(e)(i) | Sch4:2(e)(i)
Sch3:6(d)(i)(A) | Fourth | Sch4
Sch3:6(d)(i)(B) | 2(e)(ii) | Sch4:2(e)(ii)
Sch3:6(d)(i)(B) | Fourth | Sch4
Sch3:6(d)(ii) | 2(e)(iii) | Sch4:2(e)(iii)
Sch3:6(d)(ii) | Fourth | Sch4
Sch4 | 2(1) | 2(1)
Sch4 | 47(2) | 47(2)
Sch4 | 90(1) | 90(1)
Sch4 | Third | Sch3
Sch4:2 | 47 | 47
Sch4:2 | Third | Sch3
Sch5 | 27(8) | 27(8)
Sch5 | 52(8) | 52(8)
Sch5:1 | 27 | 27
Sch5:1 | 52 | 52
Sch5:1 | 22(7) | 22(7)
Sch5:6 | 5 | Sch5:5
Sch5:7 | 5 | Sch5:5
Sch5:9(b) | 28 | 28
Sch5:9(b) | 53 | 53
Sch6 | 74 | 74
Sch6:4 | 3 | Sch6:3
Sch6:10 | 9(2) | Sch6:9(2)
Sch7 | 75 | 75
Sch7:4 | 3 | Sch7:3
Sch7:10 | 9(2) | Sch7:9(2)
2(1) | 56 | 56
2(1)(b) | 62 | 62
2(1)(b) | 6 | 6
2(1)(b) | 9 | 9
2(1)(b) | 4 | 4
2(1)(b) | 86 | 86
2(1)(c) | 21(1) | 21(1)
2(1)(c) | 46(1) | 46(1)
2(1)(c) | 46(2) | 46(2)
2(1)(c) | First | Sch1
2(1)(c) | 3 | 3
2(1)(f) | (a) | 2(1)(a)
2(1)(f) | (e) | 2(1)(e)
2(1)(f) | First | Sch1
2(1)(c) | (a) | 2(1)(a)
2(1)(c) | (b) | 2(1)(b)
2(1)(c) | 32 | 32
2(1)(c) | 34(1)(b) | 34(1)(b)
2(1)(c) | 34(1)(a) | 34(1)(a)
2(1)(c) | 30 | 30
2(1)(a) | 12(4) | 12(4)
2(1)(b) | 37(4) | 37(4)
2(1)(b) | First | Sch1
2(1)(b) | Third | Sch3
2(1)(b) | Fourth | Sch4
2(1)(a)(vii) | 21(1) | 21(1)
2(1)(a)(vii) | 21(4) | 21(4)
2(1)(b)(viii) | 46(1) | 46(1)
2(1)(b)(viii) | 46(2) | 46(2)
2(1)(b)(viii) | 46(6) | 46(6)
2(1)(b)(viii) | 3 | 3
2(1)(b) | 63 | 63
3(2) | (1) | 3(1)
3(2)(e) | (a) | 3(2)(a)
3(2)(e) | (b) | 3(2)(b)
3(2)(e) | (c) | 3(2)(c)
3(2)(e) | (d) | 3(2)(d)
3(3) | (2) | 3(2)
3(3)(d) | (2)(e) | 3(2)(e)
3(3)(d) | (2)(a) | 3(2)(a)
5(1) | 6 | 6
6(1) | 5(1) | 5(1)
6(2) | (1) | 6(1)
6(2) | (4) | 6(4)
6(2) | 5(1) | 5(1)
6(4) | (2) | 6(2)
6(4) | (2) | 6(2)
6(5) | (2) | 6(2)
6(6)(a) | (5) | 6(5)
6(7) | (5) | 6(5)
6(7) | (6) | 6(6)
6(8) | (7) | 6(7)
7(1) | 6(2) | 6(2)
7(1)(a) | 6(5) | 6(5)
7(1)(a) | (6) | 6(6)
7(2) | (1) | 7(1)
7(2)(b) | (a) | 7(2)(a)
7(3) | (2) | 7(2)
8(3) | (1) | 8(1)
8(4) | (1) | 8(1)
8(5)(b) | (a) | 8(5)(a)
8(6) | (5) | 8(5)
8(7) | (6) | 8(6)
8(12) | (6) | 8(6)
8(13) | (9) | 8(9)
8(13) | (12) | 8(12)
9(2)(e) | 8 | 8
10(2) | 5A | Part5A
10(3) | (1) | 10(1)
10(3) | 8 | 8
10(3) | 13 | 13
10(3) | 14 | 14
10(3) | 15 | 15
11(2) | (1) | 11(1)
11(3) | (2) | 11(2)
11(4) | (1) | 11(1)
12(2) | 13 | 13
12(3) | (4) | 12(4)
13(2) | (1) | 13(1)
13(4) | (3)(c) | 13(3)(c)
13(4) | (d) | 13(3)(d)
13(5) | (3) | 13(3)
14(1) | 13(2) | 13(2)
14(2) | (1) | 14(1)
15(2) | (1) | 15(1)
15(2)(a)(i) | (1) | 15(1)
15(2)(b) | (a)(ii) | 15(2)(a)(ii)
15(3) | (1) | 15(1)
15(3) | (2) | 15(2)
15(4) | (3) | 15(3)
16(1) | 14(2) | 14(2)
16(1) | 15(2) | 15(2)
16(2) | (3) | 16(3)
16(2) | (1) | 16(1)
16(2)(b) | (a) | 16(2)(a)
16(3) | (2) | 16(2)
18(2) | (1) | 18(1)
19(1)(a)(i) | 13(2) | 13(2)
19(1)(a)(i) | 14(1) | 14(1)
19(1)(a)(ii) | 14(2) | 14(2)
19(1)(b)(i) | 15(2)(a) | 15(2)(a)
19(1)(b)(ii) | 15(2)(b) | 15(2)(b)
19(2) | 14 | 14
19(2) | 15 | 15
19(2) | 16 | 16
19(2) | (1) | 19(1)
20(1) | (2) | 20(2)
20(1) | (3) | 20(3)
20(1)(b) | 13 | 13
20(1)(d) | (a) | 20(1)(a)
20(1)(d) | (b) | 20(1)(b)
20(1)(d) | (c) | 20(1)(c)
20(2) | (1) | 20(1)
20(2)(c) | (1) | 20(1)
20(2)(c) | (a) | 20(2)(a)
20(2)(c) | (b) | 20(2)(b)
20(2)(c) | (c) | 20(2)(c)
20(3) | (2) | 20(2)
20(4) | (1) | 20(1)
20(4) | (3) | 20(3)
21(2) | (1) | 21(1)
21(3) | (2) | 21(2)
21(4) | (2) | 21(2)
22(1) | (5) | 22(5)
22(1) | 23 | 23
22(1)(d) | (a) | 22(1)(a)
22(1)(d) | (b) | 22(1)(b)
22(1)(d) | (c) | 22(1)(c)
22(1)(d) | (d) | 22(1)(d)
22(3) | (2) | 22(2)
22(3) | (2) | 22(2)
23(3) | (2) | 23(2)
23(4) | (3) | 23(3)
24 | 22(7) | 22(7)
25(3) | (4) | 25(4)
25(5) | (4) | 25(4)
25(6) | (5)(d) | 25(5)(d)
26(2) | (1) | 26(1)
27(1) | 22(7) | 22(7)
27(1)(c) | 22(7) | 22(7)
27(1)(f) | 22(7) | 22(7)
27(1)(g) | (a) | 27(1)(a)
27(1)(g) | (b) | 27(1)(b)
27(1)(g) | (c) | 27(1)(c)
27(1)(g) | (d) | 27(1)(d)
27(1)(g) | (e) | 27(1)(e)
27(1)(g) | (a) | 27(1)(a)
27(1)(g) | (b) | 27(1)(b)
27(1)(g) | (c) | 27(1)(c)
27(1)(g) | (d) | 27(1)(d)
27(1)(g) | (2) | 27(2)
27(2) | (1)(a) | 27(1)(a)
27(2) | (b) | 27(1)(b)
27(2) | (c) | 27(1)(c)
27(2) | (d) | 27(1)(d)
27(3) | (1) | 27(1)
27(4) | (a) | 27(1)(a)
27(4) | (b) | 27(1)(b)
27(4) | (c) | 27(1)(c)
27(4) | (d) | 27(1)(d)
27(4) | (e) | 27(1)(e)
27(4) | (1) | 27(1)
27(4) | (5) | 27(5)
27(6)(a) | (1) | 27(1)
27(6)(b) | (5)(a)(iv) | 27(5)(a)(iv)
27(6)(b) | (b)(iv) | 27(5)(b)(iv)
27(7) | (3) | 27(3)
27(7) | 22(7) | 22(7)
27(7)(a) | 22(7) | 22(7)
27(8) | Fifth | Sch5
27(8) | 22(7) | 22(7)
27(9) | (7) | 27(7)
28(5) | (4)(c) | 28(4)(c)
28(5) | (d) | 28(4)(d)
28A(3) | (4) | 28A(4)
28A(3)(b)(iii) | (a) | 28A(3)(a)
28A(4) | (3) | 28A(3)
28A(5) | (3) | 28A(3)
28A(6)(a) | (1) | 28A(1)
28A(6)(a) | (2) | 28A(2)
28A(6)(b) | (2) | 28A(2)
29(1) | (3) | 29(3)
29(1)(a) | 22(7) | 22(7)
29(3) | 27(3) | 27(3)
29A(2) | 5 | Part5
29A(2) | 21 | 21
29A(2) | 27 | 27
29A(3) | (1) | 29A(1)
29A(4) | (3) | 29A(3)
29A(5) | (3) | 29A(3)
29A(5) | (1) | 29A(1)
29B | 29A | 29A
29B(b) | 29A(2) | 29A(2)
29B(b) | 27 | 27
31(1) | 32 | 32
32(1) | 31(1) | 31(1)
32(2) | (1) | 32(1)
32(2) | (4) | 32(4)
32(2) | 31(1) | 31(1)
32(4) | (2) | 32(2)
32(4) | (2) | 32(2)
32(5) | (2) | 32(2)
32(6)(a) | (5) | 32(5)
32(7) | (5) | 32(5)
32(7) | (6) | 32(6)
32(8) | (7) | 32(7)
33(1) | 32(2) | 32(2)
33(1)(a) | 32(5) | 32(5)
33(1)(a) | (6) | 32(6)
33(2) | (1) | 33(1)
33(2)(b) | (a) | 33(2)(a)
33(3) | (2) | 33(2)
35(2) | (1) | 35(1)
35(2) | 38 | 38
35(2) | 39 | 39
35(2) | 40 | 40
36(2) | (1) | 36(1)
36(3) | (2) | 36(2)
36(4) | (1) | 36(1)
37(2) | 38 | 38
37(3) | (4) | 37(4)
38(2) | (1) | 38(1)
38(2)(b) | (a)(ii) | 38(2)(a)(ii)
38(4) | (3)(c) | 38(3)(c)
38(4) | (d) | 38(3)(d)
38(5) | (3) | 38(3)
38(6) | Second | Sch2
39(1) | 38(2) | 38(2)
39(2) | (1) | 39(1)
40(2) | (1) | 40(1)
40(2)(a)(i) | (1) | 40(1)
40(2)(b) | (a)(ii) | 40(2)(a)(ii)
40(3) | (1) | 40(1)
40(3) | (2) | 40(2)
40(4) | (3) | 40(3)
41(1) | 39(2) | 39(2)
41(1) | 40(2) | 40(2)
41(2) | (3) | 41(3)
41(2) | (1) | 41(1)
41(2)(b) | (a) | 41(2)(a)
41(3) | (2) | 41(2)
43(2) | (1) | 43(1)
44(1)(a)(i) | 38(2) | 38(2)
44(1)(a)(i) | 39(1) | 39(1)
44(1)(a)(ii) | 39(2) | 39(2)
44(1)(b)(i) | 40(2)(a) | 40(2)(a)
44(1)(b)(ii) | 40(2)(b) | 40(2)(b)
44(2) | 39 | 39
44(2) | 40 | 40
44(2) | 41 | 41
44(2) | (1) | 44(1)
45(1) | (2) | 45(2)
45(1) | (3) | 45(3)
45(1)(b) | 38 | 38
45(1)(d) | (a) | 45(1)(a)
45(1)(d) | (b) | 45(1)(b)
45(1)(d) | (c) | 45(1)(c)
45(2) | (1) | 45(1)
45(2)(d) | (1) | 45(1)
45(2)(d) | (a) | 45(2)(a)
45(2)(d) | (b) | 45(2)(b)
45(2)(d) | (c) | 45(2)(c)
45(3) | (2) | 45(2)
45(4) | (1) | 45(1)
45(4) | (3) | 45(3)
46(1)(e) | (2) | 46(2)
46(2) | (1) | 46(1)
46(3) | (2) | 46(2)
46(3)(a) | (b) | 46(2)(b)
46(3)(b) | (c) | 46(2)(c)
46(3)(c) | (d) | 46(2)(d)
46(4) | (1) | 46(1)
46(5) | (4) | 46(4)
46(6) | (4) | 46(4)
46(7) | (1) | 46(1)
46(7) | (2)(c) | 46(2)(c)
46(7) | (2)(b) | 46(2)(b)
46(7) | (d) | 46(2)(d)
46(8) | (7) | 46(7)
46(8) | (5) | 46(5)
46(8) | (6) | 46(6)
46(8) | (4) | 46(4)
46(9) | (4) | 46(4)
46(9) | (8) | 46(8)
47(1) | (3) | 47(3)
47(1) | (6) | 47(6)
47(1) | 49 | 49
47(1)(b) | (2) | 47(2)
47(2) | (1) | 47(1)
47(2)(a) | Second | Sch2
47(2)(a) | 2(a) | Sch4:2(a)
47(2)(a) | Fourth | Sch4
47(2)(b) | Second | Sch2
47(2)(b)(i) | 2(b) | Sch4:2(b)
47(2)(b)(i) | Fourth | Sch4
47(2)(b)(ii) | 2(c) | Sch4:2(c)
47(2)(b)(ii) | Fourth | Sch4
47(2)(b)(iii) | (i) | 47(2)(b)(i)
47(2)(b)(iii) | (ii) | 47(2)(b)(ii)
47(2)(c) | Second | Sch2
47(2)(c) | 2(d) | Sch4:2(d)
47(2)(c) | Fourth | Sch4
47(2)(d) | Second | Sch2
47(2)(d)(i) | 2(e)(i) | Sch4:2(e)(i)
47(2)(d)(i) | Fourth | Sch4
47(2)(d)(ii) | 2(e)(ii) | Sch4:2(e)(ii)
47(2)(d)(ii) | Fourth | Sch4
47(2)(d)(iii) | 2(e)(iii) | Sch4:2(e)(iii)
47(2)(d)(iii) | Fourth | Sch4
47(3) | (4) | 47(4)
47(3) | (1) | 47(1)
47(3)(d) | (a) | 47(3)(a)
47(3)(d) | (b) | 47(3)(b)
47(3)(d) | (c) | 47(3)(c)
47(4) | (3)(d) | 47(3)(d)
47(5) | (2) | 47(2)
47(6) | (2) | 47(2)
48A(1) | (2) | 48A(2)
48A(1) | (4) | 48A(4)
48A(1) | (5) | 48A(5)
48A(1) | (6) | 48A(6)
48A(1) | 49 | 49
48A(2) | (1) | 48A(1)
48A(3) | (1) | 48A(1)
48A(4) | (5) | 48A(5)
48A(4) | (1) | 48A(1)
48A(4)(d) | (a) | 48A(4)(a)
48A(4)(d) | (b) | 48A(4)(b)
48A(4)(d) | (c) | 48A(4)(c)
48A(5) | (4)(d) | 48A(4)(d)
48A(6) | (1) | 48A(1)
49(2) | (1) | 49(1)
49(3) | (2) | 49(2)
50 | 48(2) | 48(2)
50A(1) | 46(1) | 46(1)
50A(4) | (3) | 50A(3)
51(3) | (4) | 51(4)
51(5) | (4) | 51(4)
52(1)(g) | (a) | 52(1)(a)
52(1)(g) | (b) | 52(1)(b)
52(1)(g) | (c) | 52(1)(c)
52(1)(g) | (d) | 52(1)(d)
52(1)(g) | (a) | 52(1)(a)
52(1)(g) | (b) | 52(1)(b)
52(1)(g) | (c) | 52(1)(c)
52(1)(g) | (2) | 52(2)
52(2) | (1)(a) | 52(1)(a)
52(2) | (b) | 52(1)(b)
52(2) | (c) | 52(1)(c)
52(3) | (1) | 52(1)
52(4) | (a) | 52(1)(a)
52(4) | (b) | 52(1)(b)
52(4) | (c) | 52(1)(c)
52(4) | (d) | 52(1)(d)
52(4) | (1) | 52(1)
52(6)(a) | (1) | 52(1)
52(6)(b) | (5)(a)(iv) | 52(5)(a)(iv)
52(6)(b) | (b)(iv) | 52(5)(b)(iv)
52(7) | (3) | 52(3)
52(8) | Fifth | Sch5
52(9) | (7) | 52(7)
53(5) | (4)(c) | 53(4)(c)
53(5) | (d) | 53(4)(d)
54(1) | 46 | 46
54(1)(b) | (2) | 54(2)
54(2) | (1) | 54(1)
54(3) | (1) | 54(1)
54(3) | 46 | 46
54(6) | (4) | 54(4)
54(6) | (5) | 54(5)
54(7) | (4) | 54(4)
54(7) | (5) | 54(5)
54(8) | (4) | 54(4)
54(8) | (5) | 54(5)
54(8) | Third | Sch3
54A(3) | (4) | 54A(4)
54A(3)(b)(iii) | (a) | 54A(3)(a)
54A(4) | (3) | 54A(3)
54A(5) | (3) | 54A(3)
54A(6)(a) | (1) | 54A(1)
54A(6)(a) | (2) | 54A(2)
54A(6)(b) | (2) | 54A(2)
55(1) | (3) | 55(3)
55(1)(a)(iv) | (i) | 55(1)(a)(i)
55(1)(a)(iv) | (ii) | 55(1)(a)(ii)
55(1)(a)(iv) | (iii) | 55(1)(a)(iii)
55(3) | 52(3) | 52(3)
55(4) | 48(2) | 48(2)
57(2) | (1) | 57(1)
57(4) | (3) | 57(3)
57(5) | 9(5) | 9(5)
57(5) | 34(5) | 34(5)
57(5) | (6) | 34(6)
57(5) | 77 | 77
63(2) | (1) | 63(1)
63(2)(e)(i) | 22(7) | 22(7)
64(3) | (1) | 64(1)
64(4) | (2) | 64(2)
66(2) | (1) | 66(1)
67(2) | (1) | 67(1)
68(2) | (1) | 68(1)
68(3) | (1) | 68(1)
68(4) | (1) | 68(1)
69(2) | (1) | 69(1)
69(3) | (1) | 69(1)
71(1) | (2) | 71(2)
71(1) | (3) | 71(3)
71(2) | (1) | 71(1)
71(2)(a) | 6(8) | 6(8)
71(2)(a) | 32(8) | 32(8)
71(2)(b) | (1) | 71(1)
71(3) | 66 | 66
71(3) | (1) | 71(1)
74 | Sixth | Sch6
75 | Seventh | Sch7
77(2) | (1) | 77(1)
77(3) | (1) | 77(1)
77(3) | (2) | 77(2)
79A(1) | (2) | 79A(2)
79A(1) | 79(d) | 79(d)
79A(1) | (e) | 79(e)
79A(1) | (f) | 79(f)
79A(2) | (1) | 79A(1)
79A(2) | 79(b) | 79(b)
79A(2) | (c) | 79(c)
80(4) | (1) | 80(1)
80(4) | (2) | 80(2)
81(3) | (2) | 81(2)
81(4) | (1) | 81(1)
81(4) | (3)(a) | 81(3)(a)
82(3) | (1) | 82(1)
82(3) | (2) | 82(2)
83(5) | (2) | 83(2)
83(5) | (4) | 83(4)
84(3) | (2) | 84(2)
84(5) | (1) | 84(1)
85(2) | (1) | 85(1)
85(3) | (2) | 85(2)
86(4) | 85 | 85
86(6)(d) | (8) | 86(8)
86(9) | (6) | 86(6)
87(2) | (1) | 87(1)
88 | 58 | 58
88 | 59 | 59
88 | 60 | 60
88 | 62 | 62
88 | 79 | 79
88 | 56 | 56
90(1) | Fifth | Sch5
90(1) | Sixth | Sch6
90(1) | Seventh | Sch7
90(2) | (1) | 90(1)
90(3) | (1) | 90(1)
92(1) | 6(2) | 6(2)
92(1) | 6(5) | 6(5)
92(2) | 9(1) | 9(1)
92(3) | 11 | 11
92(4) | 56 | 56
92(5)(a) | 62 | 62
92(6) | (8) | 92(8)
92(7) | 12 | 12
92(7) | 14 | 14
92(7) | 16 | 16
92(7) | 17 | 17
92(7) | 18 | 18
92(8) | (7) | 92(7)
92(9) | 19 | 19
92(11) | (10) | 92(10)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Insurance Act 1966. -/
noncomputable def toInsuranceAct : Tree Ref := refs% "
Sch3:5(d)(i) | 17 | 17
Sch3:6(b) | 17 | 17
Sch3:6(d)(i) | 17 | 17
2(1) | First | Sch1
2(1)(b) | 2 | 2
2(1)(b) | 2 | 2
2(1)(c) | 3 | 3
2(1)(c) | 4(3) | 4(3)
2(1)(c) | 17 | 17
2(1)(d) | First | Sch1
2(1)(c) | First | Sch1
2(1)(c) | First | Sch1
2(1)(b) | First | Sch1
2(1)(a) | 11 | 11
2(1)(b) | 11 | 11
2(1)(c) | 11 | 11
2(1)(a) | 132(2) | 132(2)
34(1)(a) | 16 | 16
34(1)(b) | 16 | 16
34(2)(a) | 16 | 16
34(2)(b) | 16 | 16
34(3)(a) | 16 | 16
34(3)(b) | 16 | 16
55(1)(b) | 123 | 123
55(1)(d) | 123 | 123"

theorem toInsuranceAct_checked : Checked provisions InsuranceAct.provisions toInsuranceAct .nil :=
  checked InsuranceAct.sorted (by decide +kernel)

/-- To Public Trustee Act 1915. -/
noncomputable def toPublicTrusteeAct : Tree Ref := refs% "
Sch5:2(b) | 10(3) | 10(3)
Sch5:2(c) | 21 | 21"

theorem toPublicTrusteeAct_checked : Checked provisions PublicTrusteeAct.provisions toPublicTrusteeAct .nil :=
  checked PublicTrusteeAct.sorted (by decide +kernel)

/-- To Monetary Authority of Singapore Act 1970. -/
noncomputable def toMonetaryAuthorityOfSingaporeAct : Tree Ref := refs% "
2(1) | 3 | 3
2(1)(b) | 99 | 99
2(1)(b) | 98 | 98
2(1)(d) | 99(2) | 99(2)
10(2) | 5B | Part4BDiv5B
10(2) | 4B | Part4B
28A(1)(b) | 54(4) | 54(4)
46(1)(e) | 4B | Part4B
54A(1)(b) | 54(4) | 54(4)"

theorem toMonetaryAuthorityOfSingaporeAct_checked : Checked provisions MonetaryAuthorityOfSingaporeAct.provisions toMonetaryAuthorityOfSingaporeAct .nil :=
  checked MonetaryAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Banking Act 1970. -/
noncomputable def toBankingAct : Tree Ref := refs% "
2(1) | 2(1) | 2(1)
2(1)(b) | 4B | 4B
2(1)(b) | 7 | 7
2(1)(f) | 2(1) | 2(1)
2(1)(f) | 2(1) | 2(1)
2(1)(f) | 2(1) | 2(1)
29(1)(b) | 62 | 62
29(1)(d) | 62 | 62"

theorem toBankingAct_checked : Checked provisions BankingAct.provisions toBankingAct .nil :=
  checked BankingAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2(1)(b) | 4(1) | 4(1)
2(1)(b) | 4(1) | 4(1)
59(5) | 4(1) | 4(1)
59(5) | 81 | 81
92(11) | 25(2) | 25(2)
92(11) | (3) | 25(3)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Central Provident Fund Act 1953. -/
noncomputable def toCentralProvidentFundAct : Tree Ref := refs% "
2(1)(c)(ii) | 77(1) | 77(1)"

theorem toCentralProvidentFundAct_checked : Checked provisions CentralProvidentFundAct.provisions toCentralProvidentFundAct .nil :=
  checked CentralProvidentFundAct.sorted (by decide +kernel)

/-- To Electronic Transactions Act 2010. -/
noncomputable def toElectronicTransactionsAct : Tree Ref := refs% "
2(1)(b) | 2 | 2"

theorem toElectronicTransactionsAct_checked : Checked provisions ElectronicTransactionsAct.provisions toElectronicTransactionsAct .nil :=
  checked ElectronicTransactionsAct.sorted (by decide +kernel)

/-- To Finance Companies Act 1967. -/
noncomputable def toFinanceCompaniesAct : Tree Ref := refs% "
2(1)(c) | 2 | 2
29(1)(b) | 44A | 44A
29(1)(d) | 44A | 44A"

theorem toFinanceCompaniesAct_checked : Checked provisions FinanceCompaniesAct.provisions toFinanceCompaniesAct .nil :=
  checked FinanceCompaniesAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
2(1)(d) | 2(1) | 2(1)
28(5) | 197(4) | 197(4)
28(5) | (7) | 197(7)
28(5) | (8) | 197(8)
28(5) | (9) | 197(9)
28(5) | (10) | 197(10)
53(5) | 197(4) | 197(4)
53(5) | (7) | 197(7)
53(5) | (8) | 197(8)
53(5) | (9) | 197(9)
53(5) | (10) | 197(10)"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Co-Operative Societies Act 1979. -/
noncomputable def toCoOperativeSocietiesAct : Tree Ref := refs% "
2(1)(b)(vii) | 89(1) | 89(1)
46(1)(c) | 89(1) | 89(1)"

theorem toCoOperativeSocietiesAct_checked : Checked provisions CoOperativeSocietiesAct.provisions toCoOperativeSocietiesAct .nil :=
  checked CoOperativeSocietiesAct.sorted (by decide +kernel)

/-- To Income Tax Act 1947. -/
noncomputable def toIncomeTaxAct : Tree Ref := refs% "
2(1)(d) | 2(1) | 2(1)"

theorem toIncomeTaxAct_checked : Checked provisions IncomeTaxAct.provisions toIncomeTaxAct .nil :=
  checked IncomeTaxAct.sorted (by decide +kernel)

/-- To Conveyancing and Law of Property Act 1886. -/
noncomputable def toConveyancingAndLawOfPropertyAct : Tree Ref := refs% "
2(1)(b) | 73 | 73"

theorem toConveyancingAndLawOfPropertyAct_checked : Checked provisions ConveyancingAndLawOfPropertyAct.provisions toConveyancingAndLawOfPropertyAct .nil :=
  checked ConveyancingAndLawOfPropertyAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch5:2(b) | rule 22 | subsidiary
Sch5:2(c) | rule 22 | subsidiary
22(7)(b) | Order 49 | subsidiary
22(7)(b) | Rule 1 | subsidiary
92(1) | 6(2) | earlierLaw
92(2) | 9(1) | earlierLaw
92(3) | 11 | earlierLaw
92(4) | 12 | earlierLaw
92(5) | 12 | earlierLaw
92(5) | 18 | earlierLaw
92(6) | 23 | earlierLaw
92(9) | 23 | earlierLaw"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨1143, 619, 0, 12, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toInsuranceAct.size + toPublicTrusteeAct.size + toMonetaryAuthorityOfSingaporeAct.size + toBankingAct.size + toCompaniesAct.size + toCentralProvidentFundAct.size + toElectronicTransactionsAct.size + toFinanceCompaniesAct.size + toInsolvencyRestructuringAndDissolutionAct.size + toCoOperativeSocietiesAct.size + toIncomeTaxAct.size + toConveyancingAndLawOfPropertyAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toInsuranceAct_checked
#print axioms toPublicTrusteeAct_checked
#print axioms toMonetaryAuthorityOfSingaporeAct_checked
#print axioms toBankingAct_checked
#print axioms toCompaniesAct_checked
#print axioms toCentralProvidentFundAct_checked
#print axioms toElectronicTransactionsAct_checked
#print axioms toFinanceCompaniesAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toCoOperativeSocietiesAct_checked
#print axioms toIncomeTaxAct_checked
#print axioms toConveyancingAndLawOfPropertyAct_checked

end Law.DepositInsuranceAndPolicyOwnersProtectionSchemesAct
