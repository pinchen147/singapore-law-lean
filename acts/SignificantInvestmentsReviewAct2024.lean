import Law
import Tables.SignificantInvestmentsReviewAct2024
import Tables.ConstitutionOfTheRepublicOfSingapore
import Tables.TownCouncilsAct
import Tables.BusinessTrustsAct
import Tables.CompaniesAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.SecuritiesAndFuturesAct
import Tables.PoliceForceAct
import Tables.CriminalProcedureCode
/-! Significant Investments Review Act 2024. Act 1 of 2024. 530 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SignificantInvestmentsReviewAct2024

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
3 | 7(1) | 7(1)
3 | 5(1) | 5(1)
3 | 8(1) | 8(1)
3 | 4(1) | 4(1)
3 | 17(1) | 17(1)
3 | 54 | 54
3(b) | 6(2) | 6(2)
5(2) | (1)(b) | 5(1)(b)
5(5) | (4) | 5(4)
6(1) | 17(1) | 17(1)
6(2) | 3 | Part3
6(2) | 17 | 17
6(2) | 6 | Part3Div6
6(2) | 38 | 38
6(3) | (2) | 6(2)
6(3)(b)(i) | 3 | Part3
6(3)(b)(i) | 17 | 17
6(3)(b)(i) | 6 | Part3Div6
6(3)(b)(ii) | 4 | Part4
6(3)(b)(ii) | 41 | 41
6(3)(b)(ii) | 42 | 42
6(3)(b)(ii) | 45 | 45
6(4) | (2) | 6(2)
6(5)(a) | (2) | 6(2)
6(5)(b) | (4) | 6(4)
6(6)(a) | (2) | 6(2)
6(6)(b) | (4) | 6(4)
6(6)(c) | (5)(a) | 6(5)(a)
6(6)(d) | (5)(b) | 6(5)(b)
6(7) | 57 | 57
6(7) | (2) | 6(2)
6(7) | (5)(a) | 6(5)(a)
7(3) | (1) | 7(1)
7(3)(a) | 6(2) | 6(2)
7(4) | 6(5)(a) | 6(5)(a)
8(2) | (1)(b) | 8(1)(b)
8(5) | (1) | 8(1)
8(6) | (5) | 8(5)
9(1) | 57(1) | 57(1)
9(1)(b) | 4 | 4
9(2) | (1) | 9(1)
9(3) | (1)(b) | 9(1)(b)
9(3) | 5 | 5
9(4) | (1)(b) | 9(1)(b)
10(1) | 57(2) | 57(2)
10(1)(b) | 7 | 7
10(2) | (1) | 10(1)
10(3) | (1)(b) | 10(1)(b)
10(3) | 8 | 8
10(4) | (1)(b) | 10(1)(b)
11(1) | 9 | 9
11(1) | 10 | 10
11(2) | 9(3) | 9(3)
11(2) | 10(3) | 10(3)
13(1)(b) | 17(1) | 17(1)
13(1)(d) | 15(2) | 15(2)
13(3) | (2) | 13(2)
14(1)(a) | (2) | 14(2)
14(1)(a) | (8) | 14(8)
14(1)(b) | 57 | 57
14(2) | (3) | 14(3)
14(9) | 57 | 57
15(1)(i) | (j) | 15(1)(j)
15(1)(i) | (r) | 15(1)(r)
15(1)(j) | (i) | 15(1)(i)
15(1)(j) | (r) | 15(1)(r)
15(1)(p) | (b) | 15(1)(b)
15(1)(p) | (o) | 15(1)(o)
15(1)(q) | (b) | 15(1)(b)
15(1)(q) | (o) | 15(1)(o)
15(1)(u) | 57 | 57
15(4) | (3)(a) | 15(3)(a)
15(5)(b) | (c) | 15(5)(c)
15(5)(b) | (d) | 15(5)(d)
15(5)(d) | (c) | 15(5)(c)
15(8) | 57 | 57
16(2) | (1) | 16(1)
16(2) | 18(2) | 18(2)
16(2)(a) | (b) | 16(2)(b)
16(2)(a) | (b) | 16(2)(b)
16(2)(a) | (b) | 16(2)(b)
16(2)(a) | (b) | 16(2)(b)
16(2)(a) | (b) | 16(2)(b)
16(2)(a) | (b) | 16(2)(b)
16(3) | (b) | 16(2)(b)
16(3) | (2) | 16(2)
17(2) | (1) | 17(1)
17(3) | (1) | 17(1)
17(4) | (1) | 17(1)
17(5) | (1) | 17(1)
17(5) | (4) | 17(4)
18(2) | (1) | 18(1)
18(3) | (1) | 18(1)
18(4) | (1) | 18(1)
18(5) | (1) | 18(1)
18(6) | (4) | 18(4)
18(6) | (5) | 18(5)
18(6) | (1) | 18(1)
18(6) | (1) | 18(1)
19(2) | (1) | 19(1)
19(5) | (1)(a) | 19(1)(a)
19(5) | (3) | 19(3)
19(5)(b)(i) | (a) | 19(5)(a)
19(6) | (1)(b) | 19(1)(b)
19(7) | (4) | 19(4)
19(9) | (8) | 19(8)
19(9) | (1) | 19(1)
19(9) | (3) | 19(3)
19(9) | (4) | 19(4)
19(10)(a) | (1) | 19(1)
19(10)(a) | (3) | 19(3)
19(10)(a) | (4) | 19(4)
19(10)(b) | (8) | 19(8)
19(11) | (1) | 19(1)
19(11)(c) | 22 | 22
19(11)(c) | 23 | 23
19(11)(c) | 24 | 24
19(12) | (1) | 19(1)
19(12)(d) | 22 | 22
19(12)(d) | 23 | 23
19(12)(d) | 24 | 24
19(13) | (3) | 19(3)
19(13)(c) | 22 | 22
19(13)(c) | 23 | 23
19(13)(c) | 24 | 24
19(14) | (11) | 19(11)
19(14) | (12) | 19(12)
19(14) | (13) | 19(13)
19(14) | (1) | 19(1)
19(14) | (3) | 19(3)
19(14) | (1) | 19(1)
19(14) | (3) | 19(3)
20(2) | (1) | 20(1)
21(1) | 19(1) | 19(1)
21(1) | (3) | 19(3)
21(1) | (4) | 19(4)
21(2) | (1) | 21(1)
21(2) | (12) | 21(12)
21(3)(a) | (2) | 21(2)
21(4) | (3)(a) | 21(3)(a)
21(4) | 19(1)(a) | 19(1)(a)
21(4) | (3) | 19(3)
21(4) | (4) | 19(4)
21(4)(b)(i) | (a) | 21(4)(a)
21(5) | (3)(a) | 21(3)(a)
21(5) | 19(1)(b) | 19(1)(b)
21(5)(a) | (1) | 21(1)
21(6) | (3)(a) | 21(3)(a)
21(6) | (12) | 21(12)
21(7) | (3) | 21(3)
21(8) | (3) | 21(3)
21(9) | (8) | 21(8)
21(10) | (3) | 21(3)
21(11) | (2) | 21(2)
21(11) | (8) | 21(8)
22(1)(a) | 19 | 19
22(1)(a) | 19(1)(b) | 19(1)(b)
22(1)(b) | 19(1)(a) | 19(1)(a)
22(1)(b) | (3) | 19(3)
22(1)(b) | (4) | 19(4)
22(1)(c) | 19(5) | 19(5)
22(1)(d) | 19(5) | 19(5)
22(1)(d) | (7) | 19(7)
22(2)(a)(ii) | 25 | 25
22(2)(a)(ii) | 22(2) | 22(2)
22(2)(a)(iii) | 22(2) | 22(2)
22(2)(c) | 19(4) | 19(4)
22(3) | (2) | 22(2)
22(3)(b) | (a) | 22(3)(a)
22(4) | (2) | 22(2)
22(5) | (2) | 22(2)
22(5) | (4) | 22(4)
23(1)(a) | 19(1)(b) | 19(1)(b)
23(1)(b) | 19(1)(b) | 19(1)(b)
23(1)(c) | 19(6) | 19(6)
23(1)(d) | 19(6) | 19(6)
23(2) | 25 | 25
23(2) | 23(2) | 23(2)
23(2)(a) | 23(2) | 23(2)
23(2)(c) | (a) | 23(2)(a)
23(2)(c) | (b) | 23(2)(b)
23(2)(d) | 23(2) | 23(2)
23(3) | (2) | 23(2)
23(3)(b) | (a) | 23(3)(a)
23(4) | (2) | 23(2)
23(5) | (2) | 23(2)
23(5) | (4) | 23(4)
24(1)(a) | 21(8) | 21(8)
24(1)(b) | 21(2) | 21(2)
24(1)(c) | 21(2) | 21(2)
24(1)(c) | 21(4) | 21(4)
24(1)(c) | 19(1)(a) | 19(1)(a)
24(1)(c) | (3) | 19(3)
24(1)(d) | 21(2) | 21(2)
24(1)(d) | 21(5) | 21(5)
24(1)(d) | 19(1)(b) | 19(1)(b)
24(1)(e) | 21(4) | 21(4)
24(1)(e) | (5) | 21(5)
24(2)(a)(ii) | 25 | 25
24(2)(a)(ii) | 24(2) | 24(2)
24(2)(a)(iii) | 24(2) | 24(2)
24(3) | (2) | 24(2)
24(3)(b) | (a) | 24(3)(a)
24(4) | (2) | 24(2)
24(5) | (2) | 24(2)
24(5) | (4) | 24(4)
25(1) | 22(2) | 22(2)
25(1) | 23(2) | 23(2)
25(1) | 24(2) | 24(2)
25(1)(a) | 22(2) | 22(2)
25(1)(a) | 23(2) | 23(2)
25(1)(a) | 24(2) | 24(2)
25(1)(c) | 22(2) | 22(2)
25(1)(c) | 23(2) | 23(2)
25(1)(c) | 24(2) | 24(2)
25(1)(d) | 22(2) | 22(2)
25(1)(d) | 23(2) | 23(2)
25(1)(d) | 24(2) | 24(2)
25(2) | (1) | 25(1)
25(2) | 22(2) | 22(2)
25(2) | 23(2) | 23(2)
25(2) | 24(2) | 24(2)
25(3) | (1)(c) | 25(1)(c)
25(4) | (1)(d) | 25(1)(d)
25(5) | (1)(d) | 25(1)(d)
26(2)(e) | (c) | 26(2)(c)
26(2)(e) | (d) | 26(2)(d)
26(3) | (2) | 26(2)
27(1) | (5) | 27(5)
27(1) | (6) | 27(6)
27(2) | (1) | 27(1)
27(3) | (4) | 27(4)
27(4)(a) | (1) | 27(1)
27(5) | (4)(a) | 27(4)(a)
27(6) | (4)(a) | 27(4)(a)
27(7) | (1) | 27(1)
28(1)(a) | 27(4)(a) | 27(4)(a)
28(1)(b) | 27(1) | 27(1)
28(3) | (2) | 28(2)
28(5) | (2) | 28(2)
28(6) | (4) | 28(4)
29(1) | 30 | 30
29(1)(a) | (2) | 29(2)
29(2) | (1)(a) | 29(1)(a)
29(3) | 57 | 57
29(3)(a) | (2)(c) | 29(2)(c)
30(1) | (2) | 30(2)
30(2) | (1) | 30(1)
30(3)(f) | (d) | 30(3)(d)
30(3)(f) | (e) | 30(3)(e)
30(4) | (1) | 30(1)
30(5) | (1)(c) | 30(1)(c)
30(6)(a) | (1) | 30(1)
31(1) | 29 | 29
31(1) | 30 | 30
31(2) | (1) | 31(1)
31(2) | (4) | 31(4)
31(3) | (2) | 31(2)
31(4) | (5) | 31(5)
31(4) | (2) | 31(2)
31(4)(b) | 38(1) | 38(1)
31(4)(b) | 38(3)(b) | 38(3)(b)
31(4)(b)(i) | 38(3)(b) | 38(3)(b)
31(4)(b)(i) | 38(3)(b) | 38(3)(b)
31(4)(b)(i) | (c) | 38(3)(c)
31(4)(b)(ii) | 38(3)(b) | 38(3)(b)
31(4)(b)(ii) | (c) | 38(3)(c)
31(4)(b)(ii) | 43(3)(a) | 43(3)(a)
31(5) | (4) | 31(4)
32(5)(a) | 33 | 33
32(5)(a) | 32(5) | 32(5)
32(5)(b) | 32(5) | 32(5)
32(6) | (5) | 32(5)
32(6)(b) | (a) | 32(6)(a)
32(7) | (5) | 32(5)
32(8) | (5) | 32(5)
32(8) | (7) | 32(7)
32(9) | (2)(b) | 32(2)(b)
33(1) | 32(5) | 32(5)
33(1)(a) | 32(5) | 32(5)
33(1)(d) | 32(5) | 32(5)
33(2) | (1) | 33(1)
33(2) | 32(5) | 32(5)
33(3) | (1)(c) | 33(1)(c)
33(4) | (1)(d) | 33(1)(d)
33(5) | (1)(d) | 33(1)(d)
34(2) | (1)(b) | 34(1)(b)
34(3)(X) | (1) | 34(1)
34(4) | (3) | 34(3)
34(4)(c) | 15(1)(r) | 15(1)(r)
34(5)(a) | (1) | 34(1)
34(5)(a) | (3) | 34(3)
35(1) | 34 | 34
35(2) | (1) | 35(1)
35(3) | (1) | 35(1)
35(4)(a) | (1) | 35(1)
35(4)(b) | (1) | 35(1)
35(5) | (1) | 35(1)
35(6) | (1) | 35(1)
35(7) | (1) | 35(1)
35(7) | (6) | 35(6)
35(9) | (8) | 35(8)
35(10) | (3) | 35(3)
35(10) | (4) | 35(4)
35(10) | (9) | 35(9)
36(1)(a)(i)(A) | 18(3) | 18(3)
36(1)(a)(i)(A) | 19(10) | 19(10)
36(1)(a)(i)(A) | 20(2) | 20(2)
36(1)(a)(i)(A) | 21(11) | 21(11)
36(1)(a)(i)(A) | 32(8) | 32(8)
36(1)(a)(i)(A) | 32(2)(a) | 32(2)(a)
36(1)(b)(i) | 18(3) | 18(3)
36(1)(b)(i) | 19(10) | 19(10)
36(1)(b)(i) | 20(2) | 20(2)
36(1)(b)(i) | 21(11) | 21(11)
36(1)(b)(i) | 32(8) | 32(8)
36(1)(b)(i) | 32(2)(a) | 32(2)(a)
36(2)(a)(i) | 18(3) | 18(3)
36(2)(a)(ii) | 19(10) | 19(10)
36(2)(a)(iii) | 20(2) | 20(2)
36(2)(a)(iv) | 21(11) | 21(11)
36(2)(a)(iv) | (ii)(A) | 36(2)(a)(ii)(A)
36(2)(a)(iv) | (B) | 36(2)(a)(ii)(B)
36(2)(a)(iv) | (C) | 36(2)(a)(ii)(C)
36(2)(a)(iv) | (ii)(A) | 36(2)(a)(ii)(A)
36(2)(a)(iv) | (B) | 36(2)(a)(ii)(B)
36(2)(a)(iv) | (C) | 36(2)(a)(ii)(C)
36(2)(a)(v) | 32(8) | 32(8)
36(2)(a)(v) | 32(2)(a) | 32(2)(a)
36(2)(a)(v) | 32(2)(a)(i) | 32(2)(a)(i)
36(2)(a)(v) | (ii) | 32(2)(a)(ii)
36(2)(a)(v) | (iii) | 32(2)(a)(iii)
36(2)(a)(v) | (iv) | 32(2)(a)(iv)
36(2)(a)(v) | (vi) | 32(2)(a)(vi)
36(3) | 21(1) | 21(1)
36(3) | (12) | 21(12)
37(a) | 17(1) | 17(1)
37(b) | 19(1) | 19(1)
37(b) | (3) | 19(3)
37(b) | (4) | 19(4)
37(c) | 19(8) | 19(8)
37(d) | 21(3)(a) | 21(3)(a)
37(e) | 21(8) | 21(8)
37(f) | 22(2) | 22(2)
37(f) | 23(2) | 23(2)
37(f) | 24(2) | 24(2)
37(g) | 27(4)(b) | 27(4)(b)
37(h) | 28(2) | 28(2)
37(i) | 30(1) | 30(1)
37(j) | 32(5) | 32(5)
37(j) | 32(7) | 32(7)
37(a) | (a) | 37(a)
37(b) | 19(1) | 19(1)
37(b) | (3) | 19(3)
37(b) | (4) | 19(4)
37(b) | (b) | 37(b)
37(c) | 19(8) | 19(8)
37(c) | (c) | 37(c)
37(d) | 21(2) | 21(2)
37(d) | (d) | 37(d)
37(e) | 21(8) | 21(8)
37(e) | (e) | 37(e)
37(f) | 22(2) | 22(2)
37(f) | 23(2) | 23(2)
37(f) | 24(2) | 24(2)
37(f) | (f) | 37(f)
37(g) | 27(1) | 27(1)
37(g) | (g) | 37(g)
37(h) | 27(4)(b) | 27(4)(b)
37(h) | (g) | 37(g)
37(i) | 28(2) | 28(2)
37(i) | (h) | 37(h)
37(j) | 30(1) | 30(1)
37(j) | (i) | 37(i)
37(k) | 32(5) | 32(5)
37(k) | 32(7) | 32(7)
37(k) | (j) | 37(j)
38(2) | (1) | 38(1)
38(3) | (1) | 38(1)
38(4) | (3)(b) | 38(3)(b)
38(5) | (3)(a) | 38(3)(a)
38(5) | (3)(c) | 38(3)(c)
38(5) | (3)(b) | 38(3)(b)
38(6) | (3) | 38(3)
39(1) | (2) | 39(2)
39(1) | 44(1) | 44(1)
39(1) | 38 | 38
39(1) | 38 | 38
39(2) | 38(1) | 38(1)
39(2) | 38(3) | 38(3)
39(3) | 38 | 38
39(3) | (1) | 39(1)
39(4) | 38 | 38
39(4) | (1) | 39(1)
40(2) | (3) | 40(3)
40(2) | (4) | 40(4)
43(1) | 39 | 39
43(5) | (3) | 43(3)
44(1) | 38(3) | 38(3)
44(2)(a) | 39 | 39
44(2)(c) | 45 | 45
44(3) | 45 | 45
44(3) | 39 | 39
45(2) | (1) | 45(1)
45(2)(h) | 39 | 39
45(3) | (1) | 45(1)
46(1) | 32(9) | 32(9)
47(1) | 48 | 48
47(2) | 48 | 48
47(2) | 49 | 49
47(2) | 50 | 50
47(2) | 32 | 32
47(3)(a)(i) | 48 | 48
47(3)(a)(i) | (1) | 47(1)
47(3)(a)(ii) | 48 | 48
47(3)(a)(ii) | 49 | 49
47(3)(a)(ii) | 50 | 50
47(3)(a)(ii) | (2) | 47(2)
47(3)(b) | 48 | 48
47(3)(b) | 49 | 49
47(3)(b) | 50 | 50
47(3)(b) | 52 | 52
48(1)(a) | 47(1) | 47(1)
48(1)(a) | (2) | 47(2)
48(2) | (1) | 48(1)
48(2)(b) | 47(1) | 47(1)
48(2)(b) | (2) | 47(2)
48(3) | (1) | 48(1)
48(3) | (2) | 48(2)
48(3) | 49(2)(g) | 49(2)(g)
48(4) | (2) | 48(2)
48(4) | 49(2)(g) | 49(2)(g)
48(5) | (4) | 48(4)
48(6) | (1) | 48(1)
49(1)(b) | (2) | 49(2)
49(1)(b) | 47(1) | 47(1)
49(1)(b) | (2) | 47(2)
49(2) | (1) | 49(1)
49(2)(g) | 47(1) | 47(1)
49(2)(g) | (2) | 47(2)
49(3) | (2)(e) | 49(2)(e)
50(1)(a)(i) | 48 | 48
50(1)(b)(i) | 48 | 48
50(1)(c) | 49 | 49
50(2)(c) | (1) | 50(1)
50(2)(e) | (d)(i) | 50(2)(d)(i)
50(3) | (1)(b) | 50(1)(b)
50(3) | (2) | 50(2)
50(4) | (2)(d) | 50(2)(d)
50(4) | (3) | 50(3)
50(5) | (2)(h) | 50(2)(h)
50(12) | (2)(d) | 50(2)(d)
50(12) | (3) | 50(3)
52(1)(a) | 48(1) | 48(1)
52(1)(a) | (2) | 48(2)
52(1)(b) | 49(2)(g) | 49(2)(g)
52(2)(a) | 48(1) | 48(1)
52(2)(a) | (2) | 48(2)
52(2)(a) | 49(2)(g) | 49(2)(g)
52(2)(b) | 48(1) | 48(1)
52(2)(b) | (2) | 48(2)
52(2)(b) | 49(2)(g) | 49(2)(g)
52(3) | (1) | 52(1)
52(3) | (2) | 52(2)
52(4) | (1) | 52(1)
52(5) | (1) | 52(1)
53(1) | (2) | 53(2)
53(1)(a) | 36(1)(a)(i)(A) | 36(1)(a)(i)(A)
53(1)(b) | 36(1)(b)(i) | 36(1)(b)(i)
53(1)(b) | (ii) | 36(1)(b)(ii)
53(2) | 6(2) | 6(2)
53(2) | (3) | 53(3)
53(2)(a) | 36(1)(a)(i)(A) | 36(1)(a)(i)(A)
53(2)(b) | 36(1)(b)(i) | 36(1)(b)(i)
53(2)(b) | (ii) | 36(1)(b)(ii)
53(3) | (2) | 53(2)
53(3)(a) | 3 | Part3
53(3)(b) | 52(1)(a) | 52(1)(a)
53(3)(c) | 52(2) | 52(2)
53(4) | (1) | 53(1)
53(4) | (2) | 53(2)
53(6) | 7(1) | 7(1)
54(2) | 6(2) | 6(2)
54(3) | (1) | 54(1)
54(3) | (2) | 54(2)
54(5) | (1) | 54(1)
54(5) | (2) | 54(2)
56(2) | 6(2) | 6(2)
56(2)(a) | 6(3)(b) | 6(3)(b)
56(2)(b) | 6(3)(b) | 6(3)(b)
57(2) | 6(2) | 6(2)
57(2)(a) | 14(1) | 14(1)
57(2)(a) | (9) | 14(9)
57(2)(a) | 16(2) | 16(2)
57(2)(a) | (3) | 16(3)
57(2)(a) | 29(3) | 29(3)
57(2)(a) | 54(4)(a) | 54(4)(a)
57(2)(b) | 53(2) | 53(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
3 | 30(1) | 30(1)"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

/-- To Town Councils Act 1988. -/
noncomputable def toTownCouncilsAct : Tree Ref := refs% "
3(b) | 4 | 4"

theorem toTownCouncilsAct_checked : Checked provisions TownCouncilsAct.provisions toTownCouncilsAct .nil :=
  checked TownCouncilsAct.sorted (by decide +kernel)

/-- To Business Trusts Act 2004. -/
noncomputable def toBusinessTrustsAct : Tree Ref := refs% "
13(1)(b) | 2 | 2
13(1)(d) | 2 | 2
13(1)(d) | 2 | 2"

theorem toBusinessTrustsAct_checked : Checked provisions BusinessTrustsAct.provisions toBusinessTrustsAct .nil :=
  checked BusinessTrustsAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
13(1)(b) | 4(1) | 4(1)
13(1)(b) | 4(1) | 4(1)
13(1)(d) | 4(1) | 4(1)
13(1)(d) | 4(1) | 4(1)
26(1)(e) | 210 | 210
26(2)(a) | 210 | 210
30(3)(a) | 210 | 210"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
13(1)(d)(iii) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
13(1)(d) | 7 | Part7
13(1)(d) | 2(1) | 2(1)
13(1)(d) | 245(1) | 245(1)
26(1)(e) | 71 | 71
26(1)(f) | 7 | Part7
26(1)(g) | 94 | 94
26(2)(a) | 71 | 71
26(2)(b) | 7 | Part7
29(3)(b) | 7 | Part7
30(3)(a) | 71 | 71
30(3)(b) | 7 | Part7
30(3)(c) | 94(7) | 94(7)"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Securities and Futures Act 2001. -/
noncomputable def toSecuritiesAndFuturesAct : Tree Ref := refs% "
15(9) | 81SF | 81SF
25(2)(b) | 2(1) | 2(1)
33(2)(b) | 2(1) | 2(1)"

theorem toSecuritiesAndFuturesAct_checked : Checked provisions SecuritiesAndFuturesAct.provisions toSecuritiesAndFuturesAct .nil :=
  checked SecuritiesAndFuturesAct.sorted (by decide +kernel)

/-- To Police Force Act 2004. -/
noncomputable def toPoliceForceAct : Tree Ref := refs% "
47(3)(a) | 64(1) | 64(1)"

theorem toPoliceForceAct_checked : Checked provisions PoliceForceAct.provisions toPoliceForceAct .nil :=
  checked PoliceForceAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
51 | 370 | 370
51 | 371 | 371
51 | 372 | 372"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

def counts : Counts := ⟨880, 530, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toConstitutionOfTheRepublicOfSingapore.size + toTownCouncilsAct.size + toBusinessTrustsAct.size + toCompaniesAct.size + toLimitedLiabilityPartnershipsAct.size + toInsolvencyRestructuringAndDissolutionAct.size + toSecuritiesAndFuturesAct.size + toPoliceForceAct.size + toCriminalProcedureCode.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked
#print axioms toTownCouncilsAct_checked
#print axioms toBusinessTrustsAct_checked
#print axioms toCompaniesAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toSecuritiesAndFuturesAct_checked
#print axioms toPoliceForceAct_checked
#print axioms toCriminalProcedureCode_checked

end Law.SignificantInvestmentsReviewAct2024
