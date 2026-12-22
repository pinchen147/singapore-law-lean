import Law
import Tables.EnvironmentalPublicHealthAct
import Tables.NationalEnvironmentAgencyAct
import Tables.EmploymentAct
import Tables.BuildingMaintenanceAndStrataManagementAct
import Tables.SaleOfFoodAct
import Tables.InfectiousDiseasesAct
import Tables.PropertyTaxAct
import Tables.ParksAndTreesAct
import Tables.RoadTrafficAct
import Tables.CriminalProcedureCode
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.CompaniesAct
import Tables.PublicUtilitiesAct
import Tables.IndustrialRelationsAct
import Tables.GovernmentProceedingsAct
import Tables.LimitedLiabilityPartnershipsAct
/-! Environmental Public Health Act 1987. 2020 Revised Edition. 564 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.EnvironmentalPublicHealthAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 32 | 32
Sch1 | 109 | 109
Sch3 | 109 | 109
Sch3 | 111(1) | 111(1)
Sch4 | 4(2) | 4(2)
Sch4 | 109 | 109
Sch4:(1)(a) | 21 | 21
Sch4:(2) | 17 | 17
Sch4:(5)(a) | 21 | 21
Sch4:(5)(a) | 17 | 17
Sch4:(6)(a) | 21 | 21
Sch4:(6)(a) | 42 | 42
Sch4:(6)(b) | 86 | 86
Sch4:(6)(b) | 17 | 17
Sch4:(6)(b) | 18 | 18
Sch4:(6)(b) | 19 | 19
Sch4:(6)(b) | 4 | Part4
Sch4:(6)(c) | 88 | 88
2 | 3(2) | 3(2)
2 | 4(2) | 4(2)
2(b) | 80G(1) | 80G(1)
2(b) | 99A(1) | 99A(1)
2(e) | 3(1) | 3(1)
2(e) | 62B | 62B
2(d) | 31(3) | 31(3)
2(d) | 80H(2)(a) | 80H(2)(a)
2(d) | 6 | Part6
2(d) | 62A | 62A
2(d) | 99A(1) | 99A(1)
2(b) | 31 | 31
2(b) | 23 | 23
4(2) | Fourth | Sch4
5(2) | (1) | 5(1)
6(3) | (1) | 6(1)
6(3) | (2) | 6(2)
8(2) | (1) | 8(1)
9(2) | (1) | 9(1)
10(1)(b) | (a) | 10(1)(a)
10(2) | (1) | 10(1)
12(2) | (1) | 12(1)
15(b) | (a) | 15(a)
16(2) | (1) | 16(1)
16(2) | 3A | Part3A
17(3) | (1) | 17(1)
17(3) | (2) | 17(2)
17(6) | (4) | 17(4)
17(6) | (5) | 17(5)
17(7) | (4) | 17(4)
17(7) | (5) | 17(5)
19(3) | (1) | 19(1)
19(4) | (3)(b) | 19(3)(b)
19(5) | (3)(b) | 19(3)(b)
20(3) | (2) | 20(2)
20(4) | (2) | 20(2)
20(5) | 23(1) | 23(1)
20(6) | (5) | 20(5)
20(6) | (1) | 20(1)
20(7) | (6) | 20(6)
20(7) | (1) | 20(1)
20(8) | (1) | 20(1)
20(8)(a) | (5) | 20(5)
20(9) | (8) | 20(8)
20(10) | (9) | 20(9)
20(10)(a) | (1) | 20(1)
20(11) | (5) | 20(5)
21(1) | 17 | 17
21(1) | 18 | 18
21(1) | 19 | 19
21(1) | 20 | 20
21(1)(a) | 20(1) | 20(1)
21(1)(b) | 17(1)(h) | 17(1)(h)
21(2) | (1) | 21(1)
21(2) | 108 | 108
21(4) | (2) | 21(2)
21(5) | (1) | 21(1)
21(6) | (2) | 21(2)
21(7) | (6) | 21(6)
21(7)(a) | (1) | 21(1)
21(8) | (1) | 21(1)
21(8) | 89 | 89
21(8) | 89 | 89
21A(1) | 17 | 17
21A(1) | 19 | 19
21A(1) | 21B | 21B
21A(3) | (2) | 21A(2)
21A(5)(a) | 21B | 21B
21A(5)(b) | 21C | 21C
21A(5)(c) | 21D | 21D
21A(6) | (2) | 21A(2)
21C(1) | 21B | 21B
21C(2) | 21B | 21B
21D(1)(a) | 21A(2) | 21A(2)
21D(1)(b) | 21B(2) | 21B(2)
21E | 21 | 21
21E | 21A | 21A
21E | 21B | 21B
21E | 21C | 21C
21E | 21D | 21D
21E | 21A | 21A
21E | 17 | 17
21E | 19 | 19
23(4) | 99(9) | 99(9)
23(5) | 99(1) | 99(1)
23(8) | (1) | 23(1)
23(9) | (1) | 23(1)
24(1) | 23(1) | 23(1)
24(2) | (1) | 24(1)
26(2) | (1) | 26(1)
29(2) | (1) | 29(1)
29(3) | (1) | 29(1)
29(4) | (1) | 29(1)
29(5) | (1) | 29(1)
30A(2) | (1) | 30A(1)
31(5) | 99(9) | 99(9)
31(6) | 99(1) | 99(1)
31(8) | (1) | 31(1)
31A(1) | (2) | 31A(2)
31A(2) | (1) | 31A(1)
31A(3) | (1) | 31A(1)
31A(4) | (1) | 31A(1)
31A(5) | (1) | 31A(1)
31B(1) | 31A | 31A
31B(1)(a) | (2) | 31B(2)
31B(2) | (1)(a) | 31B(1)(a)
31B(3) | 31A | 31A
31C(1) | 31A(1)(a) | 31A(1)(a)
31C(2) | 31A(1)(c) | 31A(1)(c)
31E(b) | 31G(1) | 31G(1)
31E(b) | 31J | 31J
31E(b) | (a) | 31E(a)
31G(2) | (1) | 31G(1)
31G(3) | (1) | 31G(1)
31G(4) | (3) | 31G(3)
31G(5) | (4) | 31G(4)
31H(1)(a) | 31G | 31G
31H(1)(b) | 31G | 31G
31H(2) | (1)(b) | 31H(1)(b)
31I(1) | 31G(1) | 31G(1)
31I(1) | 31H | 31H
31I(2) | (1) | 31I(1)
31I(2)(a) | 31H | 31H
31I(3) | (2)(b) | 31I(2)(b)
31I(4) | (2)(b) | 31I(2)(b)
31I(4) | (1) | 31I(1)
31J(2) | 99 | 99
31J(3) | (1) | 31J(1)
31K(1)(b) | (a) | 31K(1)(a)
31K(2) | (1) | 31K(1)
31K(3)(a) | (1) | 31K(1)
31K(3)(b) | (1) | 31K(1)
31K(4) | (1) | 31K(1)
31K(6) | (1) | 31K(1)
31L(2) | (1) | 31L(1)
31L(3) | (2) | 31L(2)
31M(2) | (1) | 31M(1)
31M(3) | (1) | 31M(1)
31M(4) | (1) | 31M(1)
31N(2) | (1) | 31N(1)
31N(3) | (2)(a) | 31N(2)(a)
31N(4) | (2) | 31N(2)
31N(5) | (1) | 31N(1)
31O(1) | 31M | 31M
31O(2) | 31N | 31N
31Q(2) | (1) | 31Q(1)
31Q(3) | (1) | 31Q(1)
31Q(3) | 103A | 103A
31Q(4) | (3) | 31Q(3)
31Q(5) | (3) | 31Q(3)
31Q(6) | (5) | 31Q(5)
31Q(6) | (3) | 31Q(3)
31Q(7) | (6) | 31Q(6)
31R(2) | (1) | 31R(1)
31U | 31 | 31
31V | 31A | 31A
31V | 31D | 31D
31W(1) | 9 | Part9
31W(2) | 9 | Part9
31W(3) | (2) | 31W(2)
31W(4) | (3) | 31W(3)
31W(5) | (2) | 31W(2)
31W(6) | (2)(d) | 31W(2)(d)
32(1) | First | Sch1
32(2) | (1) | 32(1)
32(3) | (2) | 32(2)
37(6)(c) | (1) | 37(1)
37(6)(c) | (2) | 37(2)
37(6)(c) | (3) | 37(3)
37(6)(d) | (5) | 37(5)
38(2) | (1) | 38(1)
39(3) | (1) | 39(1)
40(9) | (4) | 40(4)
41A(1) | 32(1) | 32(1)
41A(1) | 33 | 33
41A(1) | 34(1) | 34(1)
41A(1) | 35 | 35
41A(1) | 36 | 36
41A(1) | 37(5) | 37(5)
41A(1) | 38(1) | 38(1)
41A(1) | 39(1) | 39(1)
41A(1) | (2) | 39(2)
41A(1) | 40(1) | 40(1)
41A(1) | (9) | 40(9)
41A(1) | 41(1) | 41(1)
41A(1)(a) | 33 | 33
41A(1)(a) | 34(1) | 34(1)
41A(1)(a) | 37(5) | 37(5)
41A(1)(a) | 39(2) | 39(2)
41A(1)(a) | 41(1) | 41(1)
41A(1)(b) | 32(1) | 32(1)
41A(1)(b) | 35 | 35
41A(1)(b) | 36 | 36
41A(1)(b) | 38(1) | 38(1)
41A(1)(b) | 39(1) | 39(1)
41A(1)(b) | 40(1) | 40(1)
41A(2) | (1) | 41A(1)
41A(2) | (1) | 41A(1)
41A(2) | 32(1) | 32(1)
41A(2) | 33 | 33
41A(2) | 34(1) | 34(1)
41A(2) | 35 | 35
41A(2) | 36 | 36
41A(2) | 37(5) | 37(5)
41A(2) | 38(1) | 38(1)
41A(2) | 39(1) | 39(1)
41A(2) | (2) | 39(2)
41A(2) | 40(1) | 40(1)
41A(2) | (9) | 40(9)
41A(2) | 41(1) | 41(1)
42(2) | (1) | 42(1)
42(2) | (1) | 42(1)
42(2) | 108 | 108
42(4) | (2) | 42(2)
42(5) | (1) | 42(1)
42(6) | (2) | 42(2)
42(7) | (6) | 42(6)
42(7)(a) | (1) | 42(1)
42(9) | (8) | 42(8)
42(10) | (9) | 42(9)
42(11) | (8) | 42(8)
42(14) | 41A(1) | 41A(1)
42(14) | (8) | 42(8)
42(15) | (8) | 42(8)
42(17) | 41A(1) | 41A(1)
42(17) | (9) | 42(9)
42(18)(a) | 41A(1) | 41A(1)
42(18)(a) | (9) | 42(9)
42A(2) | (1) | 42A(1)
45(3) | (2) | 45(2)
45(10) | (9) | 45(9)
45(11) | (1) | 45(1)
46(1) | 45(7) | 45(7)
46(2) | (1) | 46(1)
46(3) | 93 | 93
48(3) | (2) | 48(2)
49(3) | (1) | 49(1)
49(6) | (4) | 49(4)
54(2) | (1) | 54(1)
57(3) | 89 | 89
58(4) | 89 | 89
58(4) | 92 | 92
59(2) | (1) | 59(1)
60(2) | (1)(a) | 60(1)(a)
60(2) | (b) | 60(1)(b)
60(2) | (c) | 60(1)(c)
61A(3)(b)(ii) | 111 | 111
61A(4) | (3) | 61A(3)
61A(5) | (1) | 61A(1)
61B(1)(a) | 61A(2)(a) | 61A(2)(a)
61B(1)(b) | 61A(2)(b) | 61A(2)(b)
61B(1)(c) | 61A(3) | 61A(3)
61B(2)(c) | 61A(2) | 61A(2)
61B(2)(c) | (3) | 61A(3)
61B(5) | (1) | 61B(1)
61B(5) | 61A(3) | 61A(3)
62(3) | (2) | 62(2)
62(4) | (1) | 62(1)
62A(2)(b)(iv) | (ii) | 62A(2)(b)(ii)
62A(4) | (3) | 62A(3)
62A(5) | (3)(a) | 62A(3)(a)
62A(5) | (b) | 62A(3)(b)
62B(1) | 111 | 111
62B(2) | 111 | 111
62B(2)(a) | (1)(d) | 62B(1)(d)
62B(2)(a) | 62A(4) | 62A(4)
62B(2)(c) | (1)(g) | 62B(1)(g)
62B(3) | (2)(a) | 62B(2)(a)
62B(3) | (b) | 62B(2)(b)
62B(3) | (c) | 62B(2)(c)
62C(2) | (1) | 62C(1)
62C(3) | (1) | 62C(1)
62C(4) | (3)(a) | 62C(3)(a)
62C(5) | (1) | 62C(1)
62C(5) | (4) | 62C(4)
62C(6) | (1) | 62C(1)
62C(7) | (6) | 62C(6)
62C(7) | (1) | 62C(1)
62C(7)(b) | (a) | 62C(7)(a)
62C(8) | (1) | 62C(1)
62C(8) | (4) | 62C(4)
62C(8) | (4) | 62C(4)
62D(1) | 3(2) | 3(2)
62D(1)(a) | 62A | 62A
62D(1)(a) | 62B | 62B
62D(1)(b) | 62C(1) | 62C(1)
62D(2) | 3(2) | 3(2)
62D(2)(a) | 62A | 62A
62D(2)(a) | 62B | 62B
62D(3) | (2) | 62D(2)
62D(3)(b) | 3(2) | 3(2)
62D(4) | 3(2) | 3(2)
62D(4) | (2) | 62D(2)
62D(5) | (2) | 62D(2)
62D(6) | (5) | 62D(5)
62D(6) | (2) | 62D(2)
62E | 60 | 60
62E | 62D | 62D
63(2) | (1) | 63(1)
64(1) | (2) | 64(2)
64(1)(b)(ii) | 111 | 111
64(2) | (1) | 64(1)
64(4)(a) | (1)(a)(i) | 64(1)(a)(i)
64(4)(b) | (1)(a)(ii) | 64(1)(a)(ii)
64(4)(c) | (1)(b) | 64(1)(b)
64(6) | (1) | 64(1)
65(1) | 3(2) | 3(2)
65(2) | 3(2) | 3(2)
65(3) | (2) | 65(2)
65(3)(b) | 3(2) | 3(2)
65(4) | 3(2) | 3(2)
65(4) | (2) | 65(2)
65(5) | (2) | 65(2)
65(6) | (5) | 65(5)
65(6) | (2) | 65(2)
66A(3) | (2)(a) | 66A(2)(a)
66A(4)(b)(ii) | 111 | 111
66A(5) | (4) | 66A(4)
66A(7) | (1) | 66A(1)
66B(1) | (2) | 66B(2)
66B(1)(b)(ii) | 111 | 111
66B(2) | (1) | 66B(1)
66B(4)(a) | (1)(a)(i) | 66B(1)(a)(i)
66B(4)(b) | (1)(a)(ii) | 66B(1)(a)(ii)
66B(4)(c) | (1)(b) | 66B(1)(b)
66B(6) | (1) | 66B(1)
66C(1) | 3(2) | 3(2)
66C(2) | 3(2) | 3(2)
66C(3) | (2) | 66C(2)
66C(3)(b) | 3(2) | 3(2)
66C(4) | 3(2) | 3(2)
66C(4) | (2) | 66C(2)
66C(5) | (2) | 66C(2)
66C(6) | (5) | 66C(5)
66C(6) | (2) | 66C(2)
72(1) | 67 | 67
72(2) | (1) | 72(1)
73(3) | 67 | 67
76(1)(a) | 73 | 73
78 | 31W(2) | 31W(2)
79(2) | (1) | 79(1)
79(3) | (2)(b) | 79(2)(b)
79(5) | (1) | 79(1)
79(5) | (4) | 79(4)
79(6) | (1) | 79(1)
79(6) | (4) | 79(4)
79(6) | (5) | 79(5)
80(2) | (1) | 80(1)
80A(2) | (1) | 80A(1)
80C(1) | 99 | 99
80C(2) | 103 | 103
80D(2) | (1) | 80D(1)
80D(3)(c) | (a) | 80D(3)(a)
80D(3)(c) | (b) | 80D(3)(b)
80E(1)(b) | 80D | 80D
80E(2) | (1) | 80E(1)
80E(2) | 80D | 80D
80F(1)(b)(ii) | 80G(5) | 80G(5)
80G(4)(b)(ii) | (i) | 80G(4)(b)(i)
80G(4)(c) | (5) | 80G(5)
80G(5)(b) | (a) | 80G(5)(a)
80G(5)(c) | (a) | 80G(5)(a)
80G(5)(c) | 80H(2)(a) | 80H(2)(a)
80G(5)(d) | 80H(2)(b) | 80H(2)(b)
80G(6) | (4) | 80G(4)
80G(8) | (4)(b)(ii) | 80G(4)(b)(ii)
80H(1)(d)(i) | (2) | 80H(2)
80H(1)(d)(ii) | (2) | 80H(2)
80H(1)(d)(iii) | 80G(5) | 80G(5)
80H(1)(f) | 80G(4)(b)(ii) | 80G(4)(b)(ii)
80H(1)(f) | 80G(4)(b)(ii) | 80G(4)(b)(ii)
80H(2)(a) | (1)(d)(i) | 80H(1)(d)(i)
80H(2)(b) | (1)(d)(ii) | 80H(1)(d)(ii)
80H(3) | (2) | 80H(2)
80H(4) | (2) | 80H(2)
80H(5) | (2) | 80H(2)
80H(7) | (2) | 80H(2)
80H(7) | (1)(d)(ii) | 80H(1)(d)(ii)
80H(8) | (1) | 80H(1)
80H(9) | (11) | 80H(11)
80H(9) | (1) | 80H(1)
80H(10) | (11) | 80H(11)
80H(10) | (9) | 80H(9)
80H(10) | (1) | 80H(1)
80H(11) | (9) | 80H(9)
80H(11) | (10) | 80H(10)
80H(12) | (11)(b) | 80H(11)(b)
80H(12) | (11) | 80H(11)
80H(13) | (1)(f) | 80H(1)(f)
80H(13) | 80G(8) | 80G(8)
80I(1)(c) | 80J | 80J
80I(2) | 80F | 80F
80I(2) | 80G | 80G
80I(2) | 80H | 80H
80J(1) | (3) | 80J(3)
80J(1) | (4) | 80J(4)
80J(1)(c) | 80G(4)(a) | 80G(4)(a)
80J(1)(f) | 80G(5) | 80G(5)
80J(1)(k) | 80H(8) | 80H(8)
80J(2) | (3) | 80J(3)
80J(2) | (1) | 80J(1)
80J(3) | (1) | 80J(1)
80J(3) | (2) | 80J(2)
80J(4) | (1) | 80J(1)
80J(4) | (2) | 80J(2)
80J(4) | 80H(1)(d) | 80H(1)(d)
80J(5) | (1) | 80J(1)
80J(5) | (2) | 80J(2)
80J(6) | (7) | 80J(7)
80J(6) | (8) | 80J(8)
80J(6) | (1) | 80J(1)
80J(6) | (2) | 80J(2)
80J(6) | (5) | 80J(5)
80J(7) | (5) | 80J(5)
80J(8) | (7) | 80J(7)
80J(8) | (1) | 80J(1)
80J(8) | (2) | 80J(2)
80J(10) | (9) | 80J(9)
80K(1) | 80J | 80J
80K(1) | 80H(10) | 80H(10)
80K(1) | 80J | 80J
80K(2) | (1) | 80K(1)
80K(2) | 80H(1)(d) | 80H(1)(d)
80K(3) | (1) | 80K(1)
80L(b) | 80F | 80F
80M(1) | (2) | 80M(2)
80M(1) | 3(2) | 3(2)
80M(2) | 3(2) | 3(2)
80M(2) | (1) | 80M(1)
80M(3) | (1) | 80M(1)
80M(3)(a) | (1)(a) | 80M(1)(a)
80M(3)(a) | (1)(b) | 80M(1)(b)
80M(3)(b) | (1)(b) | 80M(1)(b)
81(2) | (1) | 81(1)
81(3) | (1) | 81(1)
81(3) | (1) | 81(1)
82(2) | (1) | 82(1)
82(2) | 31W | 31W
82(3) | (2) | 82(2)
82(3) | 31W | 31W
83(2) | (1) | 83(1)
84A(1) | 4 | Part4
84A(1) | 9 | Part9
84A(2)(c) | 4 | Part4
84A(2)(c) | 9 | Part9
84A(4) | (2) | 84A(2)
84A(5) | 4 | Part4
84A(5) | 9 | Part9
85(3) | (1) | 85(1)
85(3) | 89 | 89
87(1) | 31W | 31W
87(2) | (1)(a) | 87(1)(a)
87(4) | (1)(b) | 87(1)(b)
87(4) | 31W | 31W
87(5) | 31W | 31W
87(5)(c) | (a) | 87(5)(a)
87(5)(c) | (b) | 87(5)(b)
88A(a) | 31W | 31W
91(1) | (2) | 91(2)
91(1) | 31N | 31N
91(1) | 42A | 42A
91(1) | 80A | 80A
91(2) | 111 | 111
91(3) | 104 | 104
91(3) | 80K | 80K
91(3) | 99 | 99
92(2) | (1) | 92(1)
93(2) | 92 | 92
96(2) | (1) | 96(1)
97(2) | 92 | 92
99(3) | (2) | 99(2)
99(13) | (14) | 99(14)
99(15)(d) | (a) | 99(15)(a)
99(15)(d) | (c) | 99(15)(c)
99(15)(d) | (a) | 99(15)(a)
99(16)(b) | (13) | 99(13)
99(18) | 4 | Part4
99(18) | 9 | Part9
99(18)(e) | 4 | Part4
99(18)(e) | 9 | Part9
99(19) | 9A | Part9A
99A(3) | (1) | 99A(1)
99A(4) | (3) | 99A(3)
99A(6) | (4) | 99A(4)
99A(6) | (7) | 99A(7)
103A(2) | (1) | 103A(1)
108A | 82 | 82
108A | 85(3) | 85(3)
108A | (4) | 85(4)
108A | 93(1) | 93(1)
108A | 94(1) | 94(1)
108A | (2) | 94(2)
108A | 96 | 96
108A | 97 | 97
108A | 100 | 100
108A | 101 | 101
108A | 107 | 107
108A | 108 | 108
108A | 4 | Part4
108A | 9 | Part9
108A(c) | 31W | 31W
108A(d) | 4 | Part4
108A(d) | 9 | Part9
110(1) | 4 | Part4
110(1) | 9 | Part9
110(2) | 4 | Part4
110(2) | 9 | Part9
111(1) | Third | Sch3
111(4) | 42A | 42A
111(4) | 80A | 80A"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To National Environment Agency Act 2002. -/
noncomputable def toNationalEnvironmentAgencyAct : Tree Ref := refs% "
2 | 16A(1) | 16A(1)"

theorem toNationalEnvironmentAgencyAct_checked : Checked provisions NationalEnvironmentAgencyAct.provisions toNationalEnvironmentAgencyAct .nil :=
  checked NationalEnvironmentAgencyAct.sorted (by decide +kernel)

/-- To Employment Act 1968. -/
noncomputable def toEmploymentAct : Tree Ref := refs% "
2(b) | 3(1) | 3(1)
80J(1)(h) | 3 | Part3
80J(1)(h) | 3 | Part3"

theorem toEmploymentAct_checked : Checked provisions EmploymentAct.provisions toEmploymentAct .nil :=
  checked EmploymentAct.sorted (by decide +kernel)

/-- To Building Maintenance and Strata Management Act 2004. -/
noncomputable def toBuildingMaintenanceAndStrataManagementAct : Tree Ref := refs% "
2(b) | 2(1) | 2(1)
2(b) | 2(1) | 2(1)"

theorem toBuildingMaintenanceAndStrataManagementAct_checked : Checked provisions BuildingMaintenanceAndStrataManagementAct.provisions toBuildingMaintenanceAndStrataManagementAct .nil :=
  checked BuildingMaintenanceAndStrataManagementAct.sorted (by decide +kernel)

/-- To Sale of Food Act 1973. -/
noncomputable def toSaleOfFoodAct : Tree Ref := refs% "
2(e) | 3(1) | 3(1)"

theorem toSaleOfFoodAct_checked : Checked provisions SaleOfFoodAct.provisions toSaleOfFoodAct .nil :=
  checked SaleOfFoodAct.sorted (by decide +kernel)

/-- To Infectious Diseases Act 1976. -/
noncomputable def toInfectiousDiseasesAct : Tree Ref := refs% "
2(a) | First | Sch1
2(a) | Second | Sch2"

theorem toInfectiousDiseasesAct_checked : Checked provisions InfectiousDiseasesAct.provisions toInfectiousDiseasesAct .nil :=
  checked InfectiousDiseasesAct.sorted (by decide +kernel)

/-- To Property Tax Act 1960. -/
noncomputable def toPropertyTaxAct : Tree Ref := refs% "
2(a) | 10 | 10"

theorem toPropertyTaxAct_checked : Checked provisions PropertyTaxAct.provisions toPropertyTaxAct .nil :=
  checked PropertyTaxAct.sorted (by decide +kernel)

/-- To Parks and Trees Act 2005. -/
noncomputable def toParksAndTreesAct : Tree Ref := refs% "
2(d) | 2 | 2"

theorem toParksAndTreesAct_checked : Checked provisions ParksAndTreesAct.provisions toParksAndTreesAct .nil :=
  checked ParksAndTreesAct.sorted (by decide +kernel)

/-- To Road Traffic Act 1961. -/
noncomputable def toRoadTrafficAct : Tree Ref := refs% "
17(1)(h) | 27 | 27"

theorem toRoadTrafficAct_checked : Checked provisions RoadTrafficAct.provisions toRoadTrafficAct .nil :=
  checked RoadTrafficAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
21A(3) | 307(1) | 307(1)"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
31A(6) | 125(2) | 125(2)
31B(3) | 7 | Part7
31D(1)(b) | 7 | Part7
31D(1)(e) | 71 | 71
31D(2)(b) | 71 | 71
80K(4)(b) | 397 | 397"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
31D(1)(e) | 210 | 210
31D(2)(b) | 210 | 210"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Public Utilities Act 2001. -/
noncomputable def toPublicUtilitiesAct : Tree Ref := refs% "
78(g) | 3 | 3"

theorem toPublicUtilitiesAct_checked : Checked provisions PublicUtilitiesAct.provisions toPublicUtilitiesAct .nil :=
  checked PublicUtilitiesAct.sorted (by decide +kernel)

/-- To Industrial Relations Act 1960. -/
noncomputable def toIndustrialRelationsAct : Tree Ref := refs% "
80H(6) | 2 | 2"

theorem toIndustrialRelationsAct_checked : Checked provisions IndustrialRelationsAct.provisions toIndustrialRelationsAct .nil :=
  checked IndustrialRelationsAct.sorted (by decide +kernel)

/-- To Government Proceedings Act 1956. -/
noncomputable def toGovernmentProceedingsAct : Tree Ref := refs% "
80K(4)(b) | 10 | 10"

theorem toGovernmentProceedingsAct_checked : Checked provisions GovernmentProceedingsAct.provisions toGovernmentProceedingsAct .nil :=
  checked GovernmentProceedingsAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
103A(5) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch4:(1)(a) | 86 | subsidiary
Sch4:(1)(a) | 88 | subsidiary
Sch4:(2) | regulation 30 | subsidiary
Sch4:(4) | regulation 15(1) | subsidiary
Sch4:(5)(a) | 86 | notHeld
Sch4:(5)(a) | 88 | notHeld
Sch4:(6)(b) | regulation 30 | subsidiary
Sch4:(6)(b) | regulations 4 | subsidiary
Sch4:(6)(c) | regulation 30 | subsidiary
Sch4:(6)(c) | regulations 4 | subsidiary
41A(2)(b) | 42(1) | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨1304, 553, 0, 11, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toNationalEnvironmentAgencyAct.size + toEmploymentAct.size + toBuildingMaintenanceAndStrataManagementAct.size + toSaleOfFoodAct.size + toInfectiousDiseasesAct.size + toPropertyTaxAct.size + toParksAndTreesAct.size + toRoadTrafficAct.size + toCriminalProcedureCode.size + toInsolvencyRestructuringAndDissolutionAct.size + toCompaniesAct.size + toPublicUtilitiesAct.size + toIndustrialRelationsAct.size + toGovernmentProceedingsAct.size + toLimitedLiabilityPartnershipsAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toNationalEnvironmentAgencyAct_checked
#print axioms toEmploymentAct_checked
#print axioms toBuildingMaintenanceAndStrataManagementAct_checked
#print axioms toSaleOfFoodAct_checked
#print axioms toInfectiousDiseasesAct_checked
#print axioms toPropertyTaxAct_checked
#print axioms toParksAndTreesAct_checked
#print axioms toRoadTrafficAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toCompaniesAct_checked
#print axioms toPublicUtilitiesAct_checked
#print axioms toIndustrialRelationsAct_checked
#print axioms toGovernmentProceedingsAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.EnvironmentalPublicHealthAct
