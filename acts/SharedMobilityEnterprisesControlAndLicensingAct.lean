import Law
import Tables.SharedMobilityEnterprisesControlAndLicensingAct
import Tables.ParkingPlacesAct
import Tables.CompaniesAct
import Tables.RoadTrafficAct
import Tables.StreetWorksAct
import Tables.ActiveMobilityAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.LandTransportAuthorityOfSingaporeAct
import Tables.CriminalProcedureCode
import Tables.PenalCode
import Tables.InterpretationAct
/-! Shared Mobility Enterprises (Control and Licensing) Act 2020. 2020 Revised Edition. 305 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SharedMobilityEnterprisesControlAndLicensingAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 53 | 53
Sch:1(b) | 29 | 29
Sch:2(b) | 25 | 25
Sch:3 | 29 | 29
Sch:3 | 30 | 30
Sch:3(b) | 51(5) | 51(5)
Sch:4(b) | 51(5) | 51(5)
Sch:5(b) | 24(1) | 24(1)
2(1) | 7 | 7
2(1)(b) | 17(1) | 17(1)
2(1)(b) | 18 | 18
2(1)(b) | 3 | Part3
2(1)(c) | (a) | 2(1)(a)
2(1)(c) | (b) | 2(1)(b)
2(1)(c) | (c) | 2(1)(c)
2(1)(b) | 48 | 48
2(1)(a) | 29(1) | 29(1)
2(1)(a) | (2) | 29(2)
2(1)(b) | 30(2) | 30(2)
2(1)(c) | 26 | 26
2(1)(b) | 3 | 3
2(1)(b) | 24 | 24
3(1)(a)(iv) | (i) | 3(1)(a)(i)
3(1)(a)(iv) | (ii) | 3(1)(a)(ii)
3(1)(a)(iv) | (iii) | 3(1)(a)(iii)
3(1)(b) | (a)(i) | 3(1)(a)(i)
3(1)(b) | (ii) | 3(1)(a)(ii)
3(1)(b) | (iii) | 3(1)(a)(iii)
3(3) | (2) | 3(2)
8(1)(b) | 47 | 47
8(2) | (1) | 8(1)
8(3) | (1) | 8(1)
8(4)(a) | 29 | 29
8(4)(b) | 29 | 29
9(1)(b) | 47 | 47
9(2) | (1) | 9(1)
9(3) | (1) | 9(1)
10(4)(b) | (5) | 10(5)
10(7) | (6) | 10(6)
11(1) | 10 | 10
11(3) | (2)(i) | 11(2)(i)
11(3)(b) | 29 | 29
11(3)(b) | 30 | 30
11(3)(e) | (d) | 11(3)(d)
11(4) | (2) | 11(2)
11(4) | (3) | 11(3)
11(5) | (1) | 11(1)
11(5) | 14(2) | 14(2)
11(5) | (3) | 14(3)
11(5) | (4) | 14(4)
12(1) | 29 | 29
12(3) | (2) | 12(2)
13(2)(g)(ii) | (i) | 13(2)(g)(i)
13(3) | (2)(j) | 13(2)(j)
14(3) | (2) | 14(2)
14(4)(a) | (3)(a) | 14(3)(a)
14(4)(b) | (3)(b) | 14(3)(b)
14(4)(c) | (2)(b) | 14(2)(b)
14(4)(c) | (2) | 14(2)
15(1) | 13(2)(b) | 13(2)(b)
15(2) | (1) | 15(1)
15(3) | (1) | 15(1)
15(4) | (1) | 15(1)
15(5) | (1) | 15(1)
15(5)(a) | (1) | 15(1)
15(6) | 11(2) | 11(2)
15(6) | (3) | 11(3)
15(6) | (4) | 11(4)
15(6) | (5) | 11(5)
15(6) | 13(2)(i) | 13(2)(i)
15(6) | (1) | 15(1)
15(7) | (1) | 15(1)
15(8) | (7) | 15(7)
16(2) | (1) | 16(1)
16(2) | 14(2) | 14(2)
16(2) | (3) | 14(3)
16(2) | (4) | 14(4)
16(3)(c) | (1) | 16(1)
17(1) | 3 | Part3
17(3) | (1) | 17(1)
17(4) | (1) | 17(1)
18(1) | 17 | 17
18(2) | 17(1) | 17(1)
18(2) | (3) | 18(3)
18(3) | (2) | 18(2)
18(4) | (1) | 18(1)
18(4) | (2) | 18(2)
19(1) | 17(1) | 17(1)
19(1) | 18 | 18
20(2) | 29 | 29
21(1)(b) | (a) | 21(1)(a)
21(1)(d) | (a) | 21(1)(a)
21(2) | (1) | 21(1)
21(3)(a) | (1) | 21(1)
21(3)(a) | (2) | 21(2)
21(4) | (1)(b) | 21(1)(b)
22(2) | 17 | 17
22(2) | 18 | 18
22(3) | (1) | 22(1)
22(3) | (2) | 22(2)
22(3)(a) | (1) | 22(1)
22(3)(a) | (2) | 22(2)
22(3)(b) | (1) | 22(1)
22(3)(b) | (2) | 22(2)
22(3)(c) | (1) | 22(1)
22(3)(c) | (2) | 22(2)
22(4) | (3) | 22(3)
23(1) | (4) | 23(4)
23(2) | (1) | 23(1)
23(2)(b) | (4) | 23(4)
23(3) | (1) | 23(1)
23(3)(b) | (4) | 23(4)
23(4)(b) | 25 | 25
23(5) | (4) | 23(4)
23(5) | (1) | 23(1)
23(6) | (5) | 23(5)
23(6) | (4) | 23(4)
23(7) | (5) | 23(5)
24(1)(c) | (a) | 24(1)(a)
24(1)(c) | (b) | 24(1)(b)
24(1)(c) | (2) | 24(2)
24(1)(c) | (3) | 24(3)
24(2) | (1) | 24(1)
24(5) | (1) | 24(1)
24(5)(b) | (a) | 24(5)(a)
24(6) | (5) | 24(5)
24(8) | (9) | 24(9)
25(2) | (1) | 25(1)
25(3)(a) | 23(4)(b) | 23(4)(b)
25(5) | (1) | 25(1)
25(6) | (5) | 25(5)
25(6)(b) | (5) | 25(5)
25(7) | (5)(b) | 25(5)(b)
25(8) | (7) | 25(7)
26(1) | (2) | 26(2)
26(1) | (3) | 26(3)
26(1) | (4) | 26(4)
26(1) | (5) | 26(5)
26(2)(c) | 47 | 47
26(4) | (5) | 26(5)
27(2) | 46 | 46
27(3)(a) | 46 | 46
27(5) | (4) | 27(4)
27(6)(a) | (2) | 27(2)
27(6)(b) | (3)(a) | 27(3)(a)
27(6)(c) | (3)(b) | 27(3)(b)
27(6)(c) | (3)(b) | 27(3)(b)
28(3) | (2) | 28(2)
29(1) | 31 | 31
29(1)(a)(iv) | 25 | 25
29(1)(a)(iv) | (2)(c) | 29(2)(c)
29(1)(a)(iv) | (e) | 29(2)(e)
29(1)(a)(iv) | (g) | 29(2)(g)
29(1)(g) | 12 | 12
29(2) | (1) | 29(1)
29(2)(c)(i) | (1)(a) | 29(1)(a)
29(2)(e) | (6) | 29(6)
29(5) | (1)(c) | 29(1)(c)
29(6) | (2)(e) | 29(2)(e)
30(1) | 31 | 31
30(1) | 29 | 29
30(1)(a) | (2) | 30(2)
30(1)(a) | 29(1) | 29(1)
30(1)(b) | 13(2)(i) | 13(2)(i)
30(2) | 29(1) | 29(1)
30(2)(b)(i) | 29(1)(a) | 29(1)(a)
30(2)(c) | (4) | 30(4)
30(4) | (2)(c) | 30(2)(c)
30(5) | 29(4) | 29(4)
30(5) | (5) | 29(5)
31(1) | 29(1) | 29(1)
31(1) | (2) | 29(2)
31(1) | 30(2) | 30(2)
31(1)(b) | 29(1) | 29(1)
31(1)(b) | (2) | 29(2)
31(1)(b) | 30(2) | 30(2)
31(2) | (1)(c) | 31(1)(c)
31(2) | 29(1) | 29(1)
31(2) | (2) | 29(2)
31(2) | 30(2) | 30(2)
31(3) | (2) | 31(2)
31(4) | 39 | 39
31(4) | 29(1) | 29(1)
31(4) | 29(2) | 29(2)
31(4) | 30(2) | 30(2)
31(4) | (3) | 31(3)
31(5) | 29 | 29
31(6) | 29(2) | 29(2)
31(6) | 30(2) | 30(2)
33(1) | (2) | 33(2)
33(1)(h) | (g)(i) | 33(1)(g)(i)
33(1)(i) | 32 | 32
33(2) | (1) | 33(1)
33(3) | (2) | 33(2)
33(3) | 32 | 32
33(4) | (1)(f) | 33(1)(f)
33(5) | (1)(g) | 33(1)(g)
33(6) | (1)(i) | 33(1)(i)
33(8)(c) | (a) | 33(8)(a)
33(8)(c) | (b) | 33(8)(b)
34(1)(f) | 32 | 32
34(2) | (1)(f) | 34(1)(f)
34(3) | (1)(f) | 34(1)(f)
35(1)(a) | 32 | 32
35(2) | (1) | 35(1)
35(3) | (1) | 35(1)
36(1) | 33(1) | 33(1)
36(1) | 34(1) | 34(1)
36(1) | 35(1) | 35(1)
36(2)(a) | 33(1)(i) | 33(1)(i)
36(2)(a) | 34(1)(f) | 34(1)(f)
36(2)(a) | 35(1) | 35(1)
36(2)(b) | 33(1)(i) | 33(1)(i)
36(2)(b) | 34(1)(f) | 34(1)(f)
36(2)(b) | 35(1) | 35(1)
36(3) | (1) | 36(1)
36(4) | (1) | 36(1)
38(a) | 11 | 11
38(b) | 13 | 13
38(c) | 14 | 14
38(d) | 15(5)(b) | 15(5)(b)
38(e) | 15(5)(a) | 15(5)(a)
38(f) | 16 | 16
38(g) | 25 | 25
38(g) | 25(3) | 25(3)
38(h) | 29(1) | 29(1)
38(i) | 29(2) | 29(2)
38(i) | 30(2) | 30(2)
38(a) | (a) | 38(a)
38(b) | (b) | 38(b)
38(b) | (c) | 38(c)
38(b) | (d) | 38(d)
38(b) | (e) | 38(e)
38(b) | (f) | 38(f)
38(c) | (g) | 38(g)
38(c) | (h) | 38(h)
38(c) | (i) | 38(i)
39(2)(a) | 14 | 14
39(3) | (2) | 39(2)
39(6) | (5) | 39(5)
40 | 39 | 39
42(1)(a) | 11 | 11
42(1)(b) | 12 | 12
42(1)(c) | 17(1) | 17(1)
42(1)(c) | 18 | 18
42(1)(d) | 29(2) | 29(2)
42(1)(d) | 30(2) | 30(2)
42(2)(a) | 11 | 11
42(2)(b) | 12 | 12
42(2)(c) | 17(1) | 17(1)
42(2)(c) | 18 | 18
42(2)(d) | 29(2) | 29(2)
42(2)(d) | 30(2) | 30(2)
42(2)(e) | (1) | 42(1)
43(3) | (2) | 43(2)
43(5) | (2) | 43(2)
44(3) | (2) | 44(2)
44(5) | (2) | 44(2)
44(6)(b) | 43 | 43
46(6)(d) | (5)(b) | 46(5)(b)
46(6)(d) | (5)(b) | 46(5)(b)
50(2) | (a)(ii) | 3(1)(a)(ii)
50(2) | (iii) | 3(1)(a)(iii)
50(2) | (iv) | 3(1)(a)(iv)
50(2) | 3(1) | 3(1)
50(2)(a) | 17 | 17
50(2)(b) | 3 | Part3
50(3) | the Schedule | Sch
50(4) | the Schedule | Sch"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
Sch | 53 | 53 | spent
Sch:3(b) | 51(5) | 51(5) | spent
Sch:4(b) | 51(5) | 51(5) | spent"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Parking Places Act 1974. -/
noncomputable def toParkingPlacesAct : Tree Ref := refs% "
Sch:1(a) | 3 | Part3
Sch:2(a) | 8O | 8O
Sch:3(b) | 8P | 8P
Sch:4(a) | 8R | 8R
Sch:4(b) | 8R | 8R
Sch:5(a) | 8N | 8N
11(3)(c) | 3 | Part3"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toParkingPlacesActMissing : Tree Ref := refs% "
Sch:2(a) | 8O | 8O | old law on purpose
Sch:3(b) | 8P | 8P | old law on purpose
Sch:4(a) | 8R | 8R | old law on purpose
Sch:4(b) | 8R | 8R | old law on purpose
Sch:5(a) | 8N | 8N | old law on purpose"

theorem toParkingPlacesAct_checked : Checked provisions ParkingPlacesAct.provisions toParkingPlacesAct toParkingPlacesActMissing :=
  checked ParkingPlacesAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2(1)(b) | 4(1) | 4(1)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Road Traffic Act 1961. -/
noncomputable def toRoadTrafficAct : Tree Ref := refs% "
2(1)(c) | 2(1) | 2(1)
25(3)(b)(ii) | 5A | 5A"

theorem toRoadTrafficAct_checked : Checked provisions RoadTrafficAct.provisions toRoadTrafficAct .nil :=
  checked RoadTrafficAct.sorted (by decide +kernel)

/-- To Street Works Act 1995. -/
noncomputable def toStreetWorksAct : Tree Ref := refs% "
11(3)(d)(iii) | 32A | 32A"

theorem toStreetWorksAct_checked : Checked provisions StreetWorksAct.provisions toStreetWorksAct .nil :=
  checked StreetWorksAct.sorted (by decide +kernel)

/-- To Active Mobility Act 2017. -/
noncomputable def toActiveMobilityAct : Tree Ref := refs% "
11(3)(d)(iii) | 23B | 23B
11(3)(d)(iii) | 28 | 28
11(3)(d)(iii) | 58A | 58A
25(3)(b)(i) | 21 | 21
25(3)(b)(i) | 22 | 22
29(1)(e)(ii) | 23B | 23B
29(1)(e)(ii) | 28 | 28
29(1)(e)(ii) | 58A | 58A"

theorem toActiveMobilityAct_checked : Checked provisions ActiveMobilityAct.provisions toActiveMobilityAct .nil :=
  checked ActiveMobilityAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
29(5) | 125(2) | 125(2)"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Land Transport Authority of Singapore Act 1995. -/
noncomputable def toLandTransportAuthorityOfSingaporeAct : Tree Ref := refs% "
32(2) | 39 | 39"

theorem toLandTransportAuthorityOfSingaporeAct_checked : Checked provisions LandTransportAuthorityOfSingaporeAct.provisions toLandTransportAuthorityOfSingaporeAct .nil :=
  checked LandTransportAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
33(7) | 370 | 370
33(7) | 371 | 371
33(7) | 372 | 372"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
43(4)(a) | 5 | Chap5
43(4)(a) | 5A | Chap5A
44(4)(a) | 5 | Chap5
44(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
50(4) | 16 | 16"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch:3(a) | 8P | earlierVersion
11(3)(c) | 8P | earlierVersion
11(3)(d)(i) | 3 | earlierVersion
29(5) | 254(2) | earlierVersion
29(5) | 351(2) | earlierVersion
50(1) | the Schedule | earlierVersion
50(1)(a) | 3 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨704, 298, 8, 7, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toParkingPlacesAct.size + toCompaniesAct.size + toRoadTrafficAct.size + toStreetWorksAct.size + toActiveMobilityAct.size + toInsolvencyRestructuringAndDissolutionAct.size + toLandTransportAuthorityOfSingaporeAct.size + toCriminalProcedureCode.size + toPenalCode.size + toInterpretationAct.size, ownMissing.size + toParkingPlacesActMissing.size, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toParkingPlacesAct_checked
#print axioms toCompaniesAct_checked
#print axioms toRoadTrafficAct_checked
#print axioms toStreetWorksAct_checked
#print axioms toActiveMobilityAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toLandTransportAuthorityOfSingaporeAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toPenalCode_checked
#print axioms toInterpretationAct_checked

end Law.SharedMobilityEnterprisesControlAndLicensingAct
