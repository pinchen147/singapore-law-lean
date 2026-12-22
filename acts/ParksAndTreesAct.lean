import Law
import Tables.ParksAndTreesAct
import Tables.PlanningAct
import Tables.RoadTrafficAct
import Tables.LandTransportAuthorityOfSingaporeAct
import Tables.StreetWorksAct
/-! Parks and Trees Act 2005. 2020 Revised Edition. 304 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ParksAndTreesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
Sch | 7 | 7
Sch | 62 | 62
2 | 4(3) | 4(3)
2(e) | (a) | 2(a)
2(e) | (b) | 2(b)
2(e) | (c) | 2(c)
2(e) | (d) | 2(d)
2(e) | 4(1) | 4(1)
2(d) | 16(1) | 16(1)
2(d) | 3 | Sch:Part3
2(d) | the Schedule | Sch
2(d) | 1 | Sch:Part1
2(d) | the Schedule | Sch
2(d) | 2 | Sch:Part2
2(d) | the Schedule | Sch
2(b) | (a) | 2(a)
2(c) | 4(6) | 4(6)
2(c) | 23 | 23
2(b) | 6A | 6A
2(c) | 13(1) | 13(1)
4(5) | (4) | 4(4)
4(6) | 41 | 41
4(6) | 42 | 42
4(6) | (7) | 4(7)
4(6)(c) | 6A | 6A
4(7) | 41 | 41
4(7) | 42 | 42
4(8) | 41 | 41
4(8) | 42 | 42
4(8) | (7) | 4(7)
4(10) | (3)(d) | 4(3)(d)
4(10) | (6) | 4(6)
7(1) | 1 | Sch:Part1
7(1) | the Schedule | Sch
7(2) | 2 | Sch:Part2
7(2) | the Schedule | Sch
8(1) | 12 | 12
8(3) | (1) | 8(1)
8(3) | (2) | 8(2)
8(4) | (1) | 8(1)
8(4) | (2) | 8(2)
8(4)(c) | (a) | 8(4)(a)
8(4)(c) | (b) | 8(4)(b)
9(1) | 12 | 12
9(3) | 12 | 12
9(4) | (1) | 9(1)
9(4) | (2) | 9(2)
9(4) | (3) | 9(3)
9(5) | (1) | 9(1)
9(5) | (2) | 9(2)
9(5) | (3) | 9(3)
9(5)(c) | (a) | 9(5)(a)
9(5)(c) | (b) | 9(5)(b)
10(3) | (1) | 10(1)
10(3) | (2) | 10(2)
10(4) | (1) | 10(1)
10(4) | (2) | 10(2)
10(4)(c) | (a) | 10(4)(a)
10(4)(c) | (b) | 10(4)(b)
11(1) | 8 | 8
11(1) | 9 | 9
11(1) | 10 | 10
11(2) | (1) | 11(1)
11(2)(d) | 8 | 8
11(2)(d) | 9 | 9
11(2)(d) | 10 | 10
11(2)(e) | 8 | 8
11(2)(e) | 9 | 9
11(2)(e) | 10 | 10
12(1) | 8(1) | 8(1)
12(1) | 9(1) | 9(1)
12(1) | (3) | 9(3)
12(3) | 8(1) | 8(1)
12(3) | 9(1) | 9(1)
12(4)(b) | (3)(b) | 12(3)(b)
14(1) | (6) | 14(6)
14(1) | 20 | 20
14(2) | (1) | 14(1)
14(3) | (2) | 14(2)
14(6) | (1) | 14(1)
15(2) | (1) | 15(1)
15(3) | (1) | 15(1)
17(3) | (4) | 17(4)
17(4) | (3) | 17(3)
17(5) | (4) | 17(4)
18(1) | (4) | 18(4)
18(1) | 20 | 20
18(2) | (1) | 18(1)
18(3) | (2) | 18(2)
18(4) | (1) | 18(1)
19(1) | 18 | 18
19(1) | 20 | 20
19(2) | (1) | 19(1)
20(1) | 14(1) | 14(1)
20(1) | 18(1) | 18(1)
20(1) | 19(1) | 19(1)
20(2) | 14(1) | 14(1)
20(2) | 18(1) | 18(1)
20(4) | 14(1) | 14(1)
20(4) | 18(1) | 18(1)
20(4) | 19(1) | 19(1)
20(5)(b) | (4)(b) | 20(4)(b)
21(1) | 14(1) | 14(1)
21(1) | (2) | 14(2)
21(1) | 18(1) | 18(1)
21(1) | (2) | 18(2)
21(1) | 19(1) | 19(1)
21(2) | (1) | 21(1)
21(2) | 14(1) | 14(1)
21(2) | 19(1) | 19(1)
21(2)(b) | 14(1) | 14(1)
21(2)(b) | (2) | 14(2)
21(2)(c) | 19(1) | 19(1)
21(2)(d) | 18(1) | 18(1)
21(2)(d) | (2) | 18(2)
21(2)(d) | 19(1) | 19(1)
21(2)(e) | (a) | 21(2)(a)
21(2)(e) | (b) | 21(2)(b)
21(2)(e) | (c) | 21(2)(c)
21(2)(e) | (d) | 21(2)(d)
23(1) | 22 | 22
23(1) | (6) | 23(6)
23(2) | (1) | 23(1)
23(2) | 22 | 22
23(2) | (3) | 23(3)
23(2) | (3) | 23(3)
23(3) | 22 | 22
23(5) | (3) | 23(3)
24(1) | 32 | 32
24(1) | 22 | 22
24(1) | 23(3) | 23(3)
24(2) | (1) | 24(1)
24(3) | (1) | 24(1)
24(3) | 23 | 23
25(2) | (1) | 25(1)
25(4) | 26 | 26
26(1) | 32 | 32
26(1)(d) | 34 | 34
26(2) | (1) | 26(1)
26(3) | (1) | 26(1)
26(3)(a) | (1) | 26(1)
26(3)(b) | (1) | 26(1)
26(4) | (3) | 26(3)
26(4)(b) | (1) | 26(1)
26(4)(c) | (1) | 26(1)
26(4)(d) | (a) | 26(4)(a)
26(4)(d) | (b) | 26(4)(b)
26(4)(d) | (c) | 26(4)(c)
27(1) | 22 | 22
27(2) | (1) | 27(1)
27(3) | (4) | 27(4)
27(3) | (2) | 27(2)
28(1) | 22 | 22
28(2) | 22 | 22
28(2) | (1) | 28(1)
28(3) | (2) | 28(2)
29(2) | (1) | 29(1)
29(3) | (1) | 29(1)
29(6) | (1) | 29(1)
30(1) | 32 | 32
30(2) | (1) | 30(1)
30(3) | (1) | 30(1)
30(3)(a) | (1) | 30(1)
30(4) | (1) | 30(1)
30(5) | 32 | 32
30(5) | (1) | 30(1)
31(1) | 32 | 32
31(2) | (1) | 31(1)
31(3) | (1) | 31(1)
31(4) | (3) | 31(3)
31(4)(b) | (1) | 31(1)
31(4)(c) | (1) | 31(1)
31(4)(d) | (a) | 31(4)(a)
31(4)(d) | (b) | 31(4)(b)
31(4)(d) | (c) | 31(4)(c)
31(6) | (1) | 31(1)
31(7) | 32 | 32
31(7) | (1) | 31(1)
32(1) | 24 | 24
32(1) | 26 | 26
32(1) | 30 | 30
32(1) | 31 | 31
32(2) | (1)(b) | 32(1)(b)
32(3) | (1) | 32(1)
32(3) | (4) | 32(4)
32(4) | 30(1) | 30(1)
32(4)(a) | 30(1) | 30(1)
32(4)(b) | 30(1) | 30(1)
32(5) | (1)(b) | 32(1)(b)
32(5) | (1)(b) | 32(1)(b)
32(6) | (3) | 32(3)
32(6) | (1)(b) | 32(1)(b)
32(6) | (2) | 32(2)
32(6) | (5) | 32(5)
32(8) | (3) | 32(3)
32(8)(b) | (3) | 32(3)
33(1) | 32 | 32
33(2) | 32 | 32
33(2) | 32(1)(b) | 32(1)(b)
33(2) | 32(3) | 32(3)
33(3) | 32(8) | 32(8)
34(2) | (1) | 34(1)
35(1) | 32(2)(a) | 32(2)(a)
35(1)(a) | 32 | 32
35(2) | (1) | 35(1)
35(3) | (1)(b) | 35(1)(b)
36(1) | 32 | 32
37A(2) | (1) | 37A(1)
37A(3) | (2) | 37A(2)
38(2) | (1) | 38(1)
39(2) | (1) | 39(1)
39(3) | (1) | 39(1)
39(4) | (3) | 39(3)
40(4)(b) | (3) | 40(3)
41(2)(a) | (1) | 41(1)
41(2)(b) | (1) | 41(1)
41(3) | (2) | 41(2)
41(4) | (1) | 41(1)
41(4) | (3) | 41(3)
41(4) | 4(7) | 4(7)
41(5) | (3) | 41(3)
41A(2) | (1)(a) | 41A(1)(a)
41A(4) | (1)(b) | 41A(1)(b)
45(3) | (1) | 45(1)
45(4) | (3) | 45(3)
46(1)(a)(i) | 15(1) | 15(1)
46(1)(a)(ii) | 11(1) | 11(1)
46(1)(a)(ii) | 21(1) | 21(1)
46(1)(a)(ii) | 26(3) | 26(3)
46(1)(a)(ii) | 31(3) | 31(3)
46(1)(a)(iii) | 24(3) | 24(3)
46(1)(a)(iii) | 28(3) | 28(3)
46(1)(a)(iii) | 30(3) | 30(3)
46(1)(a)(iii) | 37 | 37
46(1)(a)(iv) | 25(2) | 25(2)
46(1)(a)(iv) | 37A(2) | 37A(2)
46(1)(a)(v) | 27(1) | 27(1)
46(1)(b) | 12 | 12
46(1)(b) | 20 | 20
46(1)(b) | 32 | 32
46(2) | (1) | 46(1)
46(3) | (1)(a) | 46(1)(a)
46(4) | (1) | 46(1)
46(5) | (4) | 46(4)
46(5) | (1) | 46(1)
46(6)(b) | (1) | 46(1)
46(7) | (4) | 46(4)
46(9) | (8) | 46(8)
46(9) | 48 | 48
46(10) | (9) | 46(9)
46(10) | (1) | 46(1)
46(10) | (4) | 46(4)
47(2) | (1) | 47(1)
49(2) | (1) | 49(1)
51(2) | (1) | 51(1)
51(3) | (1) | 51(1)
54(1) | 14(1) | 14(1)
54(1) | (2) | 14(2)
54(1) | 18(1) | 18(1)
54(1) | (2) | 18(2)
54(1) | 27(2) | 27(2)
54(1)(b)(ii) | (i) | 54(1)(b)(i)
54(1)(b)(iii) | (i) | 54(1)(b)(i)
54(2) | 14(2) | 14(2)
54(2) | 18(2) | 18(2)
54(2) | 27(3) | 27(3)
54(2) | (1)(b)(ii) | 54(1)(b)(ii)
54(2) | (iii) | 54(1)(b)(iii)
56(1)(a) | 15(1) | 15(1)
56(1)(b) | 11(1) | 11(1)
56(1)(b) | 21(1) | 21(1)
56(1)(b) | 26(3) | 26(3)
56(1)(b) | 31(3) | 31(3)
56(1)(c) | 24(3) | 24(3)
56(1)(c) | 28(3) | 28(3)
56(1)(c) | 30(3) | 30(3)
56(1)(c) | 37 | 37
56(1)(d) | 25(2) | 25(2)
56(1)(d) | 37A(2) | 37A(2)
56(1)(e) | 27(1) | 27(1)
56(1)(f) | 12 | 12
56(1)(f) | 20 | 20
56(1)(f) | 32 | 32
56(2) | (1) | 56(1)
57 | 51(4) | 51(4)
59(2) | (1) | 59(1)
59(5) | (1) | 59(1)
62(1) | the Schedule | Sch
62(2) | (1) | 62(1)
63(2) | (1) | 63(1)
63(2)(a)(viii) | 42 | 42
64(1)(c) | 4(1) | 4(1)
64(1)(c) | 4(3) | 4(3)
64(1)(c) | 4(6) | 4(6)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Planning Act 1998. -/
noncomputable def toPlanningAct : Tree Ref := refs% "
2(e) | 5 | 5
2(e) | 3 | Part3
32(4)(b) | 21(6) | 21(6)
32(7)(a) | 20 | 20"

theorem toPlanningAct_checked : Checked provisions PlanningAct.provisions toPlanningAct .nil :=
  checked PlanningAct.sorted (by decide +kernel)

/-- To Road Traffic Act 1961. -/
noncomputable def toRoadTrafficAct : Tree Ref := refs% "
2(c) | 28 | 28"

theorem toRoadTrafficAct_checked : Checked provisions RoadTrafficAct.provisions toRoadTrafficAct .nil :=
  checked RoadTrafficAct.sorted (by decide +kernel)

/-- To Land Transport Authority of Singapore Act 1995. -/
noncomputable def toLandTransportAuthorityOfSingaporeAct : Tree Ref := refs% "
2(b) | 3 | 3"

theorem toLandTransportAuthorityOfSingaporeAct_checked : Checked provisions LandTransportAuthorityOfSingaporeAct.provisions toLandTransportAuthorityOfSingaporeAct .nil :=
  checked LandTransportAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Street Works Act 1995. -/
noncomputable def toStreetWorksAct : Tree Ref := refs% "
31(1)(b) | 26 | 26"

theorem toStreetWorksAct_checked : Checked provisions StreetWorksAct.provisions toStreetWorksAct .nil :=
  checked StreetWorksAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
64(1)(b) | 3(2) | earlierLaw
64(1)(c) | 3(5) | earlierLaw"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨576, 302, 0, 2, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPlanningAct.size + toRoadTrafficAct.size + toLandTransportAuthorityOfSingaporeAct.size + toStreetWorksAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPlanningAct_checked
#print axioms toRoadTrafficAct_checked
#print axioms toLandTransportAuthorityOfSingaporeAct_checked
#print axioms toStreetWorksAct_checked

end Law.ParksAndTreesAct
