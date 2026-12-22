import Law
import Tables.PersonalDataProtectionAct
import Tables.BroadcastingAct
import Tables.NewspaperAndPrintingPressesAct
import Tables.BusinessTrustsAct
import Tables.CompaniesAct
import Tables.InfoCommunicationsMediaDevelopmentAuthorityAct
import Tables.ConsumerProtectionFairTradingAct
import Tables.MonetaryAuthorityOfSingaporeAct
import Tables.PublicSectorGovernanceAct
import Tables.PenalCode
import Tables.LimitedLiabilityPartnershipsAct
import Tables.FinancialProcedureAct
import Tables.InterpretationAct
/-! Personal Data Protection Act 2012. 2020 Revised Edition. 573 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PersonalDataProtectionAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 17(1) | 17(1)
Sch1 | Fifth | Sch5
Sch1 | Twelfth | Sch12
Sch1:1(1) | (2) | Sch1:1(2)
Sch1:1(2) | (1) | Sch1:1(1)
Sch1:1(1) | (2) | Sch1:1(2)
Sch1:1(1) | (3) | Sch1:1(3)
Sch1:1(1) | (4) | Sch1:1(4)
Sch1:1(2) | (1) | Sch1:1(1)
Sch1:1(2)(a) | (1) | Sch1:1(1)
Sch1:1(2)(b) | (1) | Sch1:1(1)
Sch1:1(3) | (2)(a) | Sch1:1(2)(a)
Sch1:1(4) | (1) | Sch1:1(1)
Sch1:1(4) | 37(6) | 37(6)
Sch1:6(1) | (2) | Sch1:6(2)
Sch1:6(2) | (1) | Sch1:6(1)
Sch1:8(b) | (a) | Sch1:8(a)
Sch1:1(1) | (2) | Sch1:1(2)
Sch1:1(1) | (3) | Sch1:1(3)
Sch1:1(1) | (4) | Sch1:1(4)
Sch1:1(1) | (5) | Sch1:1(5)
Sch1:1(2) | (1) | Sch1:1(1)
Sch1:2(1) | (2) | Sch1:2(2)
Sch1:2(1) | (3) | Sch1:2(3)
Sch1:2(1) | (4) | Sch1:2(4)
Sch1:2(2)(a) | (1) | Sch1:2(1)
Sch1:2(2)(b) | (1) | Sch1:2(1)
Sch1:3(a)(iii) | 1(1) | Sch1:1(1)
Sch1:3(a)(iii) | 2(1) | Sch1:2(1)
Sch1:1(1) | (3) | Sch1:1(3)
Sch1:1(1) | (4) | Sch1:1(4)
Sch1:1(1) | (5) | Sch1:1(5)
Sch1:1(1)(a) | (2) | Sch1:1(2)
Sch1:1(2) | (1) | Sch1:1(1)
Sch1:1(3) | (1)(a) | Sch1:1(1)(a)
Sch1:1(3) | (c) | Sch1:1(1)(c)
Sch1:1(4) | (1)(b) | Sch1:1(1)(b)
Sch1:1(5) | (2)(c) | Sch1:1(2)(c)
Sch1:1(5) | (d) | Sch1:1(2)(d)
Sch1:1(6) | (1) | Sch1:1(1)
Sch1:1(6) | 37(6) | 37(6)
Sch1:2 | 1(5) | Sch1:1(5)
Sch2 | 2(1) | 2(1)
Sch2 | 17(1) | 17(1)
Sch2:1(1) | (2) | Sch2:1(2)
Sch2:1(2) | (1) | Sch2:1(1)
Sch2:1(3) | (1) | Sch2:1(1)
Sch2:1(3) | 37(6) | 37(6)
Sch5 | 21(2) | 21(2)
Sch5:1 | 21(1) | 21(1)
Sch5:1(h) | 3 | Sch1:3
Sch5:1(h) | 3 | Sch1:Part3
Sch5:1(h) | First | Sch1
Sch5:2 | 1(j)(i) | Sch5:1(j)(i)
Sch6 | 22(7) | 22(7)
Sch6:1 | 22 | 22
Sch7 | 48P(5) | 48P(5)
Sch7:2A(4) | (5) | Sch7:2A(5)
Sch7:2B(3) | (2)(b) | Sch7:2B(2)(b)
Sch7:3(2) | (1) | Sch7:3(1)
Sch7:3(4)(b) | 2B(2)(b) | Sch7:2B(2)(b)
Sch7:4(2)(c) | 65 | 65
Sch7:7(b) | 48Q | 48Q
Sch8 | 37(5) | 37(5)
Sch8:1(1) | 9 | Part9
Sch8:1(1)(e) | (d) | Sch8:1(1)(d)
Sch8:1(2) | (1)(e) | Sch8:1(1)(e)
Sch9 | 50(2) | 50(2)
Sch9:1(1) | 50 | 50
Sch9:1(2) | (1) | Sch9:1(1)
Sch9:1(5) | (1) | Sch9:1(1)
Sch9:1(5) | (2) | Sch9:1(2)
Sch9:1A(1) | 50 | 50
Sch9:1A(2) | (1)(c) | Sch9:1A(1)(c)
Sch9:1A(3) | (1)(c) | Sch9:1A(1)(c)
Sch9:2(1) | 50 | 50
Sch9:2(3) | (2) | Sch9:2(2)
Sch9:2(4) | (3) | Sch9:2(3)
Sch9:2(4) | (1) | Sch9:2(1)
Sch9:2(4)(b) | (2)(b) | Sch9:2(2)(b)
Sch9:3(1)(a)(i) | 1 | Sch9:1
Sch9:3(1)(a)(i) | 2 | Sch9:2
Sch9:3(1)(b)(i) | 1 | Sch9:1
Sch9:3(1)(c) | 2 | Sch9:2
Sch9:3(2)(c) | (1) | Sch9:3(1)
Sch9:3(2)(e) | (d)(i) | Sch9:3(2)(d)(i)
Sch9:3(3) | (1)(b) | Sch9:3(1)(b)
Sch9:3(3) | (2) | Sch9:3(2)
Sch9:3(4) | (2)(d) | Sch9:3(2)(d)
Sch9:3(4) | (3) | Sch9:3(3)
Sch9:3(5) | (2)(h) | Sch9:3(2)(h)
Sch9:3(12) | (2)(d) | Sch9:3(2)(d)
Sch9:3(12) | (3) | Sch9:3(3)
Sch10 | 37(6) | 37(6)
Sch11 | 48F(4) | 48F(4)
2(1) | 7 | 7
2(1) | 48P(4) | 48P(4)
2(1) | Seventh | Sch7
2(1) | 48P(1) | 48P(1)
2(1) | 5 | 5
2(1) | 8(1)(a) | 8(1)(a)
2(1) | 8(1)(b) | 8(1)(b)
2(1)(d) | 8(1)(b) | 8(1)(b)
2(1)(b) | Second | Sch2
2(1)(b) | 21(4) | 21(4)
2(1)(b) | 26D(6) | 26D(6)
2(1)(b) | Second | Sch2
2(1)(c) | (2) | 2(2)
4(1) | 3 | Part3
4(1) | 4 | Part4
4(1) | 5 | Part5
4(1) | 6 | Part6
4(1) | 6A | Part6A
4(1) | 6B | Part6B
4(2) | 3 | Part3
4(2) | 4 | Part4
4(2) | 5 | Part5
4(2) | 6 | Part6
4(2) | 6A | Part6A
4(2) | 6B | Part6B
4(2) | 24 | 24
4(2) | 25 | 25
4(2) | 26C(3)(a) | 26C(3)(a)
4(2) | 26E | 26E
4(4)(b) | 24 | 24
4(5) | 3 | Part3
4(5) | 4 | Part4
4(5) | 5 | Part5
4(5) | 6 | Part6
4(5) | 6A | Part6A
4(6)(a) | 3 | Part3
4(6)(a) | 4 | Part4
4(6)(a) | 5 | Part5
4(6)(a) | 6 | Part6
4(6)(a) | 6A | Part6A
4(6)(a) | 6B | Part6B
4(6)(b) | 3 | Part3
4(6)(b) | 4 | Part4
4(6)(b) | 5 | Part5
4(6)(b) | 6 | Part6
4(6)(b) | 6A | Part6A
4(6)(b) | 6B | Part6B
9(1) | 8(1) | 8(1)
10(1) | 59 | 59
10(4)(a) | (b) | 10(4)(b)
11(4) | (3) | 11(3)
11(5) | (3) | 11(3)
11(5) | (4) | 11(4)
11(5A) | (5) | 11(5)
11(5A) | (3) | 11(3)
11(6) | (3) | 11(3)
12(c) | (a) | 12(a)
12(d)(i) | (a) | 12(a)
12(d)(ii) | (b) | 12(b)
14(1)(a) | 20 | 20
14(3) | (2) | 14(2)
15(1)(a) | 14 | 14
15(3) | (2) | 15(2)
15(3) | (9) | 15(9)
15(4) | (3)(c) | 15(3)(c)
15(4) | (3)(b) | 15(3)(b)
15(4) | (c) | 15(3)(c)
15(4) | (3)(a) | 15(3)(a)
15(5) | (3) | 15(3)
15(5) | (4) | 15(4)
15(5)(b) | (3) | 15(3)
15(5)(b) | (4) | 15(4)
15(6) | (2) | 15(2)
15(6) | (9) | 15(9)
15(6)(b) | (a) | 15(6)(a)
15(6)(c) | (a) | 15(6)(a)
15(7) | (6)(c) | 15(6)(c)
15(7) | (6)(b) | 15(6)(b)
15(7) | (c) | 15(6)(c)
15(7) | (6)(a) | 15(6)(a)
15(8) | (6) | 15(6)
15(8) | (7) | 15(7)
15(8) | (6) | 15(6)
15(8) | (7) | 15(7)
15(9) | (3) | 15(3)
15(9) | (4) | 15(4)
15(9) | (5) | 15(5)
15(9) | (6) | 15(6)
15(9) | (7) | 15(7)
15(9) | (8) | 15(8)
15A(2) | (3) | 15A(3)
15A(2)(a) | (4) | 15A(4)
15A(2)(b) | (4)(b)(iii) | 15A(4)(b)(iii)
15A(3) | (2) | 15A(2)
15A(4) | (2)(a) | 15A(2)(a)
15A(5) | (4)(a) | 15A(4)(a)
16(2) | (1) | 16(1)
16(4) | 25 | 25
17(1)(a) | First | Sch1
17(1)(a) | 1 | Sch2:Part1
17(1)(a) | Second | Sch2
17(1)(b) | First | Sch1
17(1)(b) | 2 | Sch2:Part2
17(1)(b) | Second | Sch2
17(1)(c) | First | Sch1
17(1)(c) | 3 | Sch2:Part3
17(1)(c) | Second | Sch2
17(2)(a)(i) | (1)(c) | 17(1)(c)
17(2)(a)(ii) | (1)(a) | 17(1)(a)
17(2)(b)(i) | (1)(a) | 17(1)(a)
17(2)(b)(ii) | (1)(b) | 17(1)(b)
17(2)(b)(ii) | (c) | 17(1)(c)
18(b) | 20 | 20
19(a) | 16 | 16
20(1) | 14(1)(a) | 14(1)(a)
20(1) | 18(b) | 18(b)
20(1)(b) | (a) | 20(1)(a)
20(3) | (1) | 20(1)
20(3)(a) | 15 | 15
20(3)(a) | 15A | 15A
20(3)(b) | 17 | 17
20(4) | (3) | 20(3)
20(4) | (5) | 20(5)
20(5) | (4) | 20(4)
21(1) | (2) | 21(2)
21(1) | (3) | 21(3)
21(1) | (4) | 21(4)
21(1)(b) | (a) | 21(1)(a)
21(2) | (1) | 21(1)
21(2) | Fifth | Sch5
21(3) | (3A) | 21(3A)
21(3) | (1) | 21(1)
21(3A) | (3)(c) | 21(3)(c)
21(3A) | (d) | 21(3)(d)
21(4) | (1)(b) | 21(1)(b)
21(5) | (1) | 21(1)
21(5) | (2) | 21(2)
21(5) | (3) | 21(3)
21(5) | (4) | 21(4)
21(5) | (2) | 21(2)
21(5) | (3) | 21(3)
21(5) | (4) | 21(4)
21(6)(a) | (1) | 21(1)
21(6)(b) | (2) | 21(2)
21(6)(b) | (3) | 21(3)
21(6)(b) | (1) | 21(1)
21(7)(a) | (1) | 21(1)
21(7)(b) | (5) | 21(5)
21(7)(b) | (1) | 21(1)
21(7)(b) | (2) | 21(2)
21(7)(b) | (3) | 21(3)
22(2)(b) | (3) | 22(3)
22(4) | (2)(b) | 22(2)(b)
22(4) | (3) | 22(3)
22(5) | (2)(a) | 22(2)(a)
22(5) | (4) | 22(4)
22(7) | Sixth | Sch6
22A(1)(a) | 21(1)(a) | 21(1)(a)
22A(2) | (1) | 22A(1)
26(2) | (1) | 26(1)
26(3) | (2) | 26(2)
26B(2) | (1)(a) | 26B(1)(a)
26B(3) | (1)(b) | 26B(1)(b)
26B(4) | (1) | 26B(1)
26B(4) | (2) | 26B(2)
26B(4) | (3) | 26B(3)
26C(2) | (3) | 26C(3)
26C(3) | 26E | 26E
26C(4) | (2) | 26C(2)
26C(4) | (3)(b) | 26C(3)(b)
26D(1) | 26C | 26C
26D(2) | (5) | 26D(5)
26D(2) | (6) | 26D(6)
26D(2) | (7) | 26D(7)
26D(2) | (1) | 26D(1)
26D(2) | 26B(1)(a) | 26B(1)(a)
26D(3) | (1) | 26D(1)
26D(3) | (2) | 26D(2)
26D(4) | (1) | 26D(1)
26D(5) | (2) | 26D(2)
26D(6) | (2) | 26D(2)
26D(7) | (2) | 26D(2)
26D(8) | (1) | 26D(1)
26D(8) | (2) | 26D(2)
26D(9) | (1) | 26D(1)
26D(9) | (2) | 26D(2)
36(1) | 43A(1) | 43A(1)
36(1)(d) | 39 | 39
36(4) | (3) | 36(3)
37(1) | (5) | 37(5)
37(2) | (1) | 37(1)
37(3) | (4) | 37(4)
37(4) | (3) | 37(3)
37(5) | Eighth | Sch8
37(6) | Tenth | Sch10
42(2) | (1) | 42(1)
42(4) | (1) | 42(1)
42(4)(d) | (c) | 42(4)(c)
42(4)(e) | (1) | 42(1)
42(5) | (1) | 42(1)
42(5) | (4) | 42(4)
43(1) | 48(2) | 48(2)
43(2) | (1) | 43(1)
43(2)(a)(i) | 40(2) | 40(2)
43(3) | (2)(b)(i) | 43(2)(b)(i)
43(3) | 40(2) | 40(2)
43(4) | (1) | 43(1)
43(5) | 43A | 43A
43(5)(a) | 39 | 39
43(5)(b) | 39 | 39
43A(1) | 43(1) | 43(1)
43A(3) | (2)(a) | 43A(2)(a)
43A(3)(a) | 40(2) | 40(2)
43A(3)(b) | 43(2)(b)(i) | 43(2)(b)(i)
44 | 48(2) | 48(2)
45 | 48(3) | 48(3)
48(2) | 43(1) | 43(1)
48(2) | 44 | 44
48(3) | 45 | 45
48(4) | (1) | 48(1)
48(4) | (2) | 48(2)
48(4) | (3) | 48(3)
48(5) | 52(7) | 52(7)
48(5)(a) | 52(7) | 52(7)
48(5)(b) | 52A(7) | 52A(7)
48(5)(b) | 52A(7) | 52A(7)
48A(1)(b) | 36(1) | 36(1)
48A(3) | (1) | 48A(1)
48A(6) | (5) | 48A(5)
48B(1) | (2) | 48B(2)
48B(1) | (3) | 48B(3)
48B(2) | (1) | 48B(1)
48B(3) | (2) | 48B(2)
48B(4) | 52(7) | 52(7)
48B(4)(a) | 52(7) | 52(7)
48B(4)(b) | 52A(7) | 52A(7)
48B(4)(b) | 52A(7) | 52A(7)
48C(2)(a) | 48D(1) | 48D(1)
48C(2)(a) | 48E(1) | 48E(1)
48C(2)(a) | 48F(1) | 48F(1)
48D(2) | (1) | 48D(1)
48D(3) | (2) | 48D(2)
48D(4)(a) | (1) | 48D(1)
48D(4)(b) | 48F(1) | 48F(1)
48E(2) | (1) | 48E(1)
48E(3) | (2) | 48E(2)
48E(4)(a) | 48D(1) | 48D(1)
48E(4)(a) | 48F(1) | 48F(1)
48F(2) | (1) | 48F(1)
48F(3) | (2) | 48F(2)
48F(4)(a) | (1) | 48F(1)
48F(4)(c) | Eleventh | Sch11
48G(2) | (1) | 48G(1)
48G(3) | (1) | 48G(1)
48G(4) | 65 | 65
48G(4)(f) | (1) | 48G(1)
48G(4)(f) | (3) | 48G(3)
48H(1)(a) | 21 | 21
48H(1)(b) | 22 | 22
48H(1)(c) | 26H | 26H
48H(1)(d) | 21 | 21
48H(1)(d) | 22 | 22
48H(1)(e) | 26H | 26H
48H(2) | (1) | 48H(1)
48I(1)(a) | 3 | Part3
48I(1)(a) | 4 | Part4
48I(1)(a) | 5 | Part5
48I(1)(a) | 6 | Part6
48I(1)(a) | 6A | Part6A
48I(1)(a) | 6B | Part6B
48I(1)(b) | 9 | Part9
48I(1)(b) | 48B(1) | 48B(1)
48I(2) | (1) | 48I(1)
48I(2) | 3 | Part3
48I(2) | 4 | Part4
48I(2) | 5 | Part5
48I(2) | 6 | Part6
48I(2) | 6A | Part6A
48I(2) | 6B | Part6B
48I(2)(c) | 48H(2) | 48H(2)
48J(1) | (2) | 48J(2)
48J(1)(a) | 3 | Part3
48J(1)(a) | 4 | Part4
48J(1)(a) | 5 | Part5
48J(1)(a) | 6 | Part6
48J(1)(a) | 6A | Part6A
48J(1)(a) | 6B | Part6B
48J(1)(b)(i) | 9 | Part9
48J(1)(b)(ii) | 48B(1) | 48B(1)
48J(2) | (1) | 48J(1)
48J(3) | (1)(a) | 48J(1)(a)
48J(4) | (1)(b) | 48J(1)(b)
48J(5) | (3) | 48J(3)
48J(5) | (4) | 48J(4)
48J(6) | (1) | 48J(1)
48J(6)(g) | 48I | 48I
48J(6)(g) | 48L(4) | 48L(4)
48K(1) | 48I | 48I
48K(1) | 48J(1) | 48J(1)
48K(1)(a) | 48I | 48I
48K(1)(a) | 48J(1) | 48J(1)
48K(1)(b) | 48I | 48I
48K(1)(d) | (2) | 48K(2)
48K(1)(d) | (3) | 48K(3)
48K(2) | 48J(1) | 48J(1)
48K(4) | 48I | 48I
48K(4) | 48J(1) | 48J(1)
48K(4)(a) | (1) | 48K(1)
48K(4)(b) | (1)(d) | 48K(1)(d)
48K(4)(b) | (3) | 48K(3)
48K(5) | (1) | 48K(1)
48K(6) | 48I | 48I
48K(6) | 48J(1) | 48J(1)
48K(7) | 48I | 48I
48K(7) | 48J(1) | 48J(1)
48K(7) | (6)(a) | 48K(6)(a)
48K(8) | 48J(1) | 48J(1)
48K(9) | 48J(1) | 48J(1)
48K(10)(a) | 48J(1) | 48J(1)
48K(10)(b) | 48J(1) | 48J(1)
48L(1) | 48I | 48I
48L(1) | 48J(1) | 48J(1)
48L(1) | 50(1) | 50(1)
48L(1)(a) | 3 | Part3
48L(1)(a) | 4 | Part4
48L(1)(a) | 5 | Part5
48L(1)(a) | 6 | Part6
48L(1)(a) | 6A | Part6A
48L(1)(a) | 6B | Part6B
48L(1)(b) | 9 | Part9
48L(1)(b) | 48B(1) | 48B(1)
48L(3) | (4) | 48L(4)
48L(3)(b) | (2) | 48L(2)
48L(4)(b) | 48K(1) | 48K(1)
48L(4)(b) | (3) | 48K(3)
48L(4)(b) | (4) | 48K(4)
48L(4)(b) | (5) | 48K(5)
48L(4)(b) | (6) | 48K(6)
48L(4)(b) | (7) | 48K(7)
48L(4)(b) | (a) | 48L(4)(a)
48L(4)(b) | 48I | 48I
48L(5) | (2)(c) | 48L(2)(c)
48M(1) | (2) | 48M(2)
48M(2) | (1) | 48M(1)
48M(2)(a) | 48H(2) | 48H(2)
48M(2)(a) | 48I | 48I
48M(2)(a) | 48L(4) | 48L(4)
48M(2)(b)(i) | 48J(1) | 48J(1)
48M(2)(b)(ii) | 48K(10) | 48K(10)
48M(3) | (1) | 48M(1)
48M(4) | (3) | 48M(3)
48M(5) | (3) | 48M(3)
48M(5) | (2)(b) | 48M(2)(b)
48N(1)(a) | 48G(2) | 48G(2)
48N(1)(a) | 48I(1) | 48I(1)
48N(1)(a) | (2) | 48I(2)
48N(1)(a) | 48L(4) | 48L(4)
48N(1)(b) | 48H(2) | 48H(2)
48N(2) | 48J(1) | 48J(1)
48N(3) | (2) | 48N(2)
48N(4)(a) | (5) | 48N(5)
48N(5) | (4)(a) | 48N(4)(a)
48N(7) | (6)(b) | 48N(6)(b)
48O(1)(a) | 4 | Part4
48O(1)(a) | 5 | Part5
48O(1)(a) | 6 | Part6
48O(1)(a) | 6A | Part6A
48O(1)(a) | 6B | Part6B
48O(1)(b) | 3 | Part9Div3
48O(1)(b) | 9 | Part9
48O(1)(b) | 48B(1) | 48B(1)
48O(2) | (1) | 48O(1)
48O(2) | (1) | 48O(1)
48O(3) | (1) | 48O(1)
48P(4) | 48Q | 48Q
48P(5) | Seventh | Sch7
48Q(1)(a) | 48G(2) | 48G(2)
48Q(1)(a) | 48I(1) | 48I(1)
48Q(1)(a) | (2) | 48I(2)
48Q(1)(a) | 48L(4) | 48L(4)
48Q(1)(b) | 48H(2) | 48H(2)
48Q(1)(c) | 48N(6)(b) | 48N(6)(b)
48Q(2) | 48J(1) | 48J(1)
48Q(3) | 48N | 48N
48Q(4) | (2) | 48Q(2)
48Q(6) | 48N | 48N
50(1) | 48L(1) | 48L(1)
50(2) | Ninth | Sch9
50(3)(a) | 48G(2) | 48G(2)
50(3)(ca) | 48L(1) | 48L(1)
50(3A) | (3)(ca) | 50(3)(ca)
50(3A) | 48L(1) | 48L(1)
51(1)(a) | 21(1) | 21(1)
51(1)(b) | 22(1) | 22(1)
51(1)(c) | (1A) | 51(1A)
51(1)(c) | 26H(1) | 26H(1)
51(1A) | (1)(c) | 51(1)(c)
51(1A) | 26H(1) | 26H(1)
51(2) | (1) | 51(1)
51(3)(a) | 21 | 21
51(3)(a) | 22 | 22
51(4) | (3)(a) | 51(3)(a)
51(5) | (3)(b) | 51(3)(b)
51(5) | (c) | 51(3)(c)
51(6) | (3)(ba) | 51(3)(ba)
51(6) | (bb) | 51(3)(bb)
52(3) | (2) | 52(2)
52(5) | (2) | 52(2)
52A(3) | (2) | 52A(2)
52A(5) | (2) | 52A(2)
55(1) | 9 | Part9
55(2) | 9 | Part9
57(1) | 8(1) | 8(1)
58(2) | (1) | 58(1)
59(1) | (5) | 59(5)
59(1)(a) | 21 | 21
59(1)(b) | 21 | 21
59(1)(c) | (3) | 59(3)
59(2) | (1) | 59(1)
59(4) | (3) | 59(3)
59(5) | (1) | 59(1)
59(5) | (1) | 59(1)
59(5)(d) | 58(1)(a) | 58(1)(a)
59(5)(d) | (b) | 58(1)(b)
59(5)(d) | (c) | 58(1)(c)
59(5)(e) | 10 | 10
59(5)(e) | (6) | 59(6)
59(6) | (5)(e) | 59(5)(e)
64(1) | Ninth | Sch9
65(2) | (1) | 65(1)
65(2)(b) | 21 | 21
65(2)(b) | 22 | 22
65(2)(e) | 48H | 48H
65(2)(f) | 48N | 48N
65(2)(m) | 40(2) | 40(2)
66 | 48O | 48O
66 | 48R | 48R
67(5) | 8 | Part8
68(2) | 67(9) | 67(9)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
Sch1 | Twelfth | Sch12 | not started
4(1) | 6B | Part6B | not started
4(2) | 6B | Part6B | not started
4(6)(a) | 6B | Part6B | not started
4(6)(b) | 6B | Part6B | not started
48H(1)(c) | 26H | 26H | not started
48H(1)(e) | 26H | 26H | not started
48I(1)(a) | 6B | Part6B | not started
48I(2) | 6B | Part6B | not started
48J(1)(a) | 6B | Part6B | not started
48L(1)(a) | 6B | Part6B | not started
48O(1)(a) | 6B | Part6B | not started
51(1)(c) | 26H(1) | 26H(1) | not started
51(1A) | 26H(1) | 26H(1) | not started"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Broadcasting Act 1994. -/
noncomputable def toBroadcastingAct : Tree Ref := refs% "
Sch1:6 | 2(1) | 2(1)
Sch1:6(b) | 8 | 8"

theorem toBroadcastingAct_checked : Checked provisions BroadcastingAct.provisions toBroadcastingAct .nil :=
  checked BroadcastingAct.sorted (by decide +kernel)

/-- To Newspaper and Printing Presses Act 1974. -/
noncomputable def toNewspaperAndPrintingPressesAct : Tree Ref := refs% "
Sch1:6(a)(ii) | 3 | Part3
Sch1:6(a)(ii) | 2(1) | 2(1)
Sch1:6(b) | 2(1) | 2(1)"

theorem toNewspaperAndPrintingPressesAct_checked : Checked provisions NewspaperAndPrintingPressesAct.provisions toNewspaperAndPrintingPressesAct .nil :=
  checked NewspaperAndPrintingPressesAct.sorted (by decide +kernel)

/-- To Business Trusts Act 2004. -/
noncomputable def toBusinessTrustsAct : Tree Ref := refs% "
Sch1:3(b)(ii) | 2 | 2"

theorem toBusinessTrustsAct_checked : Checked provisions BusinessTrustsAct.provisions toBusinessTrustsAct .nil :=
  checked BusinessTrustsAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
Sch1:3(b)(ii) | 4(1) | 4(1)
Sch1:2 | 4(1) | 4(1)
Sch2:1(4) | 4(1) | 4(1)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Info-Communications Media Development Authority Act 2016. -/
noncomputable def toInfoCommunicationsMediaDevelopmentAuthorityAct : Tree Ref := refs% "
2(1) | 38 | 38
2(1) | 3 | 3
2(1) | 40(2) | 40(2)
8(2) | 38 | 38"

theorem toInfoCommunicationsMediaDevelopmentAuthorityAct_checked : Checked provisions InfoCommunicationsMediaDevelopmentAuthorityAct.provisions toInfoCommunicationsMediaDevelopmentAuthorityAct .nil :=
  checked InfoCommunicationsMediaDevelopmentAuthorityAct.sorted (by decide +kernel)

/-- To Consumer Protection (Fair Trading) Act 2003. -/
noncomputable def toConsumerProtectionFairTradingAct : Tree Ref := refs% "
36(1) | 2 | 2"

theorem toConsumerProtectionFairTradingAct_checked : Checked provisions ConsumerProtectionFairTradingAct.provisions toConsumerProtectionFairTradingAct .nil :=
  checked ConsumerProtectionFairTradingAct.sorted (by decide +kernel)

/-- To Monetary Authority of Singapore Act 1970. -/
noncomputable def toMonetaryAuthorityOfSingaporeAct : Tree Ref := refs% "
48C(1)(b) | 3 | 3
48D(4)(d) | 14A(1) | 14A(1)
48D(4)(d) | 14C(1) | 14C(1)
48E(4)(c) | 14A(1) | 14A(1)
48E(4)(c) | 14C(1) | 14C(1)
48F(4)(c) | 14C(1) | 14C(1)"

theorem toMonetaryAuthorityOfSingaporeAct_checked : Checked provisions MonetaryAuthorityOfSingaporeAct.provisions toMonetaryAuthorityOfSingaporeAct .nil :=
  checked MonetaryAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
48C(1)(b) | 7(7) | 7(7)
48C(1)(b) | 2(1) | 2(1)
48D(4)(c) | 7(1) | 7(1)
48D(4)(c) | 8(1) | 8(1)
48E(4)(b) | 7(1) | 7(1)
48E(4)(b) | 8(1) | 8(1)
48F(4)(b) | 8(1) | 8(1)"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
52(4)(a) | 5 | Chap5
52(4)(a) | 5A | Chap5A
52A(4)(a) | 5 | Chap5
52A(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
52(7) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
57(1)(b) | 20 | 20"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
67(8) | 16 | 16"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch7:7(a) | 34 | earlierVersion
17(2)(a)(ii) | 17(3) | earlierVersion
17(2)(b)(ii) | 17(1) | earlierVersion
36(1)(a) | regulation 12A | subsidiary
67(9) | 5(1) | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨1234, 568, 14, 5, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toBroadcastingAct.size + toNewspaperAndPrintingPressesAct.size + toBusinessTrustsAct.size + toCompaniesAct.size + toInfoCommunicationsMediaDevelopmentAuthorityAct.size + toConsumerProtectionFairTradingAct.size + toMonetaryAuthorityOfSingaporeAct.size + toPublicSectorGovernanceAct.size + toPenalCode.size + toLimitedLiabilityPartnershipsAct.size + toFinancialProcedureAct.size + toInterpretationAct.size, ownMissing.size, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toBroadcastingAct_checked
#print axioms toNewspaperAndPrintingPressesAct_checked
#print axioms toBusinessTrustsAct_checked
#print axioms toCompaniesAct_checked
#print axioms toInfoCommunicationsMediaDevelopmentAuthorityAct_checked
#print axioms toConsumerProtectionFairTradingAct_checked
#print axioms toMonetaryAuthorityOfSingaporeAct_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toPenalCode_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toFinancialProcedureAct_checked
#print axioms toInterpretationAct_checked

end Law.PersonalDataProtectionAct
