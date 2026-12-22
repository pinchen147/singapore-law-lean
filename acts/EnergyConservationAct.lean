import Law
import Tables.EnergyConservationAct
import Tables.PublicUtilitiesAct
import Tables.RoadTrafficAct
import Tables.WorkplaceSafetyAndHealthAct
import Tables.EnvironmentalProtectionAndManagementAct
import Tables.BuildingControlAct
import Tables.NationalEnvironmentAgencyAct
import Tables.CivilAviationAuthorityOfSingaporeAct
import Tables.LandTransportAuthorityOfSingaporeAct
import Tables.MaritimeAndPortAuthorityOfSingaporeAct
/-! Energy Conservation Act 2012. 2020 Revised Edition. 306 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.EnergyConservationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 71 | 71
Sch | 76(1) | 76(1)
2(b) | (a) | 2(a)
2(b)(iv) | 6(2) | 6(2)
2(b)(iv) | 22 | 22
2(b)(iv) | 45 | 45
2(d) | 4 | Part4
2(d) | 7 | 7
2(d) | 7(1)(a) | 7(1)(a)
2(d) | (2)(a) | 7(2)(a)
2(d) | (3)(a) | 7(3)(a)
3(2) | (1)(b) | 3(1)(b)
4(4) | (1) | 4(1)
4(4) | (1)(a) | 4(1)(a)
4(4) | (c) | 4(1)(c)
4(5) | (2) | 4(2)
4(5) | (2)(b) | 4(2)(b)
5(1) | (2) | 5(2)
6(1) | 4 | Part4
7(1)(c) | (a) | 7(1)(a)
7(2)(c) | (a) | 7(2)(a)
7(3)(c) | (a) | 7(3)(a)
8(a) | 6(2) | 6(2)
8(b) | 7(1)(a) | 7(1)(a)
8(b) | (2)(a) | 7(2)(a)
8(b) | (3)(a) | 7(3)(a)
9(1)(c) | 6(2) | 6(2)
9(1)(d) | 7(1)(a) | 7(1)(a)
9(1)(d) | (2)(a) | 7(2)(a)
9(1)(d) | (3)(a) | 7(3)(a)
9(2) | 1 | Part3Div1
10 | 11 | 11
10(b) | 13(2) | 13(2)
10(b) | 13(2) | 13(2)
10(b) | 11 | 11
12(2) | (1) | 12(1)
12(3) | (1) | 12(1)
12(3)(a) | (4) | 12(4)
12(3)(a) | 31B(1) | 31B(1)
12(4) | (3) | 12(3)
12(5) | 77 | 77
12(5) | (1) | 12(1)
12(5)(a)(ii) | (4) | 12(4)
12(5)(b) | (a) | 12(5)(a)
12(5)(b) | (4) | 12(4)
12(6) | (5) | 12(5)
12(6) | 77 | 77
12(6) | (1) | 12(1)
12(6)(e) | (4) | 12(4)
12A(1) | 12 | 12
12A(2) | (1) | 12A(1)
13(1)(b) | 12 | 12
15(1) | 16 | 16
15(2) | 16 | 16
16(2)(c)(ii) | 12(2) | 12(2)
16(2)(c)(ii) | 12(4)(b) | 12(4)(b)
16(3)(b) | 12(4) | 12(4)
16(3)(b) | 31B(1) | 31B(1)
16(4) | (2) | 16(2)
16(4) | (3) | 16(3)
16(5) | (1)(b) | 16(1)(b)
16(5) | (3) | 16(3)
17(1)(a) | 13(2) | 13(2)
17(1)(b) | 15(4) | 15(4)
17(1)(c) | 13(2) | 13(2)
17(1)(c) | 15(4) | 15(4)
17(1)(d) | 16(2) | 16(2)
17(1)(d) | 16(3) | 16(3)
17(3) | (2) | 17(2)
17(4) | (1) | 17(1)
17(4)(a) | 13(2) | 13(2)
17(4)(a) | 15(4) | 15(4)
17(4)(b) | 16(2) | 16(2)
17(4)(c) | 16(3) | 16(3)
18(1) | 78 | 78
18(2) | (1) | 18(1)
18(2)(b) | (a) | 18(2)(a)
18(2)(c) | (1) | 18(1)
18(3) | (1) | 18(1)
18(3) | (2) | 18(2)
19(2) | (1) | 19(1)
20(a) | 13(1) | 13(1)
20(a) | 15(3) | 15(3)
20(c) | 19 | 19
21 | 23 | 23
21 | 22 | 22
21 | 4 | Part4
22(1)(b) | 23 | 23
22(2) | (1) | 22(1)
23(1) | 22(1) | 22(1)
23(3) | 25 | 25
24(2) | 25 | 25
25(1)(a) | (b) | 25(1)(b)
25(2) | (1) | 25(1)
25(3) | (2) | 25(2)
26(2) | (1)(a) | 26(1)(a)
26A(2) | (1)(b) | 26A(1)(b)
26A(2)(a) | (1)(a) | 26A(1)(a)
26A(2)(b) | 78(2)(d) | 78(2)(d)
26A(2)(b) | (1) | 26A(1)
26A(3) | (1) | 26A(1)
26A(4) | 27B(3) | 27B(3)
26B(2) | (1) | 26B(1)
26B(3)(a) | (2)(a) | 26B(2)(a)
26B(4) | (2) | 26B(2)
26B(4) | (3) | 26B(3)
27(2) | (1) | 27(1)
27A(1)(b) | (a) | 27A(1)(a)
27A(2) | (1) | 27A(1)
27B(1)(b) | (a) | 27B(1)(a)
27B(2) | (1) | 27B(1)
28(2) | 78(2)(d) | 78(2)(d)
28(2) | (1) | 28(1)
28(3) | (1) | 28(1)
29(1) | 78 | 78
29(1)(b) | 4 | Part4
29(2) | (1) | 29(1)
29(2)(b) | (a) | 29(2)(a)
29(2)(b) | (1) | 29(1)
29(2)(c) | (1) | 29(1)
29(3) | (1) | 29(1)
29(3) | (2) | 29(2)
30(1) | 31B | 31B
30(1)(a)(i) | 27(1) | 27(1)
30(1)(a)(ii) | 29 | 29
30(1)(a)(iii) | 28 | 28
30(4) | (1) | 30(1)
30(4)(b)(i) | (1) | 30(1)
30(5) | (1) | 30(1)
30(5) | (2) | 30(2)
30(5) | (3) | 30(3)
30(5) | (4) | 30(4)
31(b) | (a) | 31(a)
31(c) | (a) | 31(a)
31A(1) | 78 | 78
31A(3) | (2) | 31A(2)
31B(1) | 12 | 12
31B(2) | 26A | 26A
31B(2) | 26B | 26B
31B(2) | 27A | 27A
31B(2) | 27B | 27B
31B(2) | 28 | 28
31B(3) | (2) | 31B(2)
31B(3) | 26B | 26B
31B(4) | 27 | 27
31B(4) | 30 | 30
32(1) | 26A(3) | 26A(3)
32(1) | 26A(1)(b) | 26A(1)(b)
32(1) | 26B(2)(b) | 26B(2)(b)
32(1) | (3)(b) | 26B(3)(b)
32(2) | (1)(b) | 32(1)(b)
32(2)(a) | 27(2) | 27(2)
32(2)(a) | 27(1) | 27(1)
32(2)(b) | 28(3) | 28(3)
32(2)(c) | 29(3) | 29(3)
32(2)(d) | 31A(3) | 31A(3)
32(3) | 26A(3) | 26A(3)
32(3) | 26A(1)(a) | 26A(1)(a)
32(4) | 26B(4) | 26B(4)
32(4) | 26B(2)(a) | 26B(2)(a)
32(4) | (3)(a) | 26B(3)(a)
32(5) | 31 | 31
33(b) | 34 | 34
33(b) | 35 | 35
33(b) | 36 | 36
34(1) | 33 | 33
34(2) | (1) | 34(1)
34(2)(b) | (a) | 34(2)(a)
35(1) | 33 | 33
35(2)(a) | (1) | 35(1)
35(4) | (1) | 35(1)
35(4) | 26B | 26B
35(5) | (1) | 35(1)
36(1) | 33 | 33
36(2) | (1) | 36(1)
39 | 40 | 40
41(1) | 40 | 40
41(1)(a)(ii) | 62 | 62
41(2) | (1)(a)(ii) | 41(1)(a)(ii)
41(3) | (1)(a)(ii) | 41(1)(a)(ii)
42(1) | 40 | 40
42(2) | (1) | 42(1)
43(a) | 41 | 41
43(c) | 42 | 42
44 | 45 | 45
45(2) | (1) | 45(1)
46(2) | (1)(a) | 46(1)(a)
47(1) | (2) | 47(2)
47(2) | (1) | 47(1)
47(4)(b) | (3)(a) | 47(3)(a)
48(1)(a) | 47 | 47
48(1)(a) | 49 | 49
48(2)(a) | (1) | 48(1)
48(2)(b) | (1) | 48(1)
48(4) | (1) | 48(1)
48(4) | (2) | 48(2)
48(4) | (3) | 48(3)
49(1) | (3) | 49(3)
49(1) | (2) | 49(2)
49(3) | (1) | 49(1)
49(3) | (1) | 49(1)
49(5) | (1) | 49(1)
49(5) | (4) | 49(4)
50(1) | (5) | 50(5)
50(1)(a)(i) | 47 | 47
50(1)(a)(ii) | 48 | 48
50(1)(a)(iii) | 49 | 49
50(4) | (1) | 50(1)
50(4)(b)(i) | (1) | 50(1)
50(5) | (1) | 50(1)
50(5) | (1) | 50(1)
50(6) | (1) | 50(1)
50(6) | (2) | 50(2)
50(6) | (3) | 50(3)
50(6) | (4) | 50(4)
51 | 50 | 50
52 | 47 | 47
52 | 48 | 48
52 | 49 | 49
52 | 50 | 50
53(b) | 54 | 54
53(b) | 55 | 55
53(b) | 56 | 56
54(1) | 53 | 53
54(2) | (1) | 54(1)
54(2)(b) | (a) | 54(2)(a)
55(1)(c) | (a) | 55(1)(a)
55(1)(c) | (b) | 55(1)(b)
55(1)(e) | (a) | 55(1)(a)
55(1)(e) | (b) | 55(1)(b)
55(1)(e) | 53 | 53
55(1)(e) | 54 | 54
55(2) | (1) | 55(1)
56(1) | 53 | 53
56(2) | (1) | 56(1)
57(4) | (1)(b) | 57(1)(b)
62(2) | (1) | 62(1)
62(2)(a) | 40 | 40
62(2)(b) | 40 | 40
62(2)(e) | 47 | 47
62(2)(f) | 47 | 47
62(2)(f) | 49 | 49
62(2)(g) | 49 | 49
63(1) | 62 | 62
63(2) | (1) | 63(1)
63(3) | (1) | 63(1)
64(1) | 4 | Part4
64(2) | (1) | 64(1)
64(3) | (2) | 64(2)
65(2) | (1) | 65(1)
65(3) | (2) | 65(2)
66(1) | 4 | Part4
66(4) | (1)(b) | 66(1)(b)
67(2) | (1)(a) | 67(1)(a)
67(3) | (1)(b) | 67(1)(b)
68(2)(a) | (1) | 68(1)
70(3) | (2) | 70(2)
71(b) | the Schedule | Sch
72(2) | (1) | 72(1)
73(2) | (3) | 73(3)
73(2) | (1) | 73(1)
73(3) | (1) | 73(1)
74(1) | 4 | Part4
76(1) | the Schedule | Sch
76(2) | (1) | 76(1)
76(3) | (1) | 76(1)
77(a) | 4 | Part4
77(b) | 4 | Part4
78(1) | 4 | Part4
78(2) | (1) | 78(1)
78(2)(b) | 4 | Part4
78(2)(c) | 4 | Part4
78(2)(d) | 4 | Part4
78(2)(e) | (d) | 78(2)(d)
78(2)(e) | 4 | Part4
78(2)(f) | 4 | Part4
78(2)(g) | 4 | Part4
78(2)(h) | 28 | 28
78(2)(i) | 4 | Part4
78(2)(j) | 3 | Part3
78(2)(k) | 4 | Part4
78(2)(l) | 4 | Part4
78(3)(b) | (2)(e) | 78(2)(e)
78(4) | 4 | Part4
79(1) | 78 | 78
79(2) | (1) | 79(1)
79(3) | (1) | 79(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Public Utilities Act 2001. -/
noncomputable def toPublicUtilitiesAct : Tree Ref := refs% "
Sch:7 | 3 | 3"

theorem toPublicUtilitiesAct_checked : Checked provisions PublicUtilitiesAct.provisions toPublicUtilitiesAct .nil :=
  checked PublicUtilitiesAct.sorted (by decide +kernel)

/-- To Road Traffic Act 1961. -/
noncomputable def toRoadTrafficAct : Tree Ref := refs% "
2(c) | Second | Sch2
39 | 11AA | 11AA"

theorem toRoadTrafficAct_checked : Checked provisions RoadTrafficAct.provisions toRoadTrafficAct .nil :=
  checked RoadTrafficAct.sorted (by decide +kernel)

/-- To Workplace Safety and Health Act 2006. -/
noncomputable def toWorkplaceSafetyAndHealthAct : Tree Ref := refs% "
2(d) | 5 | 5"

theorem toWorkplaceSafetyAndHealthAct_checked : Checked provisions WorkplaceSafetyAndHealthAct.provisions toWorkplaceSafetyAndHealthAct .nil :=
  checked WorkplaceSafetyAndHealthAct.sorted (by decide +kernel)

/-- To Environmental Protection and Management Act 1999. -/
noncomputable def toEnvironmentalProtectionAndManagementAct : Tree Ref := refs% "
26A(1) | 33 | 33"

theorem toEnvironmentalProtectionAndManagementAct_checked : Checked provisions EnvironmentalProtectionAndManagementAct.provisions toEnvironmentalProtectionAndManagementAct .nil :=
  checked EnvironmentalProtectionAndManagementAct.sorted (by decide +kernel)

/-- To Building Control Act 1989. -/
noncomputable def toBuildingControlAct : Tree Ref := refs% "
26A(2)(a) | 8 | 8
26A(2)(a) | 11 | 11"

theorem toBuildingControlAct_checked : Checked provisions BuildingControlAct.provisions toBuildingControlAct .nil :=
  checked BuildingControlAct.sorted (by decide +kernel)

/-- To National Environment Agency Act 2002. -/
noncomputable def toNationalEnvironmentAgencyAct : Tree Ref := refs% "
71 | 47 | 47"

theorem toNationalEnvironmentAgencyAct_checked : Checked provisions NationalEnvironmentAgencyAct.provisions toNationalEnvironmentAgencyAct .nil :=
  checked NationalEnvironmentAgencyAct.sorted (by decide +kernel)

/-- To Civil Aviation Authority of Singapore Act 2009. -/
noncomputable def toCivilAviationAuthorityOfSingaporeAct : Tree Ref := refs% "
71 | 14 | 14"

theorem toCivilAviationAuthorityOfSingaporeAct_checked : Checked provisions CivilAviationAuthorityOfSingaporeAct.provisions toCivilAviationAuthorityOfSingaporeAct .nil :=
  checked CivilAviationAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Land Transport Authority of Singapore Act 1995. -/
noncomputable def toLandTransportAuthorityOfSingaporeAct : Tree Ref := refs% "
71 | 41 | 41"

theorem toLandTransportAuthorityOfSingaporeAct_checked : Checked provisions LandTransportAuthorityOfSingaporeAct.provisions toLandTransportAuthorityOfSingaporeAct .nil :=
  checked LandTransportAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Maritime and Port Authority of Singapore Act 1996. -/
noncomputable def toMaritimeAndPortAuthorityOfSingaporeAct : Tree Ref := refs% "
71 | 98 | 98"

theorem toMaritimeAndPortAuthorityOfSingaporeAct_checked : Checked provisions MaritimeAndPortAuthorityOfSingaporeAct.provisions toMaritimeAndPortAuthorityOfSingaporeAct .nil :=
  checked MaritimeAndPortAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
16(2)(c)(i) | 12(2) | earlierVersion
32(2)(a) | 27(1) | earlierVersion
32(2)(b) | 29(1) | earlierVersion
32(2)(c) | 28(1) | earlierVersion
32(2)(c) | (2) | earlierVersion
32(2)(c) | (3) | earlierVersion
32(2)(d) | 27(4)(a) | earlierVersion
39 | rule 3D | subsidiary"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨720, 298, 0, 8, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPublicUtilitiesAct.size + toRoadTrafficAct.size + toWorkplaceSafetyAndHealthAct.size + toEnvironmentalProtectionAndManagementAct.size + toBuildingControlAct.size + toNationalEnvironmentAgencyAct.size + toCivilAviationAuthorityOfSingaporeAct.size + toLandTransportAuthorityOfSingaporeAct.size + toMaritimeAndPortAuthorityOfSingaporeAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPublicUtilitiesAct_checked
#print axioms toRoadTrafficAct_checked
#print axioms toWorkplaceSafetyAndHealthAct_checked
#print axioms toEnvironmentalProtectionAndManagementAct_checked
#print axioms toBuildingControlAct_checked
#print axioms toNationalEnvironmentAgencyAct_checked
#print axioms toCivilAviationAuthorityOfSingaporeAct_checked
#print axioms toLandTransportAuthorityOfSingaporeAct_checked
#print axioms toMaritimeAndPortAuthorityOfSingaporeAct_checked

end Law.EnergyConservationAct
