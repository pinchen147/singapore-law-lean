import Law
import Tables.RoadTrafficAct
import Tables.PoliceForceAct
import Tables.CompaniesAct
import Tables.ActiveMobilityAct
import Tables.LandTransportAuthorityOfSingaporeAct
import Tables.CustomsAct
import Tables.CriminalProcedureCode
import Tables.MotorVehiclesThirdPartyRisksAndCompensationAct
import Tables.ImmigrationAct
import Tables.PenalCode
import Tables.PointToPointPassengerTransportIndustryAct
import Tables.ParkingPlacesAct
/-! Road Traffic Act 1961. 2020 Revised Edition. 1077 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.RoadTrafficAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 19(3) | 19(3)
Sch1 | (4) | 19(4)
Sch1 | (7) | 19(7)
Sch2 | 65A(1) | 65A(1)
Sch2 | 100 | 100
Sch3 | 81(1B) | 81(1B)
Sch3 | 82 | 82
Sch3 | 83(6) | 83(6)
Sch3:1 | 63(4) | 63(4)
Sch3:1 | 65 | 65
Sch3:1 | 73(2) | 73(2)
Sch3:1 | 74(3) | 74(3)
Sch3:1 | 113(6) | 113(6)
Sch3:1 | 120(4) | 120(4)
Sch3:1 | 122 | 122
Sch3:1 | 127(5) | 127(5)
Sch3:2 | 121(6) | 121(6)
Sch3:3 | 131 | 131
Sch3:4 | 131 | 131
Sch3:1 | 11A(3) | 11A(3)
Sch3:1 | (4) | 11A(4)
Sch3:1 | 34E(4) | 34E(4)
Sch3:1 | 122 | 122
Sch3:2 | 120(4) | 120(4)
Sch3:2 | 120(3) | 120(3)
Sch3:3 | 131 | 131
2(1)(a) | 47H(1) | 47H(1)
2(1)(b) | 27(1) | 27(1)
2(1)(c) | 2 | Part2
2(1)(b) | (a) | 2(1)(a)
2(1)(a) | (b) | 2(1)(b)
2(1)(a) | (c) | 2(1)(c)
2(1)(b) | 2 | Part2
2(1)(b) | 3 | Part3
2(1)(b) | 75(1) | 75(1)
2(1)(b) | 82 | 82
2(1)(b) | 112(1) | 112(1)
2(1)(b) | (3) | 112(3)
2(1)(b) | (4) | 112(4)
2(1)(b) | 113(1) | 113(1)
2(1)(b) | (2) | 113(2)
2(1)(b) | 114(1) | 114(1)
2(1)(b) | 116(2) | 116(2)
2(1)(b) | 121(2) | 121(2)
2(1)(b) | 143(3) | 143(3)
2(1)(b) | (11) | 143(11)
2(1)(c) | 131B(7) | 131B(7)
2(1)(c) | 135(2) | 135(2)
2(1)(c) | 140(1) | 140(1)
2(1)(c) | (2) | 140(2)
2(1)(c) | 142 | 142
2(1)(c) | 142A(1) | 142A(1)
2(1)(c) | 6C | 6C
2(1)(a) | 48 | 48
2(1)(b) | 9 | 9
2(1)(b) | 10A | 10A
2(1)(b) | 10A(4)(ha) | 10A(4)(ha)
2(1)(a) | 48 | 48
2(1)(a) | 47G(1) | 47G(1)
2(1)(b) | 142B | 142B
2(2) | 38 | 38
3 | 33 | 33
4(1)(b) | (a) | 4(1)(a)
4(1)(c) | (a) | 4(1)(a)
5(3A) | (2) | 5(2)
5(3A) | (3) | 5(3)
5(7) | (5) | 5(5)
5(7) | (6) | 5(6)
5(7AA) | (7) | 5(7)
5(7AA) | (5) | 5(5)
5(7AA) | (6) | 5(6)
5(7A) | (6) | 5(6)
5(7B) | (7A) | 5(7A)
5(7E) | (7D) | 5(7D)
5(7E) | (7D) | 5(7D)
5(7G) | (7A) | 5(7A)
5(7G) | (7D) | 5(7D)
5(7H) | (7G) | 5(7G)
5(7I) | (6) | 5(6)
5(8) | (6) | 5(6)
5(10) | (5) | 5(5)
5(10) | (6) | 5(6)
5(10) | (7AA) | 5(7AA)
5(10)(b) | (5) | 5(5)
5A(2) | (1) | 5A(1)
5A(3) | (1) | 5A(1)
5B(2) | (1) | 5B(1)
6A(2) | (1) | 6A(1)
6A(3) | (1) | 6A(1)
6A(4) | 6B | 6B
6B(2) | (1) | 6B(1)
6C(1)(a)(i) | 6D | 6D
6C(1)(a)(i) | 6E | 6E
6C(1)(a)(i) | 5 | 5
6C(1)(a)(ii) | 6D | 6D
6C(1)(a)(ii) | 6E | 6E
6C(1)(a)(ii) | 5 | 5
6C(1)(b) | 6D | 6D
6C(4) | (3) | 6C(3)
6D(1) | 6C | 6C
6D(1)(a) | 5 | 5
6D(2) | (1)(a) | 6D(1)(a)
6D(2) | (b) | 6D(1)(b)
6D(3) | 6C | 6C
6D(4) | (3) | 6D(3)
6E(2) | (1) | 6E(1)
10(3) | (1) | 10(1)
10A(3) | (1) | 10A(1)
10B(2) | 19(3)(f) | 19(3)(f)
10B(2) | 34(1)(r) | 34(1)(r)
11(3) | (1)(a) | 11(1)(a)
11(3) | (aa) | 11(1)(aa)
11(4) | (1)(b) | 11(1)(b)
11(7A)(a) | (1)(a) | 11(1)(a)
11(7A)(b) | (1)(b) | 11(1)(b)
11(9A) | (9) | 11(9)
11(10) | (9) | 11(9)
11A(2)(b) | (1) | 11A(1)
11A(3) | (1) | 11A(1)
11A(4)(a) | (1) | 11A(1)
11AA(1) | 11 | 11
11AA(2) | (1) | 11AA(1)
11AA(4) | (3) | 11AA(3)
11AA(5)(a) | 11(1)(a) | 11(1)(a)
11AA(8) | 11(1)(a) | 11(1)(a)
11AA(8A) | 11(1)(a) | 11(1)(a)
11AA(8A) | (8) | 11AA(8)
11AA(9)(a) | (8) | 11AA(8)
11AA(9)(a)(ii) | 11(1)(a) | 11(1)(a)
11AA(9)(b)(ii) | 11(1)(a) | 11(1)(a)
11B(1) | 14 | 14
11B(1) | 33 | 33
11B(1) | 142 | 142
11B(1) | 10A | 10A
11B(2)(a) | (1)(a) | 11B(1)(a)
11B(2)(b) | (1)(b) | 11B(1)(b)
11B(2)(c) | (1)(c) | 11B(1)(c)
11B(2)(d) | (1)(d) | 11B(1)(d)
11B(3) | (2) | 11B(2)
11B(4) | (2) | 11B(2)
11B(4) | 11(1)(a) | 11(1)(a)
11B(4) | (1) | 11B(1)
11B(4) | 10A | 10A
11B(5) | (4) | 11B(4)
11B(5) | 11(1)(a) | 11(1)(a)
11B(5) | (1) | 11B(1)
11B(5) | 10A | 10A
11B(5) | 11 | 11
11B(7) | (6) | 11B(6)
12(1)(c) | 11(1)(a) | 11(1)(a)
12(4) | (2) | 12(2)
16(1)(b) | 27(1) | 27(1)
16(1)(c) | (b) | 16(1)(b)
16(2) | (1) | 16(1)
16(2) | 34 | 34
16(2) | 10 | 10
17(2) | (1) | 17(1)
17(2)(c) | 15(b) | 15(b)
17(3) | (2)(b) | 17(2)(b)
17(3) | (1) | 17(1)
17(4) | (3) | 17(3)
18(2) | (1) | 18(1)
19(3)(c) | 1 | Sch1:Part1
19(3)(c) | First | Sch1
19(3)(e) | 91 | 91
19(4) | (3) | 19(3)
19(4) | 1 | Sch1:Part1
19(4) | First | Sch1
19(7) | (8) | 19(8)
19(7) | 1 | Sch1:Part1
19(7) | First | Sch1
19(8) | (7) | 19(7)
20(1) | 34(1)(g) | 34(1)(g)
20(2) | (1) | 20(1)
23A(2) | (1)(c) | 23A(1)(c)
23A(3) | (1) | 23A(1)
23A(3) | (2) | 23A(2)
23A(4) | (1) | 23A(1)
23A(4) | (2) | 23A(2)
23A(5)(a) | (1) | 23A(1)
23A(5)(a) | (3) | 23A(3)
23A(5)(a) | (4) | 23A(4)
23A(5)(a) | (2)(a) | 23A(2)(a)
23A(6) | (5) | 23A(5)
24(2) | (1) | 24(1)
24(2) | 22 | 22
24(2A) | (2) | 24(2)
24(3) | (1) | 24(1)
25(2)(a) | 34D | 34D
25(4) | (2)(m) | 25(2)(m)
27(1)(a) | 10A | 10A
27(1)(b) | 19 | 19
27(1)(c) | 11(1)(b) | 11(1)(b)
27(2) | (1) | 27(1)
27(3) | (2) | 27(2)
28(2) | (5) | 28(5)
28(2) | (1) | 28(1)
28(9) | (8) | 28(8)
28(12) | (11) | 28(11)
28A(1) | 6C | 6C
28A(2) | 10 | 10
28A(2) | 11 | 11
28A(3) | (1) | 28A(1)
28A(7) | (4) | 28A(4)
28A(8) | (7) | 28A(7)
29A(1) | 15 | 15
29A(1) | 29 | 29
29A(1) | 11(1)(b) | 11(1)(b)
29A(2) | (1) | 29A(1)
34(1)(db)(i) | 6 | 6
34(1)(db)(ii) | (i) | 34(1)(db)(i)
34(1)(h) | 17(2)(b) | 17(2)(b)
34(1)(i) | 17(2)(b) | 17(2)(b)
34(1)(j) | 17(2)(b) | 17(2)(b)
34(2) | (1)(da) | 34(1)(da)
34(2) | (db) | 34(1)(db)
34D(1)(c)(iii) | (i) | 34D(1)(c)(i)
34D(1)(c)(iv) | (i) | 34D(1)(c)(i)
34E(2) | (1) | 34E(1)
34E(3) | 34D | 34D
34E(4) | (1) | 34E(1)
34E(5) | (1) | 34E(1)
34E(5) | (1) | 34E(1)
34E(6) | (5) | 34E(5)
35(3) | (1) | 35(1)
35(3) | (2) | 35(2)
35(3A) | (3) | 35(3)
35(3A) | 35AA | 35AA
35(3A) | (3) | 35(3)
35(3A) | (1) | 35(1)
35(3A)(a) | (3) | 35(3)
35(7) | (6) | 35(6)
35(7) | (6A) | 35(6A)
35(10A) | (10) | 35(10)
35(10A) | (10)(a) | 35(10)(a)
35(10A) | (b) | 35(10)(b)
35(11) | (10) | 35(10)
35(11) | 36(3) | 36(3)
35(13)(a) | 2 | Sch1:Part2
35(13)(a) | First | Sch1
35(13)(b) | 2 | Sch1:Part2
35(13)(b) | First | Sch1
35(14) | (15) | 35(15)
35(14) | 2 | Sch1:Part2
35(14) | First | Sch1
35(15) | (14) | 35(14)
35(16)(a) | 36(1) | 36(1)
35(19) | 37 | 37
35A(1)(b)(ii) | (i) | 35A(1)(b)(i)
35A(3) | (1) | 35A(1)
35A(4) | (2) | 35A(2)
35A(4)(b) | (1) | 35A(1)
35A(5) | (2) | 35A(2)
35A(6) | (2) | 35A(2)
35A(9) | (7A) | 35A(7A)
35A(9)(a) | 35(6) | 35(6)
35A(9)(a) | 36(2) | 36(2)
35A(9)(a) | 36(2)(a)(ii) | 36(2)(a)(ii)
35A(9)(b) | (a) | 35A(9)(a)
35AA(1) | 35(3) | 35(3)
35AA(2) | 35(3) | 35(3)
35AA(3) | 35(3) | 35(3)
35AA(3) | (2) | 35AA(2)
35B(1) | 35A | 35A
35B(2) | (1)(c) | 35B(1)(c)
35B(3) | (2) | 35B(2)
35B(4) | (1)(c) | 35B(1)(c)
35B(5) | (4) | 35B(4)
35B(6) | (1) | 35B(1)
35C(1) | 35A | 35A
35C(2) | 35A | 35A
35C(3) | 35A | 35A
35C(4) | 35A | 35A
36(2) | (1) | 36(1)
36(2)(a)(i) | 35(10A) | 35(10A)
36(2)(b) | (1) | 36(1)
36(6) | 48 | 48
36(7) | 64 | 64
36(7) | 65 | 65
36(7) | 65A | 65A
36(7) | 42 | 42
36(8)(a) | 35(17) | 35(17)
36(8)(a) | 43(3) | 43(3)
36(8)(a) | (3) | 36(3)
37(2) | (1) | 37(1)
37(5) | (2) | 37(2)
38(2) | (1) | 38(1)
38(3)(b) | (1) | 38(1)
38(3)(b) | (1) | 38(1)
38(5)(a) | (3)(a) | 38(3)(a)
38(5)(b) | (3)(b) | 38(3)(b)
39(2) | (1) | 39(1)
39(3) | (2) | 39(2)
40(2) | (1) | 40(1)
42(2) | (1) | 42(1)
42A(1)(a) | 2 | Sch1:Part2
42A(1)(a) | First | Sch1
42A(1)(d)(iii) | 2 | Sch1:Part2
42A(1)(d)(iii) | First | Sch1
42A(2) | (1) | 42A(1)
42A(2) | (1)(a) | 42A(1)(a)
42A(2) | (e) | 42A(1)(e)
42A(3) | (2) | 42A(2)
43(2) | (1) | 43(1)
43(2) | 45 | 45
43(2) | 47B | 47B
43(2) | 47C | 47C
43(4) | (3) | 43(3)
43(4A) | (4) | 43(4)
43(5) | (4) | 43(4)
43(7) | (4) | 43(4)
43(8) | (4) | 43(4)
43(8) | (7) | 43(7)
43(9) | (3) | 43(3)
44(2) | (1) | 44(1)
45(3) | (1) | 45(1)
45(4) | (2) | 45(2)
45(4)(b) | (1) | 45(1)
45(5) | (2) | 45(2)
45(6) | (2) | 45(2)
45(9) | (1) | 45(1)
45(9)(a) | 2 | Sch1:Part2
45(9)(a) | First | Sch1
45(9)(b) | 2 | Sch1:Part2
45(9)(b) | First | Sch1
45(9)(b) | (a) | 45(9)(a)
45(9)(b) | (b) | 45(9)(b)
46(1) | 45 | 45
46(2) | (1)(c) | 46(1)(c)
46(3) | (2) | 46(2)
46(4) | (1)(c) | 46(1)(c)
46(5) | (1) | 46(1)
47(1) | 45 | 45
47(2) | 45 | 45
47(3) | (2) | 47(2)
47(3) | 45(1) | 45(1)
47(4) | 45 | 45
47(5) | 45 | 45
47A | 45 | 45
47C(1) | (2) | 47C(2)
47C(1A) | 64 | 64
47C(1A) | 67 | 67
47C(1A) | 116 | 116
47C(2) | (1) | 47C(1)
47C(2)(a) | 65 | 65
47C(2)(a) | 65A | 65A
47C(2)(b) | 84(7) | 84(7)
47C(2)(b) | 84(3) | 84(3)
47C(3) | (1) | 47C(1)
47C(3) | (1A) | 47C(1A)
47C(3) | (10) | 47C(10)
47C(4) | (1) | 47C(1)
47C(4) | (1A) | 47C(1A)
47C(5) | (4) | 47C(4)
47C(8) | (1) | 47C(1)
47C(8) | (1A) | 47C(1A)
47C(8) | (4) | 47C(4)
47C(9) | (8) | 47C(8)
47C(9) | (1) | 47C(1)
47C(9) | (1A) | 47C(1A)
47C(9) | (4) | 47C(4)
47C(10) | (1) | 47C(1)
47C(10) | (1A) | 47C(1A)
47C(10) | (2) | 47C(2)
47C(10) | (1A) | 47C(1A)
47C(11) | 65A(2) | 65A(2)
47D | 47B | 47B
47D | 47C | 47C
47E | 47(5) | 47(5)
47E | 47C(7) | 47C(7)
47F(4) | 38(1) | 38(1)
47F(4) | (3) | 38(3)
47F(4) | 38(4) | 38(4)
47G(1)(c) | (2) | 47G(2)
47G(1)(c) | 142 | 142
47G(2) | (1) | 47G(1)
47G(2) | 48 | 48
47G(3) | (1) | 47G(1)
47H(1) | (2) | 47H(2)
47H(1) | (3) | 47H(3)
47H(2) | (1) | 47H(1)
47H(2)(b) | 62 | 62
47H(4) | (3) | 47H(3)
47I(1) | 47H(1) | 47H(1)
47I(1)(b) | (a) | 47I(1)(a)
47I(2) | 47H(1) | 47H(1)
47I(3) | 47H(1) | 47H(1)
47I(3) | (2) | 47I(2)
47I(4) | (2) | 47I(2)
47I(4) | (3) | 47I(3)
47J(1)(a) | 47H(1) | 47H(1)
47J(1)(b) | 47H(1) | 47H(1)
47J(1)(c) | 47H(1) | 47H(1)
47J(1)(d) | 47H(1) | 47H(1)
47J(2) | (1) | 47J(1)
47K(1)(b) | (a) | 47K(1)(a)
47K(1)(b) | 47G(2) | 47G(2)
47K(2) | (1) | 47K(1)
47K(3) | (1) | 47K(1)
47K(4) | (3) | 47K(3)
47K(4) | (1) | 47K(1)
47K(4) | (1) | 47K(1)
47K(4) | (1) | 47K(1)
47L(2) | (1) | 47L(1)
47L(3) | (2) | 47L(2)
47L(3) | (1) | 47L(1)
47L(4) | (1) | 47L(1)
47L(5) | (1) | 47L(1)
47L(7) | (2) | 47L(2)
47L(7) | (2) | 47L(2)
47L(7) | (2) | 47L(2)
47L(8) | 47M | 47M
47L(8) | 47N | 47N
47M | 47L(1) | 47L(1)
47N(1)(a) | 47L(1) | 47L(1)
47N(1)(b)(ii) | 47J(1) | 47J(1)
47N(1)(b)(ii) | 47M | 47M
47N(2) | (1) | 47N(1)
47N(3) | (1) | 47N(1)
48(1)(a) | 35 | 35
48(1)(a) | 47H(1) | 47H(1)
48(1)(a) | 35 | 35
48(1)(a) | 47H(1) | 47H(1)
48(1)(d) | 36(7) | 36(7)
48(1)(e) | 35 | 35
48(1)(e) | 47H(1) | 47H(1)
51(2) | (1) | 51(1)
51(3) | (1) | 51(1)
52(2) | (1) | 52(1)
53(2) | (1) | 53(1)
53(3) | (1) | 53(1)
53(4) | (3) | 53(3)
53(7) | (5) | 53(5)
54(3) | (1) | 54(1)
57 | 56 | 56
58(1) | 57 | 57
58(2) | 57 | 57
58(3) | 57 | 57
60(2) | (1) | 60(1)
62(5) | 2 | Part2
63(3) | (2) | 63(2)
64(2) | (1) | 64(1)
64(2)(c) | (a) | 64(2)(a)
64(2)(c) | (b) | 64(2)(b)
64(2)(d) | (a) | 64(2)(a)
64(2)(d) | (b) | 64(2)(b)
64(2A) | (1) | 64(1)
64(2A)(c) | (a) | 64(2A)(a)
64(2A)(c) | (b) | 64(2A)(b)
64(2A)(d) | (a) | 64(2A)(a)
64(2A)(d) | (b) | 64(2A)(b)
64(2B) | (1) | 64(1)
64(2B)(c) | (a) | 64(2B)(a)
64(2B)(c) | (b) | 64(2B)(b)
64(2B)(d) | (a) | 64(2B)(a)
64(2B)(d) | (b) | 64(2B)(b)
64(2C) | (1) | 64(1)
64(2C)(c) | (a) | 64(2C)(a)
64(2C)(c) | (b) | 64(2C)(b)
64(2C)(d) | (a) | 64(2C)(a)
64(2C)(d) | (b) | 64(2C)(b)
64(2D) | (1) | 64(1)
64(2D)(a) | (2)(a) | 64(2)(a)
64(2D)(b) | (2)(c) | 64(2)(c)
64(2D)(c) | (2)(d) | 64(2)(d)
64(2D)(d) | (2A)(a) | 64(2A)(a)
64(2D)(e) | (2A)(c) | 64(2A)(c)
64(2D)(f) | (2A)(d) | 64(2A)(d)
64(2D)(g) | (2B)(c) | 64(2B)(c)
64(2D)(h) | (2B)(d) | 64(2B)(d)
64(2D)(i) | (2C)(c) | 64(2C)(c)
64(2D)(j) | (2C)(d) | 64(2C)(d)
64(2E) | (1) | 64(1)
64(2E)(a) | (2)(d) | 64(2)(d)
64(2E)(b) | (2A)(d) | 64(2A)(d)
64(2E)(c) | (2B)(d) | 64(2B)(d)
64(2E)(d) | (2C)(d) | 64(2C)(d)
64(3) | (2)(b) | 64(2)(b)
64(3) | (2A)(b) | 64(2A)(b)
64(3) | (2B)(b) | 64(2B)(b)
64(3) | (2C)(b) | 64(2C)(b)
64(3)(a) | (1) | 64(1)
64(3)(b) | 63 | 63
64(3)(b) | 65 | 65
64(3)(b) | 116 | 116
64(4) | 2 | Part2
64(7) | (2) | 64(2)
64(7) | (2A) | 64(2A)
64(7) | (1) | 64(1)
64(8) | 65 | 65
64(8) | (1) | 64(1)
64(8)(b) | 67 | 67
64(8)(b) | 70(4) | 70(4)
64(8)(b) | (1) | 64(1)
64(8)(a) | 67 | 67
64(8)(a) | 70(4) | 70(4)
64(8)(a) | (1) | 64(1)
64(8)(a) | 67 | 67
64(8)(a) | 68 | 68
64(8)(a) | 70(4) | 70(4)
65(2) | (1) | 65(1)
65(2)(c) | (a) | 65(2)(a)
65(2)(c) | (b) | 65(2)(b)
65(2)(d) | (a) | 65(2)(a)
65(2)(d) | (b) | 65(2)(b)
65(3) | (1) | 65(1)
65(3)(c) | (a) | 65(3)(a)
65(3)(c) | (b) | 65(3)(b)
65(3)(d) | (a) | 65(3)(a)
65(3)(d) | (b) | 65(3)(b)
65(4) | (1) | 65(1)
65(4)(c) | (a) | 65(4)(a)
65(4)(c) | (b) | 65(4)(b)
65(4)(d) | (a) | 65(4)(a)
65(4)(d) | (b) | 65(4)(b)
65(5) | (1) | 65(1)
65(5)(c) | (a) | 65(5)(a)
65(5)(c) | (b) | 65(5)(b)
65(5)(d) | (a) | 65(5)(a)
65(5)(d) | (b) | 65(5)(b)
65(6) | (1) | 65(1)
65(6)(a) | (2)(a) | 65(2)(a)
65(6)(b) | (2)(c) | 65(2)(c)
65(6)(c) | (2)(d) | 65(2)(d)
65(6)(d) | (3)(a) | 65(3)(a)
65(6)(e) | (3)(c) | 65(3)(c)
65(6)(f) | (3)(d) | 65(3)(d)
65(6)(g) | (4)(c) | 65(4)(c)
65(6)(h) | (4)(d) | 65(4)(d)
65(6)(i) | (5)(c) | 65(5)(c)
65(6)(j) | (5)(d) | 65(5)(d)
65(7) | (1) | 65(1)
65(7)(a) | (2)(d) | 65(2)(d)
65(7)(b) | (3)(d) | 65(3)(d)
65(7)(c) | (4)(d) | 65(4)(d)
65(7)(d) | (5)(d) | 65(5)(d)
65(8) | (2)(b) | 65(2)(b)
65(8) | (3)(b) | 65(3)(b)
65(8) | (4)(b) | 65(4)(b)
65(8) | (5)(b) | 65(5)(b)
65(8)(a) | (1) | 65(1)
65(8)(b) | 63 | 63
65(8)(b) | 64 | 64
65(8)(b) | 116 | 116
65A(1)(a) | 79(6) | 79(6)
65A(1)(b) | Second | Sch2
65AA(1)(a) | 64(1) | 64(1)
65AA(1)(a) | 64(2)(c) | 64(2)(c)
65AA(1)(a) | (2A)(c) | 64(2A)(c)
65AA(1)(a) | 64(2)(d) | 64(2)(d)
65AA(1)(a) | (2A)(d) | 64(2A)(d)
65AA(1)(b) | 65(1) | 65(1)
65AA(1)(b) | 65(2)(c) | 65(2)(c)
65AA(1)(b) | (3)(c) | 65(3)(c)
65AA(1)(b) | 65(2)(d) | 65(2)(d)
65AA(1)(b) | (3)(d) | 65(3)(d)
65AA(2) | 64(1) | 64(1)
65AA(2) | 64(2)(a) | 64(2)(a)
65AA(2) | (b) | 64(2)(b)
65AA(3) | (1) | 65AA(1)
65AA(3) | (2) | 65AA(2)
65AA(4) | (1) | 65AA(1)
65AA(4) | (2) | 65AA(2)
65AA(4) | (3) | 65AA(3)
65AA(5) | 64 | 64
65AA(5) | 65 | 65
65AA(5) | 64 | 64
65AA(5) | 65 | 65
65B(1A) | (1) | 65B(1)
65B(2) | (1) | 65B(1)
65B(3)(b) | (1) | 65B(1)
65B(3)(a) | (1) | 65B(1)
67(2) | 64(2D) | 64(2D)
67(2) | (2E) | 64(2E)
67(2) | 65(6) | 65(6)
67(2) | (7) | 65(7)
67(2A) | 64(2D) | 64(2D)
67(2A) | (2E) | 64(2E)
67(2A) | 65(6) | 65(6)
67(2A) | (7) | 65(7)
67(2A) | (1) | 67(1)
67(4)(a) | (1) | 67(1)
67(4)(a) | 68 | 68
67A(1)(b)(i)(A) | 43(4) | 43(4)
67A(1)(b)(i)(A) | 47(5) | 47(5)
67A(1)(b)(i)(A) | 47C(7) | 47C(7)
67A(1)(b)(i)(A) | 63(4) | 63(4)
67A(1)(b)(i)(A) | 64(1) | 64(1)
67A(1)(b)(i)(A) | 67(1) | 67(1)
67A(1)(b)(i)(B) | 65(1) | 65(1)
67A(1)(b)(i)(B) | 68(1) | 68(1)
67A(1)(b)(ii) | 70(4) | 70(4)
67A(1)(b)(ii) | 69(5) | 69(5)
67A(2) | 63(4) | 63(4)
67A(3) | (1) | 67A(1)
67A(3) | 47D | 47D
67A(3)(a) | 43(4) | 43(4)
67A(3)(a) | 47(5) | 47(5)
67A(3)(a) | 47C(7) | 47C(7)
67A(3)(a) | 63(4) | 63(4)
67A(3)(a) | 64(1) | 64(1)
67A(3)(a) | 67(1) | 67(1)
67A(3)(a) | 70(4) | 70(4)
67A(3)(b) | 65(1) | 65(1)
67A(3)(b) | 68(1) | 68(1)
68(2) | (1) | 68(1)
68(4) | 67 | 67
69(1)(d)(ii) | 71 | 71
69(2) | (1) | 69(1)
69(2) | (1)(d) | 69(1)(d)
69(3) | (1) | 69(1)
69(6) | (5) | 69(5)
70(1) | 69(5) | 69(5)
70(1) | 67 | 67
70(1) | 68 | 68
70(1) | 71 | 71
70(4) | 69(1)(d) | 69(1)(d)
70(4) | 69(5) | 69(5)
70(4)(a) | 67 | 67
70(4)(b) | 68 | 68
70(5) | (4) | 70(4)
71(2) | (1) | 71(1)
71A(1) | 67 | 67
71A(1) | 68 | 68
71A(1) | (2) | 71A(2)
71A(2) | 67(1)(a) | 67(1)(a)
71A(2) | 68(1)(a) | 68(1)(a)
71A(2) | 67(1)(b) | 67(1)(b)
71A(2) | 68(1)(b) | 68(1)(b)
71A(2) | (1) | 71A(1)
71A(2)(b)(i) | 67(1)(a) | 67(1)(a)
71A(2)(b)(i) | 68(1)(a) | 68(1)(a)
71A(2)(b)(ii) | 67(1)(b) | 67(1)(b)
71A(2)(b)(ii) | 68(1)(b) | 68(1)(b)
71A(3) | (5) | 71A(5)
71A(5) | (3) | 71A(3)
71B(1) | 69 | 69
71B(1) | 71A | 71A
71B(1)(b) | 69 | 69
71B(2) | 67 | 67
71B(2) | 68 | 68
71B(3) | (4) | 71B(4)
71B(4) | 71A(5) | 71A(5)
71B(4) | (6) | 71A(6)
71B(4) | (7) | 71A(7)
71B(4) | (3) | 71B(3)
71B(4) | 71A(3) | 71A(3)
72(1) | 67 | 67
72(1) | 71B | 71B
72(1)(b) | 69 | 69
72(1A) | (1) | 72(1)
72(1B) | (1A) | 72(1A)
72(3) | 71B | 71B
74(2A) | (1) | 74(1)
74(2A) | (2) | 74(2)
74(2B) | (2A) | 74(2A)
74(3) | (1) | 74(1)
74(3) | (1A) | 74(1A)
74(3A) | (3) | 74(3)
74(3A) | (1) | 74(1)
74(3A) | (1A) | 74(1A)
74(3A) | (1) | 74(1)
74(3A) | (1A) | 74(1A)
74(4) | (2) | 74(2)
75(1) | 76(1) | 76(1)
76(2) | (1) | 76(1)
76(3) | (1) | 76(1)
76(3) | 75(1) | 75(1)
76(4) | (3) | 76(3)
77(2) | (1) | 77(1)
77(3) | (2) | 77(2)
79(2) | (1) | 79(1)
79(4) | (1) | 79(1)
79(5) | (4) | 79(4)
81(1A) | (1) | 81(1)
81(1B) | (1A) | 81(1A)
81(1B) | 1 | Sch3:Part1
81(1B) | Third | Sch3
81(1C) | (1A) | 81(1A)
81(1C) | (1) | 81(1)
81(1C)(a) | (8) | 81(8)
81(3) | (1) | 81(1)
81(3) | (2) | 81(2)
81(3)(b) | (1) | 81(1)
81(3)(b) | (2) | 81(2)
81(3A) | (1) | 81(1)
81(3A) | (2) | 81(2)
81(3B) | (3) | 81(3)
81(3B) | (3A) | 81(3A)
81(4) | (1) | 81(1)
81(4) | (2) | 81(2)
81(7) | (1A) | 81(1A)
81(7) | (2) | 81(2)
81(9) | (8) | 81(8)
81(9)(b) | (a)(iii) | 81(9)(a)(iii)
81(10) | (8) | 81(8)
81(10)(c) | (a) | 81(10)(a)
81(10)(c) | (b) | 81(10)(b)
81(10)(c) | (c) | 81(10)(c)
82 | Third | Sch3
83(1)(a) | 133 | 133
83(1)(a) | 133(7) | 133(7)
83(3) | (1) | 83(1)
83(3)(a) | 133 | 133
83(3)(a)(i) | 133 | 133
83(3)(a)(i) | 133(7) | 133(7)
83(4) | (3) | 83(3)
83(5) | (3) | 83(3)
83(6)(c) | 28 | 28
83(6)(c) | 2 | Sch3:Part2
83(6)(c) | Third | Sch3
84(1)(b) | (a) | 84(1)(a)
84(2) | (1) | 84(1)
84(2)(a) | (1)(a) | 84(1)(a)
84(2)(b) | (1)(b) | 84(1)(b)
84(2B) | (2A) | 84(2A)
84(2B)(b) | (a) | 84(2B)(a)
84(5) | (4) | 84(4)
84(8) | (7) | 84(7)
84(8) | (3) | 84(3)
84(9) | (7) | 84(7)
84(9) | (3) | 84(3)
84(9)(a) | (3) | 84(3)
84(10)(b) | (7) | 84(7)
84(10)(b) | (3) | 84(3)
84(11) | (3) | 84(3)
85(3) | (5) | 85(5)
88(1) | 87 | 87
88(3) | (1) | 88(1)
88(3) | (2) | 88(2)
89 | 88 | 88
90(4)(e) | (1) | 90(1)
90(4)(g) | (3) | 90(3)
90(4)(h) | (3) | 90(3)
93(2) | (1)(a) | 93(1)(a)
93(2) | (1)(b) | 93(1)(b)
94(1)(b) | (a) | 94(1)(a)
94(2) | (1) | 94(1)
95(2) | (1)(a) | 95(1)(a)
95(3) | (1) | 95(1)
95(5) | (1)(b) | 95(1)(b)
95(8) | 131A | 131A
95A(2) | (1) | 95A(1)
95A(3) | (1) | 95A(1)
95A(3) | (2) | 95A(2)
95A(3) | (4) | 95A(4)
95A(4) | (3) | 95A(3)
95A(5) | (1) | 95A(1)
95A(5) | (2) | 95A(2)
95A(5) | (3) | 95A(3)
95A(7) | (6) | 95A(6)
95A(7)(b) | 131A | 131A
95A(8)(a) | (7)(a) | 95A(7)(a)
95A(9) | (6) | 95A(6)
95B(1) | 95 | 95
95B(1) | 95A | 95A
95B(1) | 95 | 95
95B(1) | 95A | 95A
95B(1)(b) | 5 | 5
95B(1)(b) | 5A | 5A
95B(1)(b) | 5B | 5B
95B(1)(b) | 10 | 10
95B(1)(b) | 6 | 6
95B(1)(c) | 135 | 135
95B(2) | (1) | 95B(1)
95B(2) | 95 | 95
95B(2) | 95A | 95A
95B(3) | (1)(ba) | 95B(1)(ba)
95B(4) | (3) | 95B(3)
95B(4)(a) | 5 | 5
95B(4)(a) | 5A | 5A
95B(4)(a) | 5B | 5B
95B(4)(a) | 10 | 10
95B(4)(a) | 6 | 6
95B(5) | (4) | 95B(4)
95B(6) | (4) | 95B(4)
95B(6) | 95 | 95
95B(6) | 95A | 95A
95B(7A) | (2) | 95B(2)
95B(7A) | (7) | 95B(7)
95B(7A)(a) | (7) | 95B(7)
95B(8) | (7) | 95B(7)
95B(9) | 6 | 6
96(2) | (1) | 96(1)
100(1) | Second | Sch2
100(2) | Second | Sch2
100(3) | 111 | 111
100(3) | Second | Sch2
100(4) | Second | Sch2
101(1A) | (1) | 101(1)
101(2) | (1) | 101(1)
101(6) | (5) | 101(5)
101(7) | (5) | 101(5)
101(8) | (5) | 101(5)
101(11) | (10) | 101(10)
101(13) | (12) | 101(12)
102A(2) | (1) | 102A(1)
102A(3) | (2)(b) | 102A(2)(b)
102A(4) | (6) | 102A(6)
102A(4) | (3)(a) | 102A(3)(a)
102A(4) | (3)(b) | 102A(3)(b)
102A(5) | (6) | 102A(6)
102A(5) | (2)(b) | 102A(2)(b)
102A(5) | (2)(b) | 102A(2)(b)
102A(5) | (3) | 102A(3)
102A(6)(a) | 102B(1) | 102B(1)
102B(1) | 102A | 102A
102B(1) | 102A(4) | 102A(4)
103(1) | (3) | 103(3)
103(1) | 102(1) | 102(1)
103(3) | (1) | 103(1)
103(4) | (3) | 103(3)
103(5) | (1) | 103(1)
105(4) | (1) | 105(1)
107(3) | (2) | 107(2)
107(4) | (2) | 107(2)
108(aa) | 101(10) | 101(10)
110A(1) | (2) | 110A(2)
110A(1) | (3) | 110A(3)
110A(2)(b) | (a) | 110A(2)(a)
110A(4) | (1) | 110A(1)
110A(5) | 135 | 135
110A(8) | (7) | 110A(7)
110A(8) | (a) | 110A(7)(a)
110A(8) | (b) | 110A(7)(b)
110A(8) | (7) | 110A(7)
110A(9)(a) | (7) | 110A(7)
110A(10) | (9) | 110A(9)
110A(10) | 110 | 110
110B | 110A | 110A
110B | 111 | 111
110B | 111 | 111
110B(a) | 101(2) | 101(2)
110B(b) | 131 | 131
110B(b) | 110(1)(a) | 110(1)(a)
111(2) | (1) | 111(1)
112(3) | (1) | 112(1)
112(3) | (2) | 112(2)
113(3) | (2) | 113(2)
114A(2) | (1) | 114A(1)
114A(2)(d) | (a) | 114A(2)(a)
114A(3) | (1) | 114A(1)
114A(3) | (1) | 114A(1)
115(3) | (2) | 115(2)
115(7) | (6) | 115(6)
115(7) | (1) | 115(1)
115(7A) | (1) | 115(1)
115(9)(a) | (7A) | 115(7A)
115(9)(b) | (7A) | 115(7A)
115(9)(d) | 131 | 131
115(11)(a) | (10)(a) | 115(10)(a)
115(11)(b) | (10)(b) | 115(10)(b)
116(2) | (1) | 116(1)
116(3) | (2) | 116(2)
116(7) | (1) | 116(1)
116(8) | (7) | 116(7)
116(8) | (1) | 116(1)
116(9) | (7) | 116(7)
117(1) | 116(7) | 116(7)
117(2) | 116(7) | 116(7)
117(3) | 116(7) | 116(7)
117(3) | 116(8) | 116(8)
117(4) | (3) | 117(3)
117(5) | (4) | 117(4)
117(5) | 116(7) | 116(7)
117(7) | (1) | 117(1)
117(7) | (3) | 117(3)
117(7) | 116(7) | 116(7)
118(4) | (1) | 118(1)
119(3) | (1) | 119(1)
119(3) | (2) | 119(2)
119(5) | (4) | 119(4)
119(5) | (2) | 119(2)
120(3) | 119 | 119
120(4) | (1) | 120(1)
120(4) | (2) | 120(2)
120(4) | (3) | 120(3)
120(5) | (3) | 120(3)
120(5) | 119 | 119
121(3) | (2) | 121(2)
122 | 84(4) | 84(4)
123(2) | (1) | 123(1)
123(3) | (2) | 123(2)
123(5)(a) | (1)(c) | 123(1)(c)
123(5)(b)(i) | (3)(b) | 123(3)(b)
123(6) | (3)(b) | 123(3)(b)
123(6) | (3)(a) | 123(3)(a)
123A(1) | 123 | 123
123A(1A) | (1) | 123A(1)
123A(2) | (1) | 123A(1)
123A(5) | (2) | 123A(2)
123A(8) | (2) | 123A(2)
123A(9) | (8) | 123A(8)
123A(10) | (7) | 123A(7)
123A(11) | (1) | 123A(1)
126(1)(a) | 77(6) | 77(6)
127(7) | (6) | 127(6)
127(8) | (7) | 127(7)
127(8) | (6) | 127(6)
127(10) | (9) | 127(9)
127(11) | (4) | 127(4)
127(11) | (6) | 127(6)
127(11) | (9) | 127(9)
127(12) | (11) | 127(11)
127(13) | (12) | 127(12)
127A(2)(a) | (1) | 127A(1)
127A(4) | (3) | 127A(3)
127B(1)(a) | (2) | 127B(2)
127B(1)(d) | (2) | 127B(2)
127B(4) | (2)(d) | 127B(2)(d)
127B(4) | (e) | 127B(2)(e)
127B(4) | (f) | 127B(2)(f)
127B(4) | (g) | 127B(2)(g)
127B(4) | (h) | 127B(2)(h)
127B(4) | (2)(a) | 127B(2)(a)
127B(4) | (b) | 127B(2)(b)
127B(4) | (c) | 127B(2)(c)
127B(4) | (3) | 127B(3)
127B(5) | (6) | 127B(6)
127B(5)(a) | (2) | 127B(2)
127B(5)(a) | (3) | 127B(3)
127B(5)(b) | (2) | 127B(2)
127B(5)(b) | (3) | 127B(3)
127B(5)(c) | (3) | 127B(3)
127B(6) | (2) | 127B(2)
127B(6) | (3) | 127B(3)
127B(6) | (5) | 127B(5)
127B(7) | (6) | 127B(6)
127B(8) | (6) | 127B(6)
127B(9) | 127C | 127C
127B(9)(d) | (c) | 127B(9)(c)
127C(3) | (2) | 127C(2)
127C(4) | (3) | 127C(3)
127C(5)(g) | 140 | 140
129(2)(g) | (2)(a) | 129(2)(a)
129(2)(g) | (d) | 129(2)(d)
129(2)(g) | 11A | 11A
129(2)(h) | (2)(a) | 129(2)(a)
129(2)(h) | (d) | 129(2)(d)
129(2)(h) | 11A | 11A
129(4) | (2) | 129(2)
129(8) | (5) | 129(5)
129(8) | (6) | 129(6)
129(8) | (7) | 129(7)
130 | 5 | Part5
130(c) | 5 | Part5
130(d) | 5 | Part5
131A(2A) | (1A)(a) | 131A(1A)(a)
131A(2A) | (b) | 131A(1A)(b)
131A(4) | (1) | 131A(1)
131B(2) | (1) | 131B(1)
133(3) | 131A | 131A
133(5) | 131A | 131A
133(6) | (5) | 133(5)
133(7) | (1) | 133(1)
133(7)(b) | 9(1) | 9(1)
134 | 133 | 133
135(1A) | (1) | 135(1)
135(1B)(b) | (a) | 135(1B)(a)
135(1B)(c) | 9(1) | 9(1)
135(1B)(d) | (c) | 135(1B)(c)
136(2)(b) | 131A | 131A
136(3) | (2A)(c) | 136(2A)(c)
136(4) | (1) | 136(1)
136(4) | 15 | 15
139(1) | 34(1) | 34(1)
140(1)(e) | 131 | 131
140(2) | (1) | 140(1)
142B(2) | (1) | 142B(1)
143(1) | (11) | 143(11)
143(2) | (1) | 143(1)
143(2)(b)(iv) | (a) | 143(2)(a)
143(3) | (1) | 143(1)
143(4) | (3) | 143(3)
143(5) | (4)(a)(ii) | 143(4)(a)(ii)
143(5)(a)(i) | (2) | 143(2)
143(5)(b)(i) | (2) | 143(2)
143(6) | (5) | 143(5)
143(6) | (2) | 143(2)
143(7) | (1) | 143(1)
143(8) | (4)(a)(ii) | 143(4)(a)(ii)
143(11) | (1) | 143(1)
143(12)(b) | 116 | 116
144(3)(a) | (1) | 144(1)
144(3)(b) | (1) | 144(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Police Force Act 2004. -/
noncomputable def toPoliceForceAct : Tree Ref := refs% "
2(1)(d) | 6(1) | 6(1)
65AA(2) | 26(2) | 26(2)"

theorem toPoliceForceAct_checked : Checked provisions PoliceForceAct.provisions toPoliceForceAct .nil :=
  checked PoliceForceAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2(1)(d) | 2 | Part11Div2
2(1)(d) | 11 | Part11"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Active Mobility Act 2017. -/
noncomputable def toActiveMobilityAct : Tree Ref := refs% "
2(1)(b) | 23F | 23F
2(1)(b) | 2A | Part3Div2A
2(1)(b) | 3 | Part3
2(1)(a) | 2A | Part3Div2A
2(1)(a) | 3 | Part3
47N(1)(b)(ii) | 23H(1) | 23H(1)
47N(1)(b)(ii) | 47(6) | 47(6)"

theorem toActiveMobilityAct_checked : Checked provisions ActiveMobilityAct.provisions toActiveMobilityAct .nil :=
  checked ActiveMobilityAct.sorted (by decide +kernel)

/-- To Land Transport Authority of Singapore Act 1995. -/
noncomputable def toLandTransportAuthorityOfSingaporeAct : Tree Ref := refs% "
2(1)(a) | 11 | 11
127B(9)(b) | 11(3) | 11(3)"

theorem toLandTransportAuthorityOfSingaporeAct_checked : Checked provisions LandTransportAuthorityOfSingaporeAct.provisions toLandTransportAuthorityOfSingaporeAct .nil :=
  checked LandTransportAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Customs Act 1960. -/
noncomputable def toCustomsAct : Tree Ref := refs% "
6B(2)(a) | 136 | 136"

theorem toCustomsAct_checked : Checked provisions CustomsAct.provisions toCustomsAct .nil :=
  checked CustomsAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
19(3)(c) | 120 | 120
67A(1)(b) | 303 | 303
67A(1)(b) | 309 | 309
67A(1)(b)(ii) | 325(1) | 325(1)
67A(1)(b)(ii) | 330(1) | 330(1)
133(4) | 153 | 153
133(6)(a) | 153 | 153"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Motor Vehicles (Third-Party Risks and Compensation) Act 1960. -/
noncomputable def toMotorVehiclesThirdPartyRisksAndCompensationAct : Tree Ref := refs% "
19(3)(d)(ii) | 3 | 3
28(5)(b) | 3 | 3
28A(5)(b) | 3 | 3
47C(2)(c) | 3 | 3
110B(c) | 3 | 3"

theorem toMotorVehiclesThirdPartyRisksAndCompensationAct_checked : Checked provisions MotorVehiclesThirdPartyRisksAndCompensationAct.provisions toMotorVehiclesThirdPartyRisksAndCompensationAct .nil :=
  checked MotorVehiclesThirdPartyRisksAndCompensationAct.sorted (by decide +kernel)

/-- To Immigration Act 1959. -/
noncomputable def toImmigrationAct : Tree Ref := refs% "
35(20) | 10 | 10
35(20) | 11 | 11
38(5) | 10 | 10
38(5) | 11 | 11"

theorem toImmigrationAct_checked : Checked provisions ImmigrationAct.provisions toImmigrationAct .nil :=
  checked ImmigrationAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
47C(2)(d) | 279 | 279
47C(2)(d) | 304A | 304A
47C(2)(d) | 338 | 338
64(3)(d) | 279 | 279
64(3)(d) | 304A | 304A
64(3)(d) | 336 | 336
64(3)(d) | 337 | 337
64(3)(d) | 338 | 338
64(8)(b) | 320 | 320
64(8)(b) | (aa) | 320(aa)
65(8)(d) | 279 | 279
65(8)(d) | 304A | 304A
65(8)(d) | 336 | 336
65(8)(d) | 337 | 337
65(8)(d) | 338 | 338"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Point-To-Point Passenger Transport Industry Act 2019. -/
noncomputable def toPointToPointPassengerTransportIndustryAct : Tree Ref := refs% "
110B | 4(1) | 4(1)"

theorem toPointToPointPassengerTransportIndustryAct_checked : Checked provisions PointToPointPassengerTransportIndustryAct.provisions toPointToPointPassengerTransportIndustryAct .nil :=
  checked PointToPointPassengerTransportIndustryAct.sorted (by decide +kernel)

/-- To Parking Places Act 1974. -/
noncomputable def toParkingPlacesAct : Tree Ref := refs% "
123A(12) | 9 | 9"

theorem toParkingPlacesAct_checked : Checked provisions ParkingPlacesAct.provisions toParkingPlacesAct .nil :=
  checked ParkingPlacesAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch3:2 | Rules 4 | subsidiary
Sch3:3 | Rules 2(1) | subsidiary
Sch3:4 | Rules 4 | subsidiary
Sch3:5 | Rule 7 | subsidiary
Sch3:6 | Rule 10 | subsidiary
Sch3:6 | Rules 2011 | subsidiary
Sch3:6 | rule 4 | subsidiary
Sch3:2 | rule 8 | subsidiary
Sch3:3 | rule 26A | subsidiary
Sch3:4 | Rules 5(1) | subsidiary
Sch3:5 | Rules 4(2) | subsidiary
Sch3:5 | Rules 2015 | subsidiary
11AA(9)(b) | (8) | earlierVersion
11AA(10) | 11AA(1) | earlierVersion
35(3A)(b) | (3) | earlierVersion
35B(6) | 35B | earlierVersion
43(4A)(b) | (4) | earlierVersion
46(5) | 46 | earlierVersion
47C(2)(aa) | 64 | earlierVersion
47C(2)(aa) | 66 | earlierVersion
47C(2)(aa) | 67 | earlierVersion
64(3)(c) | 65 | earlierVersion
64(3)(c) | 66 | earlierVersion
64(8)(b) | 67 | earlierVersion
65(8)(c) | 64 | earlierVersion
65(8)(c) | 66 | earlierVersion
65B(3)(b) | 65B | earlierVersion
65B(3)(c) | 65B | earlierVersion
67(2A) | (1) | earlierVersion
67(2A) | 68 | earlierVersion
67(2A) | (1) | earlierVersion
67(4)(b) | (1) | earlierVersion
67A(1)(b)(i)(C) | 43(4) | earlierVersion
67A(1)(b)(i)(C) | 64(1) | earlierVersion
67A(1)(b)(i)(C) | 66(1) | earlierVersion
67A(1)(b)(i)(C) | 67(1) | earlierVersion
67A(3)(c) | 43(4) | earlierVersion
67A(3)(c) | 64(1) | earlierVersion
67A(3)(c) | 66(1) | earlierVersion
67A(3)(c) | 67(1) | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
Sch1 | 35(13) | brokenTable
Sch1 | (14) | brokenTable
Sch1 | 42A(1) | brokenTable
Sch1 | 45(9) | brokenTable
Sch2 | 111A(3) | brokenTable"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨2180, 1032, 0, 40, 5⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPoliceForceAct.size + toCompaniesAct.size + toActiveMobilityAct.size + toLandTransportAuthorityOfSingaporeAct.size + toCustomsAct.size + toCriminalProcedureCode.size + toMotorVehiclesThirdPartyRisksAndCompensationAct.size + toImmigrationAct.size + toPenalCode.size + toPointToPointPassengerTransportIndustryAct.size + toParkingPlacesAct.size, 0, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPoliceForceAct_checked
#print axioms toCompaniesAct_checked
#print axioms toActiveMobilityAct_checked
#print axioms toLandTransportAuthorityOfSingaporeAct_checked
#print axioms toCustomsAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toMotorVehiclesThirdPartyRisksAndCompensationAct_checked
#print axioms toImmigrationAct_checked
#print axioms toPenalCode_checked
#print axioms toPointToPointPassengerTransportIndustryAct_checked
#print axioms toParkingPlacesAct_checked

end Law.RoadTrafficAct
