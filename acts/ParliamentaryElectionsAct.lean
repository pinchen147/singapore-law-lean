import Law
import Tables.ParliamentaryElectionsAct
import Tables.PoliticalDonationsAct
import Tables.NationalRegistrationAct
import Tables.PresidentialElectionsAct
import Tables.ConstitutionOfTheRepublicOfSingapore
import Tables.ElectronicTransactionsAct
import Tables.CriminalProcedureCode
import Tables.PublicOrderAct
import Tables.CriminalLawTemporaryProvisionsAct
import Tables.PenalCode
import Tables.AdministrationOfJusticeProtectionAct
import Tables.SupremeCourtOfJudicatureAct
/-! Parliamentary Elections Act 1954. 2020 Revised Edition. 831 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ParliamentaryElectionsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 24(2) | 24(2)
Sch1 | 24(1) | 24(1)
Sch1:(date) | the Schedule | Sch1
Sch1:(date) | the Schedule | Sch1
Sch1:(date) | 34(6)(d) | 34(6)(d)
Sch1:(date) | 34A(6)(d) | 34A(6)(d)
Sch1:(date) | the Schedule | Sch1
Sch2 | 11(2) | 11(2)
Sch2 | 11(6) | 11(6)
Sch2 | 11(8A) | 11(8A)
Sch2 | 13(1) | 13(1)
Sch2 | 20A(2) | 20A(2)
Sch2 | 25 | 25
Sch2 | the Schedule | Sch2
Sch2:(e) | 27B(3)(c) | 27B(3)(c)
Sch2:(e) | 27(2) | 27(2)
Sch2:(b) | 27B(2) | 27B(2)
Sch2:(b) | 34(6) | 34(6)
Sch2:(b) | 34A(6) | 34A(6)
Sch2:(b) | 40(3A) | 40(3A)
Sch2:(b) | 40(3A) | 40(3A)
Sch2:(b) | 44(1) | 44(1)
Sch2:(b) | 46(1) | 46(1)
Sch2:(b) | 49(7A)(b) | 49(7A)(b)
Sch2:(b) | 51 | 51
Sch2:(b) | 56(1) | 56(1)
Sch2:(b) | 56 | 56
Sch2:(b) | 56 | 56
Sch2:56(1) | First | Sch1
Sch2:56(2) | (1) | Sch2:56(1)
Sch2:56(3) | (3A) | Sch2:56(3A)
Sch2:56(7) | 74(1) | 74(1)
Sch2:56(7) | (2) | 74(2)
Sch2:56(2) | 83(2) | 83(2)
Sch2:2 | 83 | 83
Sch2:3(c)(ii) | (i) | Sch2:3(c)(i)
Sch2:3(c)(ii) | 83(2) | 83(2)
Sch2:2 | 83 | 83
Sch2:3(c)(ii) | (i) | Sch2:3(c)(i)
Sch3 | 69(1) | 69(1)
Sch3 | (3) | 69(3)
Sch4 | 100(2) | 100(2)
Sch4:2 | 90 | 90
Sch4:2 | 90 | 90
Sch4:2 | 90 | 90
Sch4:2 | 90 | 90
Sch4:2 | 90 | 90
Sch4:3 | 90 | 90
Sch4:4(1) | 90 | 90
Sch4:4(3) | 90 | 90
Sch4:5(1) | 90 | 90
Sch4:5(1)(a) | 93 | 93
Sch4:6 | 90 | 90
Sch4:7 | 90 | 90
Sch4:9(1) | 90 | 90
Sch4:10(1) | 90 | 90
Sch4:11(1) | 90 | 90
Sch4:12 | 90 | 90
Sch4:13(1) | 90 | 90
Sch4:13(2A) | (2) | Sch4:13(2)
Sch4:13(4) | 90 | 90
Sch4:13(4) | 90 | 90
Sch4:13(5) | (4) | Sch4:13(4)
Sch4:13(5) | 90 | 90
Sch4:14(3) | 90 | 90
Sch4:15(3) | 90 | 90
Sch4:16(1) | 90 | 90
Sch4:16(2)(b) | (1) | Sch4:16(1)
Sch4:16(2)(c) | 90 | 90
Sch4:16(2)(c) | 90 | 90
Sch4:17 | 90 | 90
Sch4:17 | 90 | 90
Sch4:18(1) | 90 | 90
Sch4:18(3) | 90 | 90
Sch4:19 | 90 | 90
Sch4:20 | 90 | 90
Sch4:21(1) | 90 | 90
Sch4:21(2) | 92(1) | 92(1)
Sch4:21(3) | (2) | Sch4:21(2)
Sch4:21(3) | 90 | 90
Sch4:21A | 97 | 97
Sch4:21A | 90 | 90
Sch4:21A | 90 | 90
Sch4:22(1) | 90 | 90
Sch4:23(2)(a) | 90 | 90
Sch4:23(2)(b) | 90 | 90
Sch4:24 | 90 | 90
Sch4:24 | 90 | 90
Sch4:24 | 90 | 90
Sch4:25 | 90 | 90
Sch4:26(2) | 90 | 90
Sch4:27(1) | 90 | 90
Sch4:27(1) | 90 | 90
Sch4:27(2) | (1) | Sch4:27(1)
Sch4:27(3) | 90 | 90
Sch4:27(3) | 90 | 90
Sch4:27(4) | (1) | Sch4:27(1)
Sch4:27(4) | (2) | Sch4:27(2)
Sch4:27(4) | (3) | Sch4:27(3)
Sch4:27(5) | 90 | 90
Sch4:27(5) | 90 | 90
Sch4:28(1) | 90 | 90
Sch4:28(2) | 90 | 90
Sch4:29(1) | 90 | 90
Sch4:29(1) | 90 | 90
Sch4:29(2) | 90 | 90
Sch4:29(3) | 90 | 90
Sch4:29(3) | 90 | 90
Sch4:29(3) | 90 | 90
Sch4:30(1) | 90 | 90
Sch4:30(2) | 90 | 90
Sch4:30(3) | 90 | 90
Sch4:30(4) | 90 | 90
Sch4:30(4) | 90 | 90
Sch4:30(4) | 90 | 90
Sch4:31 | 90 | 90
Sch4:31 | 90 | 90
Sch4:31 | 90 | 90
Sch4:32(1) | 90 | 90
Sch4:32(2) | 90 | 90
Sch4:32A(1) | 90 | 90
Sch4:32A(2) | (1) | Sch4:32A(1)
Sch4:32A(3) | 90 | 90
Sch4:33 | 90 | 90
Sch4:33(b) | 90 | 90
Sch4:34(3) | 90 | 90
2(1)(b) | 8 | 8
2(1)(b) | 27B | 27B
2(1)(b) | 8A(1)(a) | 8A(1)(a)
2(1)(b) | 36A(2) | 36A(2)
2(1)(b)(iii) | 10(4) | 10(4)
2(1)(b)(iii) | 9 | 9
2(1)(b)(iii) | 36A | 36A
2(1)(b)(iii) | 62(5) | 62(5)
2(1)(b)(iii) | 3 | 3
2(1)(b)(iii) | 3 | 3
2(1)(b)(iii) | 12 | 12
2(2)(b) | (a) | 2(1)(a)
2(2)(b) | (b) | 2(1)(b)
4(2) | (1) | 4(1)
5(1) | 6 | 6
5(1) | 7 | 7
5(1A) | (1)(b) | 5(1)(b)
5(3) | (2) | 5(2)
5(4) | (1) | 5(1)
5(4) | (1A) | 5(1A)
5(4) | (2) | 5(2)
5(5) | (4) | 5(4)
6(1)(d) | 55 | 55
6(1)(g) | 13(3) | 13(3)
6(1)(g) | 43(5) | 43(5)
6(1)(g) | 43(8) | 43(8)
6(1)(g) | (8A) | 43(8A)
6(1A) | (1) | 6(1)
6(1A) | 5(1A) | 5(1A)
6(2) | (1)(b) | 6(1)(b)
6(3) | (1)(a)(ii) | 6(1)(a)(ii)
7(3) | (2) | 7(2)
7(3) | 79 | 79
8(2) | (1) | 8(1)
8A(3) | (1)(b)(i) | 8A(1)(b)(i)
9(1)(d)(i) | (c) | 9(1)(c)
9(2) | (1)(c) | 9(1)(c)
9(2) | (d) | 9(1)(d)
9(3) | (1) | 9(1)
9(3) | 20(1) | 20(1)
10(1) | 8 | 8
10(1) | 5 | 5
10(1) | 6 | 6
10(1A) | (1) | 10(1)
11(2) | (1) | 11(1)
11(2) | First | Sch1
11(2A) | (2) | 11(2)
11(2A) | 10(3) | 10(3)
11(2B) | (1) | 11(1)
11(2B) | 13A | 13A
11(4) | 12 | 12
11(5) | First | Sch1
11(6) | First | Sch1
11(6) | (2A) | 11(2A)
11(8) | (9C) | 11(9C)
11(8A) | First | Sch1
11(9B) | (9) | 11(9)
11(9B)(b)(i) | 5(4) | 5(4)
11(9B)(b)(ii) | 5(4) | 5(4)
11(9C) | (8) | 11(8)
11(9C) | (10) | 11(10)
11(9C) | (9B)(b) | 11(9B)(b)
11(10) | (9C) | 11(9C)
11(14) | 12 | 12
13(1) | First | Sch1
13(1A) | 12 | 12
13(2A) | (2) | 13(2)
13(3) | (1) | 13(1)
13(3) | (1A) | 13(1A)
13(3) | (2) | 13(2)
13(4) | 24 | 24
13(4A) | (4) | 13(4)
13(5) | (4) | 13(4)
13(5) | (4A) | 13(4A)
13(5A) | (5) | 13(5)
13(6) | (7) | 13(7)
13(6) | (4) | 13(4)
13(7) | 24 | 24
13(7) | (6)(b) | 13(6)(b)
13A(2) | (1) | 13A(1)
13A(3)(a) | (3A)(a) | 13A(3A)(a)
13A(3A) | 13 | 13
13A(3A)(a) | (1) | 13A(1)
13A(3A)(b) | (3)(a) | 13A(3)(a)
13A(3A)(c) | (3)(b) | 13A(3)(b)
13A(3A)(d) | (1) | 13A(1)
13A(3A)(d) | (3) | 13A(3)
13A(3AA) | (1) | 13A(1)
13A(3AA) | (3) | 13A(3)
13A(3AA) | (3A) | 13A(3A)
13A(4) | 10 | 10
13A(4) | 14 | 14
13A(5) | (2)(ca)(ii) | 13A(2)(ca)(ii)
13A(6)(a) | 24 | 24
14(2A) | (2) | 14(2)
14(4) | (2A) | 14(2A)
14(5) | (4) | 14(4)
14(5) | (2A) | 14(2A)
15(1) | 5 | 5
15(1) | 6 | 6
15(2) | (1) | 15(1)
16 | 11 | 11
16 | 12 | 12
17(1) | 13(1) | 13(1)
17(1) | (1A) | 13(1A)
17(2) | 13(2) | 13(2)
17(2) | (7) | 13(7)
18(1) | 14 | 14
19(2) | (1) | 19(1)
20(2)(a) | 10(1) | 10(1)
20(2A) | 13 | 13
20(2A) | 17 | 17
20(2A) | 43 | 43
20(3) | 8 | 8
20(3) | 8(1) | 8(1)
20(3) | 10 | 10
20A(1)(b) | 8 | 8
20A(1)(d) | 9(1) | 9(1)
20A(2) | (1)(a) | 20A(1)(a)
20A(2) | (b) | 20A(1)(b)
20A(2) | 10 | 10
20A(2) | (3) | 20A(3)
20A(2) | First | Sch1
20A(4) | (3) | 20A(3)
20A(4)(b) | 13 | 13
20A(4)(b) | 17 | 17
20A(4)(b) | 43 | 43
21(4) | 13A(1) | 13A(1)
21(4) | 13A(3A)(b) | 13A(3A)(b)
21(4)(a) | 13A(2) | 13A(2)
21A(2) | (3) | 21A(3)
21A(3) | (2) | 21A(2)
21A(3)(b) | (1)(c) | 21A(1)(c)
21A(4) | (1) | 21A(1)
21A(4) | (2) | 21A(2)
22(1) | (2) | 22(2)
22(2) | 8A(1)(a) | 8A(1)(a)
23(1) | 3 | 3
23(1B) | (1) | 23(1)
23(3) | (2) | 23(2)
24(2) | First | Sch1
24(2A) | (1) | 24(1)
25 | First | Sch1
26(1) | 34(8) | 34(8)
26(1) | (9) | 34(9)
26(1) | 34A(8) | 34A(8)
26(3) | (1) | 26(1)
26(3) | 24 | 24
26(3) | 25 | 25
27(2) | First | Sch1
27(3A) | (2)(d) | 27(2)(d)
27(3A) | (3) | 27(3)
27(4) | 25 | 25
27A(2) | 8A(1)(a) | 8A(1)(a)
27A(3) | (4) | 27A(4)
27A(3) | 8A(1)(a) | 8A(1)(a)
27A(4)(a) | 8A(1)(b)(i) | 8A(1)(b)(i)
27A(4)(b) | 8A(1)(b)(ii) | 8A(1)(b)(ii)
27A(5) | 25 | 25
27A(5)(a) | 8A(1)(b)(i) | 8A(1)(b)(i)
27A(5)(b) | 8A(1)(b)(ii) | 8A(1)(b)(ii)
27A(6) | (5) | 27A(5)
27A(8) | 27C | 27C
27A(8) | 27C | 27C
27B(1) | 27A | 27A
27B(2) | First | Sch1
27B(3)(c)(i) | 8A(1)(b)(i) | 8A(1)(b)(i)
27B(3)(c)(ii) | 8A(1)(b)(ii) | 8A(1)(b)(ii)
27B(3)(c)(ii) | 27A(6) | 27A(6)
27B(3A) | (2)(d) | 27B(2)(d)
27B(3A) | (3) | 27B(3)
27B(4) | 25 | 25
27B(5) | 27A | 27A
27B(5) | 32 | 32
27B(6) | 27 | 27
27C(1) | 27A | 27A
27C(1)(a) | 8A(1)(b)(i) | 8A(1)(b)(i)
27C(1)(b) | 8A(1)(b)(ii) | 8A(1)(b)(ii)
28(1) | (2) | 28(2)
28(1) | 24 | 24
28(1) | (1AA) | 28(1AA)
28(1AA) | (1) | 28(1)
28(1A) | (1) | 28(1)
28(1A) | 32 | 32
28(2) | (1) | 28(1)
28(3) | 32 | 32
28(4) | (4A) | 28(4A)
28(4) | (1) | 28(1)
28(7) | 25 | 25
28(7) | (1) | 28(1)
29(1) | 27A(6) | 27A(6)
29A(1) | (3) | 29A(3)
29A(1)(b) | 29 | 29
29A(1)(b) | 30 | 30
29A(2) | (3) | 29A(3)
29A(2) | (1) | 29A(1)
29A(2) | 30 | 30
29A(3) | (1) | 29A(1)
29A(4) | 103 | 103
30(1)(d) | 27A | 27A
30(1)(d) | 28 | 28
30(1A) | (4) | 30(4)
30(2)(a) | (3) | 30(3)
30(2)(b) | 8A(1)(b) | 8A(1)(b)
30(2)(b) | 27A(4) | 27A(4)
30(2)(b) | 27B(3)(c) | 27B(3)(c)
30(2)(b) | 27A(6) | 27A(6)
30(4) | (1) | 30(1)
30(6) | 90 | 90
31(1) | (2) | 31(2)
31(1) | 29 | 29
31(1) | 29A | 29A
31(1) | 30 | 30
31(1) | 32 | 32
31(2)(c)(i) | 27A(3) | 27A(3)
31(2)(c)(iii) | 27A(6)(b) | 27A(6)(b)
31(2)(c)(iii) | 8A(1)(b) | 8A(1)(b)
31(3) | (2) | 31(2)
32A(2) | (1) | 32A(1)
33(2) | 29 | 29
33(2) | 30 | 30
33(2) | (1) | 33(1)
34(2) | (1) | 34(1)
34(3) | (1A) | 34(1A)
34(6) | First | Sch1
34(7) | (6)(d) | 34(6)(d)
34(9) | (8) | 34(8)
34A(2) | (1) | 34A(1)
34A(3) | (1A) | 34A(1A)
34A(6) | First | Sch1
34A(7) | (6)(d) | 34A(6)(d)
34A(8A) | (8) | 34A(8)
34A(9) | 34 | 34
36A(2)(b)(iii) | 2(1) | 2(1)
37(2) | (1) | 37(1)
37(9) | (7) | 37(7)
37(9) | (8) | 37(8)
38(1) | (2) | 38(2)
38(3) | (2) | 38(2)
38(4) | 5 | 5
38(4) | 6 | 6
38(5) | (4) | 38(4)
38(6) | 7 | 7
39(1) | (1A) | 39(1A)
39(1) | (2A) | 39(2A)
39(2) | (1A) | 39(1A)
39(2A) | 7 | 7
39(2A) | 13A | 13A
39(3) | 50C(3)(b) | 50C(3)(b)
39(3) | 56C | 56C
39(3) | 56DA | 56DA
39(3) | 34 | 34
39(3) | 34A | 34A
39(6) | 64(1) | 64(1)
39(7A) | (7) | 39(7)
39(7B) | (7) | 39(7)
39A(1) | 7 | 7
39A(1)(a) | 13A | 13A
39A(1)(b) | 36A(1) | 36A(1)
39A(3) | (4) | 39A(4)
39A(5) | (4) | 39A(4)
40(2)(a) | 105 | 105
40(2A) | (2) | 40(2)
40(3)(a) | 105 | 105
40(3A) | First | Sch1
40A(3) | (1)(a) | 40A(1)(a)
40A(3) | (b) | 40A(1)(b)
40A(4) | (1)(a) | 40A(1)(a)
40A(4) | (b) | 40A(1)(b)
41(3) | (2) | 41(2)
41(4) | (2) | 41(2)
41(4) | (3) | 41(3)
41(4) | (2) | 41(2)
42(3) | (3AA) | 42(3AA)
42(7) | Second | Sch2
42(8) | Second | Sch2
43(3) | 49(9) | 49(9)
43(3) | (12) | 49(12)
43(3) | (2) | 43(2)
43(4) | (2) | 43(2)
43(7) | (6) | 43(6)
43(8) | (7) | 43(7)
43(8A) | (8) | 43(8)
43(9) | (8) | 43(8)
43(9) | (8A) | 43(8A)
43(9) | (11) | 43(11)
43(10) | (8) | 43(8)
43(10) | (8A) | 43(8A)
43(11) | 24 | 24
44(1) | First | Sch1
44(3) | (1) | 44(1)
44(4) | (1) | 44(1)
46(1) | First | Sch1
47(2) | (1) | 47(1)
48A(1)(b) | (a) | 48A(1)(a)
48A(3) | (1) | 48A(1)
48A(3) | (2) | 48A(2)
48A(4) | 56C | 56C
48A(5) | 56C | 56C
49(1) | (2) | 49(2)
49(2A)(b)(i) | 48 | 48
49(6) | 90 | 90
49(7) | 49B | 49B
49(7A) | 49B | 49B
49(7C) | (7B) | 49(7B)
49(7E) | (7D) | 49(7D)
49(7E) | 49B | 49B
49(8) | 49B | 49B
49(9) | (7) | 49(7)
49(9) | (7E) | 49(7E)
49(9)(d) | (10) | 49(10)
49(11) | (10) | 49(10)
49(11) | 90 | 90
49(12) | (9) | 49(9)
49A(1) | 56DB | 56DB
49A(1)(b) | (2) | 49A(2)
49A(2)(a) | 49(7)(b) | 49(7)(b)
49A(2)(a) | (7E)(b) | 49(7E)(b)
49A(2)(b) | (1)(a) | 49A(1)(a)
49A(2A) | (2) | 49A(2)
49A(2A)(a) | (2B) | 49A(2B)
49A(2A)(a) | (b)(ii) | 49A(2A)(b)(ii)
49A(2B) | (2A)(a) | 49A(2A)(a)
49A(3) | (1) | 49A(1)
49A(4) | 49 | 49
49A(5) | 49(7)(b) | 49(7)(b)
49A(5) | (7E)(b) | 49(7E)(b)
49A(6) | (5) | 49A(5)
49A(6)(d) | 49(10) | 49(10)
49B(2) | (1) | 49B(1)
49B(2)(b) | 49(7D) | 49(7D)
49B(3) | 49 | 49
49B(3) | 50 | 50
49B(4) | 49(7)(b) | 49(7)(b)
49B(4) | (7E)(b) | 49(7E)(b)
50(2) | (2A) | 50(2A)
50(4) | 90 | 90
50A(1) | 24 | 24
50A(2) | (1) | 50A(1)
50A(3) | (1) | 50A(1)
50A(3) | 34(6) | 34(6)
50B(1) | 34(6) | 34(6)
50B(1)(a) | (2) | 50B(2)
50B(2) | 50A(1) | 50A(1)
50B(3) | (2) | 50B(2)
50C(1) | 34(6) | 34(6)
50C(1)(a) | 50B(2) | 50B(2)
50D(1) | 50B | 50B
50D(1) | 50C | 50C
50D(1) | 35 | 35
50D(1) | 51 | 51
51 | 49(7)(a) | 49(7)(a)
51 | (7E)(a) | 49(7E)(a)
51 | 49A(5) | 49A(5)
51 | First | Sch1
52(1) | 49(7) | 49(7)
52(1) | (7E) | 49(7E)
52(1) | 49A(5) | 49A(5)
52(2) | (3A) | 52(3A)
52(2) | (1) | 52(1)
52(3) | (3A) | 52(3A)
52(3) | (2) | 52(2)
52(3) | (2) | 52(2)
52(3A) | (3) | 52(3)
52(3A)(b) | (3) | 52(3)
52(3A)(c) | (3) | 52(3)
52(3B)(b) | (a) | 52(3B)(a)
52(3C) | (3B)(a) | 52(3B)(a)
52(3D) | 53 | 53
53(1) | (3) | 53(3)
53(1) | 52 | 52
53(1) | 52(2) | 52(2)
53(2) | (1) | 53(1)
53(2) | 52 | 52
53(3) | (1) | 53(1)
55(1)(h) | 50B(2) | 50B(2)
56(1) | First | Sch1
56(2) | (1) | 56(1)
56(3) | (3A) | 56(3A)
56A(1)(f) | 31(1) | 31(1)
56A(2) | (1) | 56A(1)
56A(2)(b) | (a) | 56A(2)(a)
56B(1) | (3) | 56B(3)
56B(1)(f) | 31(1) | 31(1)
56B(2) | (1) | 56B(1)
56B(2)(b) | (a) | 56B(2)(a)
56B(3) | (1) | 56B(1)
56B(3)(c) | 28 | 28
56B(3)(d) | 32A | 32A
56B(3)(e) | 105(1) | 105(1)
56B(4) | (1) | 56B(1)
56B(4) | 25 | 25
56B(4) | 27 | 27
56B(4) | 27A | 27A
56B(4) | 27B | 27B
56B(4) | 28 | 28
56B(4) | 29 | 29
56B(4) | 29A | 29A
56B(4) | 30 | 30
56B(4) | 32 | 32
56B(4) | 32A | 32A
56B(4) | 33 | 33
56BA(3)(a) | (4) | 56BA(4)
56BA(4) | (3) | 56BA(3)
56BA(5)(a) | (2)(a)(i) | 56BA(2)(a)(i)
56BA(5)(b) | (3)(a) | 56BA(3)(a)
56BA(6) | (2) | 56BA(2)
56BA(6) | (3) | 56BA(3)
56BA(6) | (4) | 56BA(4)
56BA(6) | (8) | 56BA(8)
56BA(7) | (6) | 56BA(6)
56BA(7)(a) | (2)(a)(i) | 56BA(2)(a)(i)
56BA(7)(a) | (3)(a) | 56BA(3)(a)
56BA(7)(b) | (2)(a)(i) | 56BA(2)(a)(i)
56BA(7)(b) | (3)(a) | 56BA(3)(a)
56BA(7)(c) | 28(1) | 28(1)
56BA(7)(d) | 32A | 32A
56BA(7)(e) | 105(1) | 105(1)
56BA(8) | (6) | 56BA(6)
56BA(9)(b) | 25 | 25
56BA(9)(c) | 27 | 27
56BA(9)(c) | 27B | 27B
56BA(9)(c) | 28 | 28
56BA(9)(c) | 29 | 29
56BA(9)(c) | 29A | 29A
56BA(9)(c) | 30 | 30
56BA(9)(c) | 32 | 32
56BA(9)(c) | 32A | 32A
56BA(9)(c) | 33 | 33
56BA(11)(f) | 31(1) | 31(1)
56C(2)(f) | (3) | 56C(3)
56C(2)(g) | (2A) | 56C(2A)
56C(2A) | (g) | 56C(2)(g)
56C(2A) | (k) | 56C(2)(k)
56C(2A) | (2) | 56C(2)
56C(4) | (1) | 56C(1)
56C(4) | (2) | 56C(2)
56C(4)(b) | (a) | 56C(4)(a)
56C(5) | (2) | 56C(2)
56C(5) | (4) | 56C(4)
56C(6) | (1) | 56C(1)
56C(6) | (2) | 56C(2)
56C(7) | 50C(3) | 50C(3)
56D | 50C(3) | 50C(3)
56D | 56C | 56C
56DA(4)(a) | 56DB(2) | 56DB(2)
56DA(4)(a) | 56DB(5)(b)(ii) | 56DB(5)(b)(ii)
56DA(4)(b) | (5)(b)(iii) | 56DA(5)(b)(iii)
56DA(5)(b) | (2) | 56DA(2)
56DA(6) | 34(6) | 34(6)
56DA(7) | 50C(3) | 50C(3)
56DA(9) | 36A(1)(c) | 36A(1)(c)
56DB(2)(a) | 56DA(2) | 56DA(2)
56DB(4) | (5)(b)(ii) | 56DB(5)(b)(ii)
56DB(5)(b) | (2) | 56DB(2)
56DB(5)(b)(ii) | (4) | 56DB(4)
56DB(6) | 34(6) | 34(6)
56DB(7) | 50C(3) | 50C(3)
56E(1)(g) | (1A) | 56E(1A)
56E(1A) | (g) | 56E(1)(g)
56E(1A) | (j) | 56E(1)(j)
56E(1A) | (1) | 56E(1)
56E(2) | (1) | 56E(1)
56E(3) | (1) | 56E(1)
56E(3) | (2) | 56E(2)
56E(6) | (1) | 56E(1)
56F(1)(g) | (1A) | 56F(1A)
56F(1A) | (g) | 56F(1)(g)
56F(1A) | (h) | 56F(1)(h)
56F(1A) | (1) | 56F(1)
56F(2) | (1) | 56F(1)
56F(3) | (1) | 56F(1)
56F(3) | (2) | 56F(2)
56F(4) | (1) | 56F(1)
60(c) | (a) | 60(a)
60(c) | (b) | 60(b)
61(1)(c)(ii) | 78A | 78A
61(1)(f) | 74 | 74
61(1)(g) | (a) | 61(1)(a)
61(1)(h) | (b) | 61(1)(b)
61(1)(i) | (c) | 61(1)(c)
61(1)(j) | (d) | 61(1)(d)
61(1)(k) | (f) | 61(1)(f)
61(3) | (1)(d) | 61(1)(d)
61(3) | (e) | 61(1)(e)
61(4) | 57 | 57
61(4) | 59 | 59
61(4) | 60 | 60
61(4) | (1)(c) | 61(1)(c)
61(4) | (d) | 61(1)(d)
61(4) | (e) | 61(1)(e)
61(5) | (1)(c) | 61(1)(c)
61(6) | (1)(c) | 61(1)(c)
62(4A) | (3A) | 62(3A)
62(7) | (6) | 62(6)
62(8) | (6) | 62(6)
62(9) | 64 | 64
62(9) | 65(1) | 65(1)
62(9) | (1A) | 65(1A)
62(9) | 66 | 66
62(9) | 68 | 68
62(9) | 69 | 69
62(9)(b) | (6) | 62(6)
64(1) | (1A) | 64(1A)
65(2) | (1) | 65(1)
65(2) | (1A) | 65(1A)
65(2)(b) | 66(8) | 66(8)
65(2)(b) | (9) | 66(9)
65(2)(b) | (10) | 66(10)
65(2)(b) | 68(1) | 68(1)
65(2)(c) | 68(4) | 68(4)
66(2A) | (2) | 66(2)
66(4A) | (4) | 66(4)
69(1) | Third | Sch3
69(1A) | (1) | 69(1)
69(3) | Third | Sch3
69(4) | 24 | 24
69(4) | (3) | 69(3)
70(2) | (1) | 70(1)
71(1A) | (1) | 71(1)
71(1B) | (1A) | 71(1A)
71(1B) | 79 | 79
71(3) | (2) | 71(2)
71(5) | (4) | 71(4)
71(6) | (1A) | 71(1A)
71(6) | (4) | 71(4)
72(1) | 62(6) | 62(6)
72(1) | (7) | 62(7)
72(1)(b) | 39(5) | 39(5)
74(1) | First | Sch1
74(2) | First | Sch1
74(3B) | (2) | 74(2)
74(4) | (1) | 74(1)
74(4) | (2) | 74(2)
74(4) | 61 | 61
75(2A) | (2)(b) | 75(2)(b)
75(3) | (1) | 75(1)
75A(1) | (2) | 75A(2)
75A(1)(a) | 66(1) | 66(1)
75A(1)(b) | 68(4) | 68(4)
75A(2) | (1) | 75A(1)
75A(2) | 75(1) | 75(1)
75A(3) | (2) | 75A(2)
75A(4) | (3) | 75A(3)
75A(5) | (1) | 75A(1)
75A(6) | (1) | 75A(1)
75A(6) | (4) | 75A(4)
75A(7) | 61 | 61
77(2) | (1) | 77(1)
77(2) | 34 | 34
77(2) | 34A | 34A
77(3) | (4) | 77(4)
77(4) | (1) | 77(1)
78A(1)(a) | 61(1)(c)(ii) | 61(1)(c)(ii)
78A(2) | (1)(b) | 78A(1)(b)
78A(2A) | (2) | 78A(2)
78A(3) | (1) | 78A(1)
78B(1) | (2) | 78B(2)
78B(2) | (1) | 78B(1)
78B(3) | (1) | 78B(1)
78B(4) | (3) | 78B(3)
78C(2) | (1) | 78C(1)
78C(2A) | (2) | 78C(2)
78D(2) | (1) | 78D(1)
78D(2A) | (2) | 78D(2)
78E(1) | 61(1) | 61(1)
78E(1) | (5) | 61(5)
78E(1) | 78A(2) | 78A(2)
78E(1) | 78B(3) | 78B(3)
78E(1) | 78C(2) | 78C(2)
78E(1) | 78D(2) | 78D(2)
78E(1)(a) | 61(1)(c) | 61(1)(c)
78E(1)(a) | (d) | 61(1)(d)
78E(1)(a) | (e) | 61(1)(e)
78E(1)(a) | 78B(1) | 78B(1)
78E(1)(a) | 78C(1) | 78C(1)
78E(1)(a) | 78D(1) | 78D(1)
78E(1)(a) | 78A(1)(b) | 78A(1)(b)
78E(2) | (1) | 78E(1)
79(2) | 1 | Part4Div1
79(2) | 4 | Part4
79(2) | 20 | 20
80(2) | (1) | 80(1)
80(3) | (1) | 80(1)
80(4) | (2) | 80(2)
80(5) | (1)(a) | 80(1)(a)
80(5) | (b) | 80(1)(b)
80A(3)(a) | (1) | 80A(1)
80A(3)(a) | (2) | 80A(2)
81(2) | (1) | 81(1)
81(3) | (1) | 81(1)
81(4) | (2) | 81(2)
82(1A) | (1) | 82(1)
82(2) | (1) | 82(1)
82(3) | (2) | 82(2)
83(2) | First | Sch1
83(3) | (2) | 83(2)
83(7) | (1) | 83(1)
83(7) | (1A) | 83(1A)
83(7) | (2) | 83(2)
85(2) | (1) | 85(1)
85(3) | (2) | 85(2)
86 | 90 | 90
87(2) | (1) | 87(1)
91(2) | (1) | 91(1)
92(1) | 90 | 90
92(4) | 90 | 90
92(5) | (4) | 92(4)
92(8) | 90 | 90
92(9) | 90 | 90
93 | 90 | 90
94 | 90 | 90
95(1) | 90 | 90
95(2) | (1) | 95(1)
95(3) | (1) | 95(1)
96(1) | 90 | 90
96(2) | 90 | 90
97(1) | 90 | 90
97(2) | 90 | 90
97(2) | (1) | 97(1)
97(3) | 90 | 90
97(3)(a) | 75 | 75
97(4) | 90 | 90
97(5) | (3) | 97(3)
99(1) | 90 | 90
99(1)(a) | 39 | 39
99(1)(e) | 55 | 55
99(2) | (1)(e) | 99(1)(e)
99(3) | 90 | 90
100(1) | 90 | 90
100(2) | Fourth | Sch4
100(2) | (1) | 100(1)
101 | 90 | 90
101 | 50 | 50
103(2) | (1) | 103(1)
103(2)(c) | 29A | 29A
104(2) | (1) | 104(1)
104(3) | (2) | 104(2)
107 | First | Sch1
108(2) | (1) | 108(1)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
79(2) | 1 | Part4Div1 | misread by the checker"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Political Donations Act 2000. -/
noncomputable def toPoliticalDonationsAct : Tree Ref := refs% "
Sch2:(d) | 18(4) | 18(4)
Sch2:56(2) | 3 | 3
Sch2:56(2) | 4 | 4
Sch2:56(2) | 5 | 5
Sch2:56(1) | 3 | 3
Sch2:56(1) | 4 | 4
Sch2:56(1) | 5 | 5
Sch2:56(2) | 3 | 3
Sch2:56(2) | 4 | 4
Sch2:56(2) | 5 | 5
27(3) | 18(4) | 18(4)
27B(3)(b) | 18(4) | 18(4)
31(2)(a) | 18(4) | 18(4)
74(5) | 3(1) | 3(1)"

theorem toPoliticalDonationsAct_checked : Checked provisions PoliticalDonationsAct.provisions toPoliticalDonationsAct .nil :=
  checked PoliticalDonationsAct.sorted (by decide +kernel)

/-- To National Registration Act 1965. -/
noncomputable def toNationalRegistrationAct : Tree Ref := refs% "
2(1) | 10(2) | 10(2)"

theorem toNationalRegistrationAct_checked : Checked provisions NationalRegistrationAct.provisions toNationalRegistrationAct .nil :=
  checked NationalRegistrationAct.sorted (by decide +kernel)

/-- To Presidential Elections Act 1991. -/
noncomputable def toPresidentialElectionsAct : Tree Ref := refs% "
6(1)(d) | 37 | 37
6(1)(h) | 26(5) | 26(5)
6(1)(h) | 26(8) | 26(8)
13A(6)(b) | 6 | 6
20(2A) | 26 | 26
20A(4)(b) | 26 | 26"

theorem toPresidentialElectionsAct_checked : Checked provisions PresidentialElectionsAct.provisions toPresidentialElectionsAct .nil :=
  checked PresidentialElectionsAct.sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
27C(2) | 69 | 69
27C(3) | 69 | 69
53(1) | 61 | 61"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

/-- To Electronic Transactions Act 2010. -/
noncomputable def toElectronicTransactionsAct : Tree Ref := refs% "
78E(2) | 26 | 26"

theorem toElectronicTransactionsAct_checked : Checked provisions ElectronicTransactionsAct.provisions toElectronicTransactionsAct .nil :=
  checked ElectronicTransactionsAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
79(2) | 34 | 34
79(2) | 39 | 39
79(2) | 40 | 40
79(2) | 111 | 111
79(2) | 258 | 258
79(2) | 260 | 260
79(2) | 261 | 261
79(2) | 280 | 280"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Public Order Act 2009. -/
noncomputable def toPublicOrderAct : Tree Ref := refs% "
80A(1) | 12 | 12
80A(1) | 13 | 13
80A(1) | 14 | 14
80A(1)(b) | 7 | 7
80A(1)(b) | 2 | Part2
80A(1)(b) | 6 | 6
80A(2) | 14 | 14
80A(2)(b) | 6 | 6
80A(2)(b) | 7 | 7
80A(2)(b) | 2 | Part2
80A(3) | 2 | Part2
80A(3)(b) | 14 | 14
80A(3)(b)(i) | 6 | 6
80A(3)(b)(ii) | 8(1) | 8(1)
80A(3)(b)(ii) | 8(2) | 8(2)"

theorem toPublicOrderAct_checked : Checked provisions PublicOrderAct.provisions toPublicOrderAct .nil :=
  checked PublicOrderAct.sorted (by decide +kernel)

/-- To Criminal Law (Temporary Provisions) Act 1955. -/
noncomputable def toCriminalLawTemporaryProvisionsAct : Tree Ref := refs% "
83(1)(b) | 30(1)(b) | 30(1)(b)
83(4) | 30(1)(b) | 30(1)(b)
83(6) | 30(1)(b) | 30(1)(b)"

theorem toCriminalLawTemporaryProvisionsAct_checked : Checked provisions CriminalLawTemporaryProvisionsAct.provisions toCriminalLawTemporaryProvisionsAct .nil :=
  checked CriminalLawTemporaryProvisionsAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
84(b) | 141 | 141"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Administration of Justice (Protection) Act 2016. -/
noncomputable def toAdministrationOfJusticeProtectionAct : Tree Ref := refs% "
92(5) | 4(1) | 4(1)"

theorem toAdministrationOfJusticeProtectionAct_checked : Checked provisions AdministrationOfJusticeProtectionAct.provisions toAdministrationOfJusticeProtectionAct .nil :=
  checked AdministrationOfJusticeProtectionAct.sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
100(1) | 80 | 80"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch4:2 | rule 22 | subsidiary
Sch4:12 | rule 10 | subsidiary
Sch4:14(1) | rule 13 | subsidiary
Sch4:16(2)(a) | rule 11 | subsidiary
Sch4:16(2)(b) | rule 11 | subsidiary
Sch4:18(2)(a) | rules 10 | subsidiary
Sch4:25 | rule 24 | subsidiary
Sch4:32(1) | rule 30 | subsidiary
Sch4:34(2) | rules 13 | subsidiary
Sch4:34(3) | Order 91 | subsidiary"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
Sch2 | 11(5) | unclearAct"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨1566, 820, 1, 10, 1⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPoliticalDonationsAct.size + toNationalRegistrationAct.size + toPresidentialElectionsAct.size + toConstitutionOfTheRepublicOfSingapore.size + toElectronicTransactionsAct.size + toCriminalProcedureCode.size + toPublicOrderAct.size + toCriminalLawTemporaryProvisionsAct.size + toPenalCode.size + toAdministrationOfJusticeProtectionAct.size + toSupremeCourtOfJudicatureAct.size, ownMissing.size, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPoliticalDonationsAct_checked
#print axioms toNationalRegistrationAct_checked
#print axioms toPresidentialElectionsAct_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked
#print axioms toElectronicTransactionsAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toPublicOrderAct_checked
#print axioms toCriminalLawTemporaryProvisionsAct_checked
#print axioms toPenalCode_checked
#print axioms toAdministrationOfJusticeProtectionAct_checked
#print axioms toSupremeCourtOfJudicatureAct_checked

end Law.ParliamentaryElectionsAct
