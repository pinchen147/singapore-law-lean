import Law
import Tables.PatentsAct
import Tables.PoisonsAct
import Tables.MedicinesAct
import Tables.HealthProductsAct
import Tables.PlantVarietiesProtectionAct
import Tables.RegisteredDesignsAct
import Tables.TradeMarksAct
import Tables.AirNavigationAct
import Tables.SupremeCourtOfJudicatureAct
import Tables.LegalProfessionAct
import Tables.CompaniesAct
/-! Patents Act 1994. 2020 Revised Edition. 666 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PatentsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2(1) | 2(1)
Sch | 116A | 116A
2(1)(a) | 17 | 17
2(1)(b)(ii) | 17 | 17
2(1)(a) | 17 | 17
2(1)(b)(ii) | 17 | 17
2(1)(a) | 26 | 26
2(1)(b) | 5(1) | 5(1)
2(1)(b) | 25 | 25
2(1)(b) | 115(4) | 115(4)
2(1)(b) | 117(3) | 117(3)
2(1)(b) | 2 | Sch:2
2(1)(b) | 3 | Sch:3
2(1)(b) | the Schedule | Sch
2(1)(b) | 115A | 115A
2(1)(b) | 17 | 17
2(1)(b) | 42 | 42
2(1)(b) | 104 | 104
2(1)(b) | 104 | 104
2(1)(b) | 86(3) | 86(3)
2(1)(b) | 26(11) | 26(11)
2(1)(a) | 1(a) | Sch:1(a)
2(1)(b) | 1(a) | Sch:1(a)
2(2) | (1) | 2(1)
2(3) | 17 | 17
2(6) | 27 | 27
4(2) | 5 | 5
5(3) | (1) | 5(1)
9(3) | (1) | 9(1)
9(3) | (2) | 9(2)
10(2) | (1) | 10(1)
11(2) | (1) | 11(1)
12(2) | (1) | 12(1)
13(1) | (2) | 13(2)
13(3) | (2) | 13(2)
14(4)(a)(ii) | (i) | 14(4)(a)(i)
14(4)(e) | (6) | 14(6)
14(4)(e) | (7) | 14(7)
14(4)(e) | (a) | 14(4)(a)
14(4)(e) | (d) | 14(4)(d)
14(5) | (4)(d) | 14(4)(d)
14(6) | (4)(e) | 14(4)(e)
14(6) | (4) | 14(4)
14(7) | (4)(e) | 14(4)(e)
14(7)(a) | (4) | 14(4)
14(8) | (4) | 14(4)
14(8)(a) | 29(1)(b) | 29(1)(b)
14(8)(a) | (c) | 29(1)(c)
14(8)(a) | (3) | 29(3)
14(8)(a) | (9) | 29(9)
14(8)(b) | 29B(1) | 29B(1)
14(8)(b) | 29(4) | 29(4)
14(8)(b) | 29(5) | 29(5)
15 | 14(2) | 14(2)
15 | 14(3) | 14(3)
16(1) | (2) | 16(2)
16(3) | (2) | 16(2)
17(2) | (3)(a) | 17(3)(a)
17(2) | (b) | 17(3)(b)
17(3) | (2) | 17(2)
17(3)(b) | (4) | 17(4)
17(3)(b) | (a) | 17(3)(a)
17(4) | (2) | 17(2)
17(4) | (3)(a) | 17(3)(a)
17(5) | (4) | 17(4)
17(5) | (3)(a) | 17(3)(a)
17(5) | (3)(a) | 17(3)(a)
17(6) | (4) | 17(4)
17(6)(b) | (3)(a) | 17(3)(a)
17(6)(b) | (3)(a) | 17(3)(a)
17(9) | 18 | 18
17(10) | (9) | 17(9)
18(1) | 17(2) | 17(2)
18(2) | (1) | 18(1)
18(2) | 17(7) | 17(7)
19(2)(b) | (a) | 19(2)(a)
19(2)(c) | (a) | 19(2)(a)
19(2)(c) | (b) | 19(2)(b)
19(3) | (2) | 19(2)
20(2) | (1)(a) | 20(1)(a)
20(2) | (1) | 20(1)
20(2) | (6) | 20(6)
20(3) | (1)(a) | 20(1)(a)
20(3)(b) | (2)(c) | 20(2)(c)
20(3)(c) | 84 | 84
20(4) | (1)(b) | 20(1)(b)
20(4) | (1) | 20(1)
20(5) | (2)(d) | 20(2)(d)
20(6) | (2)(a) | 20(2)(a)
20(6) | (b) | 20(2)(b)
20(6) | (d) | 20(2)(d)
21 | 20 | 20
21 | 47 | 47
23(1) | 20 | 20
23(1) | 22 | 22
23(2) | 20 | 20
23(2) | (3) | 23(3)
23(3) | 20 | 20
23(3) | (2) | 23(2)
23(5) | (2) | 23(2)
23(6) | (5) | 23(5)
25(2) | (1)(b) | 25(1)(b)
25(3)(c) | 26(1) | 26(1)
25(6) | (5)(d) | 25(5)(d)
25(7) | 14(3) | 14(3)
25(8) | (9) | 25(9)
26(1)(c)(ii) | 17(2) | 17(2)
26(2) | (1)(c)(i) | 26(1)(c)(i)
26(3) | (1)(a) | 26(1)(a)
26(3) | (b) | 26(1)(b)
26(3) | (c)(i) | 26(1)(c)(i)
26(4) | (3) | 26(3)
26(4) | (3)(b) | 26(3)(b)
26(5) | (4) | 26(4)
26(5)(a) | (3)(b)(i) | 26(3)(b)(i)
26(5)(a) | (3)(b) | 26(3)(b)
26(5)(b) | (1)(a) | 26(1)(a)
26(5)(b) | (b) | 26(1)(b)
26(5)(b) | (c)(i) | 26(1)(c)(i)
26(5)(b) | (ii) | 26(1)(c)(ii)
26(6) | (1)(a) | 26(1)(a)
26(6) | (b) | 26(1)(b)
26(6) | (c)(i) | 26(1)(c)(i)
26(6) | (ii) | 26(1)(c)(ii)
26(7) | (1) | 26(1)
26(7) | (1)(a) | 26(1)(a)
26(7) | (b) | 26(1)(b)
26(7) | (c)(ii) | 26(1)(c)(ii)
26(7)(a) | (1)(c)(ii)(C) | 26(1)(c)(ii)(C)
26(8) | (1) | 26(1)
26(9) | (8)(b) | 26(8)(b)
26(9)(a) | (1) | 26(1)
26(9)(a) | 17(2) | 17(2)
26(9)(b)(i) | (8)(b) | 26(8)(b)
26(9)(b)(ii) | (8) | 26(8)
26(10) | (8) | 26(8)
26(10) | (9) | 26(9)
26(10) | 107(1) | 107(1)
26(11) | 30(c) | 30(c)
26(11)(b) | (1)(a) | 26(1)(a)
26(11)(b) | (b) | 26(1)(b)
26(11)(b) | (c)(i) | 26(1)(c)(i)
26(11)(b) | (ii) | 26(1)(c)(ii)
26(11)(b) | 84 | 84
26(12)(b) | 25(1)(b) | 25(1)(b)
26(12)(b) | 25(2) | 25(2)
26(12)(c) | (1) | 26(1)
26(12)(c) | (1)(a) | 26(1)(a)
26(12)(c) | (b) | 26(1)(b)
26(12)(c) | (c)(ii) | 26(1)(c)(ii)
26(12)(c) | (7)(a) | 26(7)(a)
26(12)(c) | (b) | 26(7)(b)
26(12)(c) | (c) | 26(7)(c)
26(12)(c) | (7) | 26(7)
26(13) | 17(9) | 17(9)
27(1) | 33 | 33
27(2) | (1) | 27(1)
28(1)(c) | 25(1)(b) | 25(1)(b)
28(1)(d) | 26(12)(a) | 26(12)(a)
28(1)(e) | 26(1) | 26(1)
28(1)(e) | 26(1)(a) | 26(1)(a)
28(1)(e) | (b) | 26(1)(b)
28(1)(e) | (c)(ii) | 26(1)(c)(ii)
28(1)(e) | 26(7)(a) | 26(7)(a)
28(1)(e) | (b) | 26(7)(b)
28(1)(e) | (c) | 26(7)(c)
28(2) | (1) | 28(1)
28(2) | 26(8) | 26(8)
28(4) | (3)(a) | 28(3)(a)
28(4)(b) | 84 | 84
28(5) | (4) | 28(4)
28(5) | (b) | 28(4)(b)
28(6) | (5) | 28(5)
28(6)(a) | (4)(a) | 28(4)(a)
28(6)(a) | (4) | 28(4)
28(7) | (3)(b) | 28(3)(b)
28(8) | (7) | 28(7)
28(9) | (8)(b) | 28(8)(b)
28(9)(a) | 26(1) | 26(1)
28(9)(a) | 17(2) | 17(2)
28(9)(b)(i) | (8)(b) | 28(8)(b)
28(9)(b)(ii) | (8) | 28(8)
28(10) | (9) | 28(9)
28(10) | 17(9) | 17(9)
29(1)(c)(ii) | 86(3) | 86(3)
29(1)(d) | (12) | 29(12)
29(1)(d)(i)(B) | 86(3) | 86(3)
29(2) | (1)(a) | 29(1)(a)
29(3) | (2)(b) | 29(2)(b)
29(4) | (1)(c) | 29(1)(c)
29(4) | (3) | 29(3)
29(5) | (1)(b) | 29(1)(b)
29(6) | (1)(d) | 29(1)(d)
29(7) | (4) | 29(4)
29(7) | (5) | 29(5)
29(8) | (6) | 29(6)
29(9) | (1)(b) | 29(1)(b)
29(9) | (c) | 29(1)(c)
29(9) | (d) | 29(1)(d)
29(9) | (3) | 29(3)
29(9) | (10) | 29(10)
29(9) | (11) | 29(11)
29(9) | (4) | 29(4)
29(9) | (5) | 29(5)
29(9) | (6) | 29(6)
29(9)(a) | (7) | 29(7)
29(9)(a) | (8) | 29(8)
29(9)(b) | 84 | 84
29(10) | (1) | 29(1)
29(10) | (1)(c) | 29(1)(c)
29(10) | (3) | 29(3)
29(10) | (1)(b) | 29(1)(b)
29(10)(a)(i) | (7) | 29(7)
29(10)(a)(i) | (9)(a) | 29(9)(a)
29(10)(a)(ii) | (4) | 29(4)
29(10)(a)(ii) | (5) | 29(5)
29(10)(b) | (12) | 29(12)
29(10)(b) | (1)(d) | 29(1)(d)
29(11) | (1) | 29(1)
29(11) | (1)(d) | 29(1)(d)
29(11)(a)(i) | (8) | 29(8)
29(11)(a)(i) | (9)(a) | 29(9)(a)
29(11)(a)(ii) | (6) | 29(6)
29(11)(b) | (1)(b) | 29(1)(b)
29(11)(b) | (1)(c) | 29(1)(c)
29(11)(b) | (3) | 29(3)
29(12) | (1)(d) | 29(1)(d)
29(12) | (10)(b) | 29(10)(b)
29(12)(a) | 20(3) | 20(3)
29(12)(a) | 26(11) | 26(11)
29(12)(a) | 47(4) | 47(4)
29(13)(a) | (14) | 29(14)
29(13)(a)(i) | (b) | 29(1)(b)
29(13)(a)(i) | (c) | 29(1)(c)
29(13)(a)(i) | (d) | 29(1)(d)
29(13)(a)(i) | (1) | 29(1)
29(13)(a)(ii) | (3) | 29(3)
29(13)(b) | (10) | 29(10)
29(13)(b) | (1)(d) | 29(1)(d)
29(13)(b) | (10)(b) | 29(10)(b)
29(13)(c) | (11) | 29(11)
29(13)(c) | (1)(b) | 29(1)(b)
29(13)(c) | (1)(c) | 29(1)(c)
29(13)(c) | (3) | 29(3)
29(13)(c) | (11)(b) | 29(11)(b)
29(14)(a) | (2)(b) | 29(2)(b)
29(14)(a) | (3) | 29(3)
29(14)(b) | (3) | 29(3)
29(14)(b) | (3) | 29(3)
29(15) | 20(3) | 20(3)
29(15) | 26(11) | 26(11)
29(15) | 47(4) | 47(4)
29(15) | 20(3) | 20(3)
29(15) | 26(11) | 26(11)
29(15) | 47(4) | 47(4)
29A(1) | 29(4) | 29(4)
29A(1) | 29(5) | 29(5)
29A(1) | 29(6) | 29(6)
29A(2) | (1) | 29A(1)
29A(2)(a) | 30(a) | 30(a)
29A(2)(a) | (c) | 30(c)
29A(2)(b) | (a) | 29A(2)(a)
29A(3) | 29(4) | 29(4)
29A(3) | 29(5) | 29(5)
29A(3) | 29(6) | 29(6)
29A(4) | (3) | 29A(3)
29A(4)(a) | 29B(1) | 29B(1)
29A(4)(b) | (a) | 29A(4)(a)
29B(1) | 29(4) | 29(4)
29B(1) | 29(5) | 29(5)
29B(1) | 29(6) | 29(6)
29B(2) | (1) | 29B(1)
29B(2) | 84 | 84
29B(4)(b) | (2) | 29B(2)
29B(4)(c) | (a) | 29B(4)(a)
29B(4)(c) | (b) | 29B(4)(b)
29B(6) | (5)(b)(i) | 29B(5)(b)(i)
29B(6)(a) | 30(a) | 30(a)
29B(6)(a) | (c) | 30(c)
29B(6)(b) | (a) | 29B(6)(a)
29B(7) | (5)(b)(ii) | 29B(5)(b)(ii)
30(b) | 29A(1) | 29A(1)
30(b) | 29B(5)(b)(i) | 29B(5)(b)(i)
31(1) | (2) | 31(2)
31(1) | (3) | 31(3)
31(1) | (4) | 31(4)
31(3) | 84 | 84
31(4) | (2) | 31(2)
31(4) | (3) | 31(3)
32(1) | (2) | 32(2)
32(2)(a) | 29(4) | 29(4)
32(2)(b) | 29(5) | 29(5)
32(2)(c) | 29(6) | 29(6)
33(2) | 27 | 27
33(3)(a) | 29 | 29
33(3)(a) | (4)(e) | 33(4)(e)
33(4)(b) | (a) | 33(4)(a)
33(4)(b) | (2) | 33(2)
33(4)(b) | (e) | 33(4)(e)
33(4)(c) | (a) | 33(4)(a)
33(4)(c) | (d) | 33(4)(d)
33(5) | (4)(c) | 33(4)(c)
33(6)(a) | 12 | Part12
33(6)(a)(i) | 56 | 56
34(1)(b) | 33 | 33
34(2) | (1) | 34(1)
35(2) | (1)(b) | 35(1)(b)
36(1) | (2) | 36(2)
36(1) | 36A | 36A
36(3)(c) | 56 | 56
36A(1)(b) | 29(1)(d) | 29(1)(d)
36A(2) | (1)(a) | 36A(1)(a)
36A(3) | (1)(a) | 36A(1)(a)
36A(4) | (1)(b) | 36A(1)(b)
36A(4) | (i) | 36A(1)(b)(i)
36A(4) | (ii) | 36A(1)(b)(ii)
36A(4) | (1)(b) | 36A(1)(b)
36A(5) | (1)(c) | 36A(1)(c)
36A(6) | (7) | 36A(7)
36A(6) | (8) | 36A(8)
36A(6) | (9) | 36A(9)
36A(6) | (1)(c) | 36A(1)(c)
36A(6) | (1)(c) | 36A(1)(c)
36A(7) | (6) | 36A(6)
36A(8) | (6) | 36A(6)
36A(8) | (7) | 36A(7)
36A(9) | (6) | 36A(6)
36A(9) | (1)(c) | 36A(1)(c)
36A(12) | (1) | 36A(1)
38(1) | 84 | 84
38A(1)(c)(ii) | 20(3) | 20(3)
38A(1)(c)(ii) | 47(4) | 47(4)
38A(1)(c)(ii) | 26(11) | 26(11)
38A(1)(d) | 38(1) | 38(1)
38A(1)(d) | 81 | 81
38A(1)(d) | 83 | 83
38A(1)(e) | 31 | 31
38A(1)(f) | 107 | 107
38A(2) | (1) | 38A(1)
38A(3) | (2) | 38A(2)
38A(4) | (1) | 38A(1)
38A(5) | (1) | 38A(1)
38A(6) | (1) | 38A(1)
38A(7) | (1) | 38A(1)
38A(8)(b) | (2)(c)(ii) | 38A(2)(c)(ii)
38A(8)(b) | (1) | 38A(1)
38A(12) | (11) | 38A(11)
38A(12)(b) | (1) | 38A(1)
38A(12)(b) | 83 | 83
38A(13) | (1) | 38A(1)
38A(15) | (1) | 38A(1)
39(7) | (8) | 39(8)
39(7) | (13) | 39(13)
39(9)(a) | 36(3) | 36(3)
39(11) | (10) | 39(10)
39(12) | (10) | 39(10)
39(13) | (10) | 39(10)
39(13) | (12) | 39(12)
39(14) | (8) | 39(8)
39(14) | (13) | 39(13)
39(14) | 56 | 56
40(2) | 56 | 56
41(2) | 46(3) | 46(3)
41(4) | 46(3) | 46(3)
41(5) | (2) | 41(2)
41(5) | (4) | 41(4)
41(7) | 67 | 67
41(7) | 76 | 76
41(7) | 58 | 58
42(3) | (2)(b) | 42(2)(b)
42(8) | (7) | 42(7)
42(9)(a) | (6) | 42(6)
42(9)(b) | (7) | 42(7)
43(2) | (1) | 43(1)
43(4) | (1)(a) | 43(1)(a)
43(5) | (3) | 43(3)
45(3)(a) | 42(7) | 42(7)
46(2)(a) | 56 | 56
46(3) | 20 | 20
46(3) | 47 | 47
46(4) | 20 | 20
46(4) | 47 | 47
46(6) | (1) | 46(1)
46(7)(b) | (5) | 46(5)
47(2) | (1) | 47(1)
47(3) | (2)(d) | 47(2)(d)
47(4) | 80 | 80
47(4) | 84 | 84
47(4)(b) | 83 | 83
47(5) | (1) | 47(1)
47(5)(b) | (4) | 47(4)
47(7) | (2) | 47(2)
47(7) | (4) | 47(4)
48(1) | 47 | 47
48(1) | (2) | 48(2)
48(1) | 43 | 43
48(2) | (3) | 48(3)
48(3)(a) | (2) | 48(2)
48(6) | (5) | 48(5)
49(4) | (3) | 49(3)
50(3) | 49 | 49
51(3)(a) | (1) | 51(1)
51(4) | (3)(a) | 51(3)(a)
52(2) | (1) | 52(1)
52(3) | (1) | 52(1)
52(4) | (1) | 52(1)
53(2) | (1) | 53(1)
53(3) | (2) | 53(2)
53(4) | (3)(c) | 53(3)(c)
53(6) | (5) | 53(5)
54(1) | 53 | 53
54(2) | (1) | 54(1)
54(3) | 53 | 53
54(4) | (3) | 54(3)
54(7)(a) | (1) | 54(1)
54(7)(b) | (3) | 54(3)
55(2) | (1) | 55(1)
55(3) | (1) | 55(1)
56(1) | 60 | 60
56(1) | 61 | 61
56(1) | 62 | 62
56(2) | (1) | 56(1)
56(2) | 60 | 60
56(2) | 61 | 61
56(2) | 62 | 62
56(3) | 57 | 57
56(5)(a) | 2(a) | Sch:2(a)
56(5)(b) | 2(a) | Sch:2(a)
57(1)(a) | 56 | 56
57(1)(b)(ii) | 60 | 60
57(1)(b)(ii) | 61 | 61
57(1)(b)(ii) | 62 | 62
57(3) | (1) | 57(1)
58(1) | 56 | 56
58(3) | (4) | 58(4)
58(3) | 56 | 56
58(5) | 83 | 83
60(1) | 56 | 56
60(1)(c) | (3)(a) | 56(3)(a)
60(1)(c) | 56 | 56
60(2) | 56 | 56
60(2) | 56(2) | 56(2)
60(3) | 56 | 56
60(4) | 56 | 56
61(1) | 66(1) | 66(1)
61(2) | 66(1) | 66(1)
62(1) | (2) | 62(2)
62(1) | 56 | 56
62(1) | 58 | 58
62(2) | (1) | 62(1)
62(2) | 56(2) | 56(2)
66(2)(f) | (d) | 66(2)(d)
66(2)(g) | (3) | 66(3)
66(2)(g) | (6) | 66(6)
66(2)(h) | (1) | 66(1)
66(2)(i) | (6) | 66(6)
66(3) | (2)(g) | 66(2)(g)
66(3) | (4) | 66(4)
66(3)(c) | (b) | 66(3)(b)
66(4) | (3) | 66(3)
66(4) | (3)(b) | 66(3)(b)
66(5) | (3) | 66(3)
66(6) | (2)(g) | 66(2)(g)
66(6) | (i) | 66(2)(i)
66(7)(b)(i) | 1(b) | Sch:1(b)
66(7)(b)(ii) | 1(b) | Sch:1(b)
67(3) | (1)(c) | 67(1)(c)
67(3) | (e) | 67(1)(e)
67(4)(a) | (3) | 67(3)
67(5) | (3) | 67(3)
69(3) | 36(3) | 36(3)
69(3) | 36(3) | 36(3)
70(1) | (2) | 70(2)
70(3) | 83 | 83
71(2) | (1) | 71(1)
71(3) | (1) | 71(1)
71(4) | (1) | 71(1)
71(4) | (3) | 71(3)
73(1) | 66 | 66
73(1)(a) | 46 | 46
73(1)(b) | 46 | 46
75 | 43 | 43
76(2) | 66 | 66
76(2) | 69 | 69
76(2) | 73 | 73
76(2) | 75 | 75
76(4) | 69(3) | 69(3)
76(4) | (4) | 69(4)
76(4) | 27 | 27
77(1) | (4) | 77(4)
77(1) | (3) | 77(3)
80(1)(d)(ii) | 20(3) | 20(3)
80(1)(d)(ii) | 47(4) | 47(4)
80(1)(d)(ii) | 26(11) | 26(11)
80(2) | (1)(a) | 80(1)(a)
80(2) | (c) | 80(1)(c)
80(2) | (d) | 80(1)(d)
80(2) | (e) | 80(1)(e)
80(2) | (3) | 80(3)
80(3) | (2) | 80(2)
80(4) | (1)(b) | 80(1)(b)
80(4)(a) | 47 | 47
80(5)(b) | (1) | 80(1)
80(5)(b) | 83 | 83
80(6) | (1) | 80(1)
80(10) | 92 | 92
81 | 14(3) | 14(3)
81 | 84 | 84
82(1)(aa) | 38A | 38A
82(1)(a) | 67 | 67
82(1)(a) | 76 | 76
82(1)(b) | 77 | 77
82(1)(c) | 78 | 78
82(1)(d) | 80 | 80
82(1)(e) | 56 | 56
82(1)(e) | 58 | 58
82(3) | 80 | 80
82(4) | (1) | 82(1)
82(4) | 80(1)(b) | 80(1)(b)
82(5) | (4)(a) | 82(4)(a)
82(6) | (4) | 82(4)
82(6) | 47(1) | 47(1)
82(7) | (1) | 82(1)
82(7) | 67(3) | 67(3)
82(7) | 76 | 76
82(7) | 78 | 78
82(7) | 80 | 80
82(8) | 81 | 81
83(1) | 84 | 84
84(1)(b) | 20(3) | 20(3)
84(1)(b) | 47(4) | 47(4)
84(1)(b) | 26(11) | 26(11)
84(2)(a)(i) | 17(2) | 17(2)
84(2)(a)(ii) | 26(1)(c)(ii)(C) | 26(1)(c)(ii)(C)
84(2)(b) | 26(7)(b) | 26(7)(b)
84(3) | 31 | 31
84(4) | 38(1) | 38(1)
84(4) | 81 | 81
84(4) | 83 | 83
84(5) | (2) | 84(2)
84(5) | 17(9) | 17(9)
85(1) | 86 | 86
85(1) | 87 | 87
85(2) | (3) | 85(3)
86(4) | (3)(a) | 86(3)(a)
86(6) | (3) | 86(3)
86(6) | (5) | 86(5)
87(1)(b) | 17(2) | 17(2)
87(1)(b) | 17(3)(a) | 17(3)(a)
87(1)(c) | 24(2) | 24(2)
87(2) | (3) | 87(3)
87(2) | 27 | 27
87(3) | 56 | 56
87(3) | 76 | 76
87(3) | 27 | 27
87(3)(b)(i) | 86(6) | 86(6)
87(4) | (3)(b)(ii) | 87(3)(b)(ii)
87(5) | 20 | 20
87(5) | 20 | 20
88(2) | (1) | 88(1)
88(4) | (3) | 88(3)
88(5) | (3) | 88(3)
88(6) | (5)(b) | 88(5)(b)
89(1) | (2) | 89(2)
90(1)(a) | 25(7) | 25(7)
90(1)(b) | 27(3) | 27(3)
90(1)(c) | 33(1) | 33(1)
90(1)(c) | (2) | 33(2)
90(1)(ca) | 38A(4) | 38A(4)
90(1)(cb) | 38A | 38A
90(3)(a) | 20 | 20
90(3)(a) | 38 | 38
90(3)(a) | 47 | 47
90(3)(a) | 67 | 67
90(3)(a) | 80 | 80
90(3)(a) | 81 | 81
90(3)(a) | 83 | 83
90(4) | (3) | 90(3)
95(1)(a)(ii) | 19 | Part19
95(1)(a)(iii) | 19 | Part19
96(3)(a) | 20 | 20
96(3)(a) | 47 | 47
96(3)(c) | 38(4) | 38(4)
96(3)(c) | 54(7) | 54(7)
96(3)(c) | 107(2) | 107(2)
99(2) | (1) | 99(1)
99(3) | (1) | 99(1)
100(2) | (1)(b) | 100(1)(b)
100(3) | (1) | 100(1)
102(2) | (1) | 102(1)
102(3) | (5) | 102(5)
104(2) | (1) | 104(1)
105(4) | 105A | 105A
105(9) | (5) | 105(5)
105(9) | (6) | 105(6)
105(9) | (7) | 105(7)
105(10) | (1) | 105(1)
105(10A)(c) | (1) | 105(1)
105(11) | (1) | 105(1)
105(12) | (3) | 105(3)
105(13) | 93 | 93
105(15)(a) | 104 | 104
105A(1) | 105 | 105
105A(2) | 105 | 105
105A(3) | 105 | 105
105A(4) | 105 | 105
105A(5) | (1) | 105A(1)
105A(5) | (4) | 105A(4)
105A(6) | 105 | 105
105A(7) | 105 | 105
105A(8) | 105 | 105
105A(9) | (6) | 105A(6)
105A(9) | (7) | 105A(7)
105A(9) | (8) | 105A(8)
105A(10) | (5) | 105A(5)
105A(10) | (9) | 105A(9)
105A(11) | (9) | 105A(9)
106(c) | 19 | Part19
108(1) | 27 | 27
108(3) | (2) | 108(2)
108(3)(b) | 33(5) | 33(5)
108(4) | 27 | 27
108(4) | (1) | 108(1)
108(5) | 20 | 20
108(5) | (1) | 108(1)
111(3) | (1) | 111(1)
111(3) | (2) | 111(2)
113(2) | 17 | 17
114(5) | 80(1)(c) | 80(1)(c)
115(2) | (1) | 115(1)
115(2)(k) | 117 | 117
116(3) | (2) | 116(2)
116(3) | 85 | 85
116A(1) | the Schedule | Sch
116A(2) | the Schedule | Sch
117(1) | 3 | 3
117(3) | (1) | 117(1)
117(3) | (2) | 117(2)
117(3) | 36 | 36
117(4) | (3) | 117(3)
117(4) | 14(3) | 14(3)
117(4) | 17(2) | 17(2)
117(5) | (4) | 117(4)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Poisons Act 1938. -/
noncomputable def toPoisonsAct : Tree Ref := refs% "
Sch:1(d) | the Schedule | Sch"

theorem toPoisonsAct_checked : Checked provisions PoisonsAct.provisions toPoisonsAct .nil :=
  checked PoisonsAct.sorted (by decide +kernel)

/-- To Medicines Act 1975. -/
noncomputable def toMedicinesAct : Tree Ref := refs% "
2(1)(a) | 5 | 5"

theorem toMedicinesAct_checked : Checked provisions MedicinesAct.provisions toMedicinesAct .nil :=
  checked MedicinesAct.sorted (by decide +kernel)

/-- To Health Products Act 2007. -/
noncomputable def toHealthProductsAct : Tree Ref := refs% "
2(1)(b) | 7 | Part7"

theorem toHealthProductsAct_checked : Checked provisions HealthProductsAct.provisions toHealthProductsAct .nil :=
  checked HealthProductsAct.sorted (by decide +kernel)

/-- To Plant Varieties Protection Act 2004. -/
noncomputable def toPlantVarietiesProtectionAct : Tree Ref := refs% "
14(11)(a)(ii) | 7 | 7
14(11)(e) | 5 | 5"

theorem toPlantVarietiesProtectionAct_checked : Checked provisions PlantVarietiesProtectionAct.provisions toPlantVarietiesProtectionAct .nil :=
  checked PlantVarietiesProtectionAct.sorted (by decide +kernel)

/-- To Registered Designs Act 2000. -/
noncomputable def toRegisteredDesignsAct : Tree Ref := refs% "
14(11)(a)(iii) | 51 | 51
14(11)(c) | 2(1) | 2(1)
14(11)(e) | 49 | 49"

theorem toRegisteredDesignsAct_checked : Checked provisions RegisteredDesignsAct.provisions toRegisteredDesignsAct .nil :=
  checked RegisteredDesignsAct.sorted (by decide +kernel)

/-- To Trade Marks Act 1998. -/
noncomputable def toTradeMarksAct : Tree Ref := refs% "
14(11)(a)(iv) | 64 | 64
14(11)(c) | 2(1) | 2(1)
14(11)(e) | 62 | 62"

theorem toTradeMarksAct_checked : Checked provisions TradeMarksAct.provisions toTradeMarksAct .nil :=
  checked TradeMarksAct.sorted (by decide +kernel)

/-- To Air Navigation Act 1966. -/
noncomputable def toAirNavigationAct : Tree Ref := refs% "
66(7)(b)(ii) | 30 | 30"

theorem toAirNavigationAct_checked : Checked provisions AirNavigationAct.provisions toAirNavigationAct .nil :=
  checked AirNavigationAct.sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
90(4) | 29C | 29C"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

/-- To Legal Profession Act 1966. -/
noncomputable def toLegalProfessionAct : Tree Ref := refs% "
105(14) | 33 | 33
105(15)(b) | 25 | 25"

theorem toLegalProfessionAct_checked : Checked provisions LegalProfessionAct.provisions toLegalProfessionAct .nil :=
  checked LegalProfessionAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
105(15)(b) | 6 | 6"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
38A(1)(c)(ii) | 116(6) | earlierVersion
80(1)(d)(ii) | 116(6) | earlierVersion
84(1)(b) | 116(6) | earlierVersion
85(5) | 2 | treaty
117(1) | 5 | earlierVersion
117(3) | 5 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
2(1)(b) | 6 | noSchedule"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨1295, 659, 0, 6, 1⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPoisonsAct.size + toMedicinesAct.size + toHealthProductsAct.size + toPlantVarietiesProtectionAct.size + toRegisteredDesignsAct.size + toTradeMarksAct.size + toAirNavigationAct.size + toSupremeCourtOfJudicatureAct.size + toLegalProfessionAct.size + toCompaniesAct.size, 0, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPoisonsAct_checked
#print axioms toMedicinesAct_checked
#print axioms toHealthProductsAct_checked
#print axioms toPlantVarietiesProtectionAct_checked
#print axioms toRegisteredDesignsAct_checked
#print axioms toTradeMarksAct_checked
#print axioms toAirNavigationAct_checked
#print axioms toSupremeCourtOfJudicatureAct_checked
#print axioms toLegalProfessionAct_checked
#print axioms toCompaniesAct_checked

end Law.PatentsAct
