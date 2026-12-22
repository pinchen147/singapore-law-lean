import Law
import Tables.ActiveMobilityAct
import Tables.CompaniesAct
import Tables.LandTransportAuthorityOfSingaporeAct
import Tables.RoadTrafficAct
import Tables.CriminalProcedureCode
import Tables.PenalCode
/-! Active Mobility Act 2017. 2020 Revised Edition. 384 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ActiveMobilityAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1) | 23A(4) | 23A(4)
2(1) | 38 | 38
2(1)(d) | 24 | 24
2(1)(d) | 23F | 23F
2(1)(d) | 52 | 52
2(1)(d) | 2 | Part5Div2
2(1)(d) | 5 | Part5
2(1)(d) | 42 | 42
2(1)(b) | 22A(4) | 22A(4)
2(1)(c) | 3A | Part3A
2(1)(b) | 23A(1) | 23A(1)
2(1)(c) | 6 | 6
2(1)(c) | 39 | 39
2(1)(c) | 28E | 28E
2(1)(b) | 2A | Part3Div2A
2(1)(b) | 3 | Part3
2(1)(b) | 35C | 35C
2(1)(b) | 35A | 35A
2(1)(a) | 3A | Part3A
2(1)(b) | 1 | Part3Div1
2(1)(b) | 2 | Part3Div2
2(1)(b) | 3 | Part3
2(1)(b) | 40 | 40
5 | 2 | Part2Div2
6(1) | (2) | 6(2)
6(2) | (1) | 6(1)
6(3)(b) | (1) | 6(1)
6(4) | (1) | 6(1)
6(5) | (1) | 6(1)
6(6) | (1) | 6(1)
6(7) | (1) | 6(1)
6(7) | 7 | 7
7(1) | 6 | 6
7(2) | (1) | 7(1)
7(3) | (1) | 7(1)
9(2) | 11 | 11
11(1) | (2) | 11(2)
11(1) | 6 | 6
14 | 7 | 7
15(2) | (1) | 15(1)
15(3) | (1) | 15(1)
15(4) | (1) | 15(1)
16(2) | (1) | 16(1)
16(3) | (1) | 16(1)
16(4) | (1) | 16(1)
16(5) | (4) | 16(4)
17(2) | (1) | 17(1)
17(3) | (1) | 17(1)
18(5) | (1) | 18(1)
18(5) | (2) | 18(2)
19(3) | (1) | 19(1)
19(3) | (2) | 19(2)
19(4) | (1) | 19(1)
19(4) | (2) | 19(2)
19(4) | (5)(a) | 19(5)(a)
19(5)(b) | (4) | 19(4)
20(1) | 19 | 19
20(1) | 18 | 18
20(2) | 19 | 19
20(2) | 18 | 18
20(3) | (1) | 20(1)
20(3) | (2) | 20(2)
20A(1)(a) | 28C | 28C
20A(1)(b) | 28G(1)(b) | 28G(1)(b)
20A(3) | (1) | 20A(1)
20A(4) | (3) | 20A(3)
21(3) | (1) | 21(1)
22(2) | (1) | 22(1)
22A(2) | (1) | 22A(1)
22A(3) | (1) | 22A(1)
23(2) | (1) | 23(1)
23(3)(c) | (1)(a) | 23(1)(a)
23(3)(c) | (b) | 23(1)(b)
23(3)(c) | (c) | 23(1)(c)
23(3)(c) | (d) | 23(1)(d)
23(3)(c) | (e) | 23(1)(e)
23A(1) | (3) | 23A(3)
23A(2) | (1) | 23A(1)
23A(3) | (1) | 23A(1)
23A(4)(a) | 23C | 23C
23B(1) | (3) | 23B(3)
23B(1) | (4) | 23B(4)
23B(2) | (1) | 23B(1)
23B(3) | (1) | 23B(1)
23B(5) | (1) | 23B(1)
23C(1) | 23B(1)(b)(ii) | 23B(1)(b)(ii)
23C(1)(a) | 23A | 23A
23C(1)(b)(i) | 3A | Part3A
23C(2) | (1) | 23C(1)
23C(2) | (1)(b) | 23C(1)(b)
23C(3) | (1) | 23C(1)
23D(1)(c) | (2) | 23D(2)
23D(1)(c) | 66 | 66
23D(2) | (1) | 23D(1)
23D(3) | (1) | 23D(1)
23E(1)(b) | (a) | 23E(1)(a)
23E(1)(b) | 23D(2) | 23D(2)
23E(2) | (1) | 23E(1)
23E(3) | (1) | 23E(1)
23F(1) | (2) | 23F(2)
23F(3) | (2) | 23F(2)
23G(1)(b) | (a) | 23G(1)(a)
23G(3) | (2) | 23G(2)
23G(4) | (2) | 23G(2)
23G(4) | (3) | 23G(3)
23H(2) | (1) | 23H(1)
24(1)(c) | (a) | 24(1)(a)
24(1)(c) | (b) | 24(1)(b)
24(5) | (1) | 24(1)
24(5)(b) | (a) | 24(5)(a)
24(6) | (5) | 24(5)
25(3) | (1) | 25(1)
26(1) | (2) | 26(2)
26(2) | (1) | 26(1)
26(3) | (1) | 26(1)
26(4) | (1) | 26(1)
26(5) | (1) | 26(1)
26(6) | (5) | 26(5)
26(6) | (1) | 26(1)
27(1) | 26(1) | 26(1)
27(2) | (1) | 27(1)
27(3) | (2) | 27(2)
27(5) | (4) | 27(4)
27(6) | (4) | 27(4)
27(7) | (6) | 27(6)
27(7) | (4) | 27(4)
28(1) | (2) | 28(2)
28(1)(b) | 12 | 12
28(1)(b) | 13 | 13
28(2) | (1) | 28(1)
28(3) | (1) | 28(1)
28B(3) | (1) | 28B(1)
28B(3) | (2) | 28B(2)
28D(a)(iv) | 53 | 53
28D(d) | 47(1)(c) | 47(1)(c)
28E(4) | (5) | 28E(5)
28G(1)(a) | 28C | 28C
28G(2) | (1) | 28G(1)
28G(3) | (2) | 28G(2)
29(d) | (a) | 29(a)
29(d) | (b) | 29(b)
29(d) | (c) | 29(c)
30(4) | (1) | 30(1)
30(4) | (2) | 30(2)
30(5) | (4) | 30(4)
31(2) | (1) | 31(1)
31(4) | (2) | 31(2)
32(2) | (1) | 32(1)
32(3)(a) | (1) | 32(1)
32(3)(b) | (1) | 32(1)
32(4) | (2) | 32(2)
33(3) | 31 | 31
34(3) | 31 | 31
34(6) | (4) | 34(4)
34(6) | (5) | 34(5)
34(7) | (1) | 34(1)
34(8) | (7) | 34(7)
34(12) | (1) | 34(1)
34(12) | (2) | 34(2)
34(12) | (8) | 34(8)
35(3) | 31 | 31
35(6) | (2) | 35(2)
35A(2) | (1) | 35A(1)
35B(1) | 35A(1) | 35A(1)
35B(2)(a) | 35A(1) | 35A(1)
35B(4) | (3) | 35B(3)
35C(1) | 35B(2)(b) | 35B(2)(b)
35C(1)(a) | 35B(2)(b) | 35B(2)(b)
35C(2) | (1) | 35C(1)
35C(2)(a) | (3) | 35C(3)
35C(3) | (1) | 35C(1)
35C(3)(a)(iii) | 53 | 53
35C(3)(a)(v) | 47(1)(c) | 47(1)(c)
35C(3)(b) | (1) | 35C(1)
36(3) | (2) | 36(2)
36A | 36 | 36
36A | 35 | 35
36A(a) | 35C | 35C
36A(b) | 35C | 35C
38(4) | (3) | 38(3)
39(3) | (1) | 39(1)
40(1)(a) | 38 | 38
40(1)(a) | 39 | 39
40(3) | (1) | 40(1)
41(1) | (2) | 41(2)
41(1) | (3) | 41(3)
41(2)(a) | 3 | Part3
41(2)(a) | 3A | Part3A
41(2)(b) | 3 | Part3
41(2)(b) | 3A | Part3A
41(2)(c) | 3 | Part3
41(2)(c) | 3A | Part3A
41(2)(d)(i) | (a) | 41(2)(a)
41(2)(d)(i) | (c) | 41(2)(c)
41(2)(d)(ii) | (a) | 41(2)(a)
41(3)(a) | 3 | Part3
41(3)(b) | 3 | Part3
41(3)(c) | 3 | Part3
41(4)(a) | 3 | Part3
41(4)(a) | 3A | Part3A
41(4)(b) | 3 | Part3
41(4)(b) | 3A | Part3A
41(4)(c) | 3 | Part3
41(4)(c) | 3A | Part3A
41(5) | (1) | 41(1)
41(6) | (1) | 41(1)
41(6)(a) | (2) | 41(2)
41(6)(a) | (3) | 41(3)
41(6)(b) | (2) | 41(2)
41(6)(c) | (2) | 41(2)
41(6)(d) | (2) | 41(2)
42(2) | (1) | 42(1)
43 | 41(2) | 41(2)
43 | (3) | 41(3)
43 | 41(1) | 41(1)
44(1)(a) | 3A | Part3A
44(1)(a) | 4 | Part4
44(1)(b) | 3A | Part3A
44(1)(b) | 4 | Part4
44(2)(c) | (1) | 44(1)
44(2)(e)(iii) | 3A | Part3A
44(2)(e)(iii) | 4 | Part4
44(3) | (2)(c) | 44(2)(c)
44(4) | (2) | 44(2)
44(5) | (4)(b) | 44(4)(b)
44(5)(a) | 3A | Part3A
44(5)(a) | 4 | Part4
44(6) | 3A | Part3A
44(6) | 3A | Part3A
44(6) | 4 | Part4
45(4) | (1) | 45(1)
45(4) | (2) | 45(2)
46(1) | 12 | 12
46(1) | 13 | 13
46(1) | 28(1) | 28(1)
46(2) | (1) | 46(1)
46(3) | (1) | 46(1)
46(4) | (2)(b) | 46(2)(b)
46(5) | (4) | 46(4)
47(2) | 35A(1) | 35A(1)
47(2) | (1)(c) | 47(1)(c)
47(6) | (1)(b) | 47(1)(b)
47(7) | (1)(b) | 47(1)(b)
47(8) | (7) | 47(7)
47(8) | (1)(b) | 47(1)(b)
47(9) | (1)(b) | 47(1)(b)
47(10) | (1)(b) | 47(1)(b)
47(12) | (1)(c) | 47(1)(c)
47(12) | (3) | 47(3)
47(12) | (4) | 47(4)
48(2) | (1) | 48(1)
48(3) | (1) | 48(1)
48(4) | (2) | 48(2)
48(4) | (1) | 48(1)
48(5) | (4) | 48(4)
48(5) | (1) | 48(1)
48(6) | (4) | 48(4)
49(2) | (1) | 49(1)
49(3) | (2) | 49(2)
49(3) | (1) | 49(1)
49(5) | (4) | 49(4)
49(7) | (6)(b) | 49(6)(b)
49(7) | (6) | 49(6)
50(1) | 3 | Part3
50(1) | 3A | Part3A
50(1) | 4 | Part4
50(2) | (1)(a) | 50(1)(a)
50(4) | (1)(b) | 50(1)(b)
50(5)(a) | 47(1)(b) | 47(1)(b)
50(5)(b)(ii) | 23H | 23H
50(5)(b)(ii) | 47(6) | 47(6)
50(6) | (5) | 50(5)
50(7) | (5) | 50(5)
51(2) | 50 | 50
51(2)(d) | 55 | 55
51(3) | (2) | 51(2)
51(3) | 50 | 50
51(4) | (2)(c) | 51(2)(c)
51(5) | (4) | 51(4)
51(6) | (5) | 51(5)
51(7) | 50 | 50
52(1) | 45 | 45
52(1) | 46 | 46
52(1) | 50 | 50
52(1) | 51 | 51
52(1) | 53 | 53
53(1) | 51 | 51
53(2) | 51(3) | 51(3)
53(2) | (1) | 53(1)
53(2)(a) | (1) | 53(1)
53(3) | 45 | 45
53(3) | 46 | 46
53(3) | 50 | 50
53(4) | 45 | 45
53(4) | 46 | 46
53(5) | (4) | 53(4)
53(5) | 45 | 45
53(5) | 46 | 46
53(6) | (1) | 53(1)
53(6) | (4) | 53(4)
53(6) | (5) | 53(5)
53(7) | (1) | 53(1)
53(7) | (4) | 53(4)
53(9)(a) | 45 | 45
53(9)(a) | 46 | 46
53(9)(b) | (5) | 53(5)
54(4) | (1) | 54(1)
54(5) | (1) | 54(1)
54(6) | (5) | 54(5)
54(7) | (6)(b) | 54(6)(b)
54(7) | (5) | 54(5)
54(8) | (1) | 54(1)
55(2)(b) | (1) | 55(1)
56(2) | (1) | 56(1)
57(1)(c) | (b) | 57(1)(b)
57(2) | (1) | 57(1)
58(2) | 42 | 42
58(3) | (1) | 58(1)
58(3) | (2) | 58(2)
58(3) | 42 | 42
58A(2) | (1) | 58A(1)
58A(3) | (1) | 58A(1)
58B(1)(a) | 2 | Part3Div2
58B(1)(a) | 2A | Part3Div2A
58B(1)(a) | 3 | Part3
58B(1)(c) | 3 | Part3
58B(2) | (1) | 58B(1)
58C | 2 | Part3Div2
58C | 2A | Part3Div2A
58C | 3 | Part3
58C | 3A | Part3A
58C(a) | 3 | Part3
58C(b) | 3 | Part3
58C(b) | 3A | Part3A
59 | 3 | Part3
59 | 3A | Part3A
59A | 3 | Part3
59A | 3A | Part3A
59A(b) | 48 | 48
60(3) | (2) | 60(2)
60(5) | (2) | 60(2)
61(3) | (2) | 61(2)
61(5) | (2) | 61(2)
62(2) | (1) | 62(1)
64(6) | (2) | 64(2)
64(6) | (3) | 64(3)
64(6) | (4) | 64(4)
64(7) | (5)(a) | 64(5)(a)
64(7) | (b) | 64(5)(b)
67(2)(a) | 3A | Part3A
67(2)(g) | 4 | Part4
67(2)(h) | 31 | 31
67(2)(o) | 2 | Part4Div2
67(2)(o) | 4 | Part4
67(2)(o) | 35C | 35C
67(2)(o)(iii) | 2 | Part4Div2
67(2)(o)(iii) | 4 | Part4
67(2)(o)(iv) | 2 | Part4Div2
67(2)(o)(iv) | 4 | Part4
67(2)(p) | 58A | 58A
67A(2) | (1) | 67A(1)
67A(3) | (1) | 67A(1)
67A(3) | (4) | 67A(4)
67A(3) | (5) | 67A(5)
67A(4) | (1) | 67A(1)
67A(5) | (1) | 67A(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2(1)(d) | 4(1) | 4(1)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Land Transport Authority of Singapore Act 1995. -/
noncomputable def toLandTransportAuthorityOfSingaporeAct : Tree Ref := refs% "
2(1)(a) | 11 | 11
41(4) | 11A | 11A"

theorem toLandTransportAuthorityOfSingaporeAct_checked : Checked provisions LandTransportAuthorityOfSingaporeAct.provisions toLandTransportAuthorityOfSingaporeAct .nil :=
  checked LandTransportAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Road Traffic Act 1961. -/
noncomputable def toRoadTrafficAct : Tree Ref := refs% "
23F(1)(b)(ii) | 62(1) | 62(1)"

theorem toRoadTrafficAct_checked : Checked provisions RoadTrafficAct.provisions toRoadTrafficAct .nil :=
  checked RoadTrafficAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
54(4) | 153 | 153
54(6)(a) | 153 | 153"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
60(4)(a) | 5 | Chap5
60(4)(a) | 5A | Chap5A
61(4)(a) | 5 | Chap5
61(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
16(5)(b)(ii) | (4) | earlierVersion
30(5)(b)(ii) | (4) | earlierVersion
31(4)(b)(ii) | (2) | earlierVersion
32(4)(b)(ii) | (2) | earlierVersion
34(12)(b)(ii) | (1) | earlierVersion
34(12)(b)(ii) | (1A) | earlierVersion
34(12)(b)(ii) | (6) | earlierVersion
35(6)(b)(ii) | (2) | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨1111, 376, 0, 8, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCompaniesAct.size + toLandTransportAuthorityOfSingaporeAct.size + toRoadTrafficAct.size + toCriminalProcedureCode.size + toPenalCode.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCompaniesAct_checked
#print axioms toLandTransportAuthorityOfSingaporeAct_checked
#print axioms toRoadTrafficAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toPenalCode_checked

end Law.ActiveMobilityAct
