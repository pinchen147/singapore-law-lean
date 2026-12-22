import Law
import Tables.LandTransportAuthorityOfSingaporeAct
import Tables.RoadTrafficAct
import Tables.RapidTransitSystemsAct
import Tables.StreetWorksAct
import Tables.CrossBorderRailwaysAct
import Tables.CustomsAct
import Tables.MotorVehiclesThirdPartyRisksAndCompensationAct
import Tables.BusServicesIndustryAct
import Tables.CompaniesAct
import Tables.PublicSectorGovernanceAct
import Tables.InterpretationAct
import Tables.StateCourtsAct
import Tables.CriminalProcedureCode
import Tables.ParkingPlacesAct
/-! Land Transport Authority of Singapore Act 1995. 2020 Revised Edition. 261 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.LandTransportAuthorityOfSingaporeAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 5(2) | 5(2)
Sch1:1(1) | 5 | 5
Sch2 | 6(1) | 6(1)
Sch2 | 12(1)(a) | 12(1)(a)
Sch4 | 20 | 20
Sch4 | 22(1) | 22(1)
Sch4 | (4) | 22(4)
Sch4 | 22A | 22A
Sch4:(ii) | 5(2) | 5(2)
Sch4:(ii) | 5 | 5
Sch4:(ii) | 8(3) | 8(3)
Sch4:(ii) | 9(2) | 9(2)
Sch4:(ii) | 9(2) | 9(2)
Sch4:(b) | 5 | 5
Sch4:(b) | 5 | 5
Sch4:(b)(ii) | 8 | 8
Sch4:(b)(ii) | 8 | 8
Sch4:(b)(ii) | 9 | 9
Sch4:(b)(ii) | 8 | 8
Sch4:(b)(ii) | 9 | 9
Sch4:3 | 9 | 9
Sch4:3 | 10 | 10
Sch4:3 | 10 | 10
Sch4:3 | 12 | 12
Sch4:4 | 10 | 10
Sch4:4 | 11 | 11
Sch4:4 | 10 | 10
Sch4:4 | 11 | 11
Sch4:4 | 11 | 11
Sch4:4 | 12 | 12
Sch4:4 | 13 | 13
Sch4:4 | 13 | 13
Sch4:4(c) | 11(4) | 11(4)
Sch4:4(c) | 12(4) | 12(4)
Sch4:4(c) | 13(4) | 13(4)
Sch4:1 | 1 | Sch4:Part1
Sch4:1 | 1 | Sch4:Part1
Sch4:2 | 1 | Sch4:Part1
Sch4:2(c) | (a) | Sch4:2(a)
Sch4:2(c) | (d) | Sch4:2(d)
Sch4:2(d) | (a) | Sch4:2(a)
Sch4:2(d) | (c) | Sch4:2(c)
Sch4:3(b)(i) | 3 | 3
Sch4:5 | 1 | Sch4:Part1
Sch4:5 | 1 | Sch4:Part1
Sch4:6 | 1 | Sch4:Part1
Sch4:8 | 1 | Sch4:Part1
Sch5 | 11(8) | 11(8)
Sch5 | 39(1) | 39(1)
Sch5 | (4) | 39(4)
Sch5 | 40 | 40
Sch5 | 43(8) | 43(8)
2(b) | 3 | 3
2(b) | 20 | 20
2(b) | 26 | 26
2(c) | 12 | 12
2(c) | 11 | 11
2(c) | 26 | 26
2(c) | 13C | 13C
5(2) | First | Sch1
6(1)(r)(vi) | Second | Sch2
6(3) | (1) | 6(1)
6(3) | (2) | 6(2)
7(4) | (1)(fc) | 7(1)(fc)
11(4) | (3) | 11(3)
11(7) | (1) | 11(1)
11(8) | 11A | 11A
11(8) | Fifth | Sch5
11A(2) | (1) | 11A(1)
11A(2)(a) | (1) | 11A(1)
11A(4)(a) | 11(3) | 11(3)
11A(4)(b) | (1) | 11A(1)
11A(5) | (1) | 11A(1)
11A(6) | (5) | 11A(5)
11A(6)(a) | (1) | 11A(1)
11A(6)(b) | (4) | 11A(4)
11B(2)(a) | 11 | 11
11B(2)(b) | 11(3) | 11(3)
11B(3) | (1) | 11B(1)
11B(3) | (2) | 11B(2)
11B(3) | 11 | 11
12(1) | 13A | 13A
12(1) | 13B | 13B
12(1)(a) | Second | Sch2
12(1)(e)(ii) | 13B(1)(h) | 13B(1)(h)
13(1)(h) | (c) | 13(1)(c)
13(1)(h) | (f) | 13(1)(f)
13(1)(j) | 13A | 13A
13A(2)(f) | 17 | 17
13A(3) | (1)(i) | 13A(1)(i)
13B(2)(d) | 17 | 17
13B(3) | (1)(e) | 13B(1)(e)
13B(5) | (4) | 13B(4)
13C(3) | (1)(d) | 13C(1)(d)
13D(1)(c) | (a) | 13D(1)(a)
13D(1)(c) | (b) | 13D(1)(b)
13D(1)(g) | 17 | 17
14(2) | (1) | 14(1)
14(3) | (1) | 14(1)
14(4) | (1) | 14(1)
15(2)(a) | 14(1) | 14(1)
15(2)(b) | 14(2) | 14(2)
15(2)(b) | 14(1) | 14(1)
19(1)(c)(iv) | 20 | 20
19(2)(b)(iv) | 20 | 20
20(1) | 19 | 19
20(1) | 1 | Sch4:Part1
20(1) | Fourth | Sch4
20(1) | 2 | Sch4:Part2
20(1) | Fourth | Sch4
20(1)(a) | 1 | Sch4:Part1
20(1)(a) | Fourth | Sch4
20(2) | 1 | Sch4:Part1
20(2) | Fourth | Sch4
21(c) | 20 | 20
21(c) | 22 | 22
21(c) | 23 | 23
21(c) | 25 | 25
21(c) | 27 | 27
22(1) | 1 | Sch4:Part1
22(1) | Fourth | Sch4
22(2) | (1) | 22(1)
22(3) | (2) | 22(2)
22(4)(a) | 1 | Sch4:Part1
22(4)(a) | Fourth | Sch4
22(5) | (4) | 22(4)
22A(1) | Fourth | Sch4
22A(2) | Fourth | Sch4
22A(3) | Fourth | Sch4
23(2) | (1) | 23(1)
23(3) | (1) | 23(1)
23(4) | (5) | 23(5)
23(5) | (4) | 23(4)
23(6) | (5) | 23(5)
23(6) | (4) | 23(4)
23(7) | (6)(a) | 23(6)(a)
23(9) | (4) | 23(4)
25(1) | 23(6)(a) | 23(6)(a)
25(2) | 23(6)(a) | 23(6)(a)
25(2) | (1) | 25(1)
25(3) | 23(6)(a) | 23(6)(a)
25(3) | (1) | 25(1)
26(5) | (6) | 26(6)
27(1)(a) | 23(6) | 23(6)
27(1)(b) | 22(2) | 22(2)
27(3) | (2) | 27(2)
29(2) | (1) | 29(1)
31(2) | 27 | 27
31(3) | 30 | 30
32(2) | (1) | 32(1)
32(3) | (1) | 32(1)
33(2) | (1) | 33(1)
34(1) | 33 | 33
34(3) | 33 | 33
34(5) | 33 | 33
35 | 33 | 33
36 | 33 | 33
39(1) | Fifth | Sch5
39(1)(c) | (a) | 39(1)(a)
39(2) | (1)(d) | 39(1)(d)
39(3) | (1) | 39(1)
39(4) | (3) | 39(3)
39(4)(a) | Fifth | Sch5
39(5) | (1) | 39(1)
39(6)(b) | (1) | 39(1)
40(1) | Fifth | Sch5
40(2) | Fifth | Sch5
41(2) | (1) | 41(1)
43(2) | 44 | 44
43(2)(h)(iv) | (g) | 43(2)(g)
43(3) | (1) | 43(1)
43(4) | (1) | 43(1)
43(4)(b) | (7) | 43(7)
43(5) | (4) | 43(4)
43(6) | (1) | 43(1)
43(8) | (1) | 43(1)
43(8)(a) | 44 | 44
43(8)(b) | Fifth | Sch5
43A(2)(h) | 44 | 44
43A(3)(f) | 44 | 44
43A(4)(f) | 44 | 44
44(2) | (1) | 44(1)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
Sch4:(ii) | 8(3) | 8(3) | misread by the checker
Sch4:4(c) | 12(4) | 12(4) | misread by the checker
Sch4:4(c) | 13(4) | 13(4) | misread by the checker"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Road Traffic Act 1961. -/
noncomputable def toRoadTrafficAct : Tree Ref := refs% "
Sch2:3 | 10 | 10
Sch2:4(b) | 28 | 28
Sch2:4(c) | 102 | 102
Sch2:4(d) | 110 | 110
Sch2:5 | 87 | 87
Sch2:12 | 30 | 30
Sch2:15 | 142 | 142
Sch2:21 | 140(2)(p) | 140(2)(p)
Sch5:5(a) | 120(3) | 120(3)
Sch5:5(b) | 143(8) | 143(8)
39(1)(a) | 81 | 81
39(1)(a) | 92 | 92
39(1)(a) | 93 | 93
39(1)(a) | 127 | 127
39(1)(a) | 94 | 94
43(6)(b) | 139A | 139A"

theorem toRoadTrafficAct_checked : Checked provisions RoadTrafficAct.provisions toRoadTrafficAct .nil :=
  checked RoadTrafficAct.sorted (by decide +kernel)

/-- To Rapid Transit Systems Act 1995. -/
noncomputable def toRapidTransitSystemsAct : Tree Ref := refs% "
Sch4:(ii) | 9 | 9
Sch4:3 | 9 | 9
Sch4:6 | 11(4) | 11(4)
13A(1)(a) | 13A | 13A
13A(1)(e) | 19B | 19B
13A(1)(e)(i) | 13A | 13A
13A(1)(e)(ii) | 19(1)(k) | 19(1)(k)
13A(1)(f) | 19(1)(k) | 19(1)(k)
13A(2)(e) | 13A | 13A
13A(2)(h)(i) | 13A | 13A
13A(2)(h)(ii) | 19(1)(k) | 19(1)(k)
13D(1)(d)(ii) | 7 | 7
22A(1) | 5 | 5
22A(1) | 7(1) | 7(1)
22A(1) | 7A(2)(d) | 7A(2)(d)
22A(1) | 5 | 5"

theorem toRapidTransitSystemsAct_checked : Checked provisions RapidTransitSystemsAct.provisions toRapidTransitSystemsAct .nil :=
  checked RapidTransitSystemsAct.sorted (by decide +kernel)

/-- To Street Works Act 1995. -/
noncomputable def toStreetWorksAct : Tree Ref := refs% "
Sch4:(b)(ii) | 9(2) | 9(2)
Sch4:3 | 12 | 12
Sch4:4 | 29 | 29
19(2)(a)(i) | 9 | 9
19(2)(a)(i) | 12 | 12
19(2)(a)(i) | 29 | 29
19(2)(b)(iv) | 9 | 9
19(2)(b)(iv) | 12 | 12
19(2)(b)(iv) | 29 | 29
22A(3) | 9 | 9
22A(3) | 11(1) | 11(1)
22A(3) | 11A(2)(d) | 11A(2)(d)
22A(3) | 9 | 9"

theorem toStreetWorksAct_checked : Checked provisions StreetWorksAct.provisions toStreetWorksAct .nil :=
  checked StreetWorksAct.sorted (by decide +kernel)

/-- To Cross-Border Railways Act 2018. -/
noncomputable def toCrossBorderRailwaysAct : Tree Ref := refs% "
Sch4:3(b)(i) | 5 | 5
Sch4:6 | 12(4) | 12(4)
22A(2) | 8 | 8
22A(2) | 15(1) | 15(1)
22A(2) | 16(2)(d) | 16(2)(d)
22A(2) | 8 | 8"

theorem toCrossBorderRailwaysAct_checked : Checked provisions CrossBorderRailwaysAct.provisions toCrossBorderRailwaysAct .nil :=
  checked CrossBorderRailwaysAct.sorted (by decide +kernel)

/-- To Customs Act 1960. -/
noncomputable def toCustomsAct : Tree Ref := refs% "
Sch5:1 | 17 | 17
6(1)(r)(i) | 17 | 17"

theorem toCustomsAct_checked : Checked provisions CustomsAct.provisions toCustomsAct .nil :=
  checked CustomsAct.sorted (by decide +kernel)

/-- To Motor Vehicles (Third-Party Risks and Compensation) Act 1960. -/
noncomputable def toMotorVehiclesThirdPartyRisksAndCompensationAct : Tree Ref := refs% "
Sch5:2 | 3 | 3"

theorem toMotorVehiclesThirdPartyRisksAndCompensationAct_checked : Checked provisions MotorVehiclesThirdPartyRisksAndCompensationAct.provisions toMotorVehiclesThirdPartyRisksAndCompensationAct .nil :=
  checked MotorVehiclesThirdPartyRisksAndCompensationAct.sorted (by decide +kernel)

/-- To Bus Services Industry Act 2015. -/
noncomputable def toBusServicesIndustryAct : Tree Ref := refs% "
Sch5:3 | 11 | 11
Sch5:3 | 22 | 22"

theorem toBusServicesIndustryAct_checked : Checked provisions BusServicesIndustryAct.provisions toBusServicesIndustryAct .nil :=
  checked BusServicesIndustryAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
7(4) | 5 | 5"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
7A | 5 | 5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
17 | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To State Courts Act 1970. -/
noncomputable def toStateCourtsAct : Tree Ref := refs% "
26(3) | 9(3) | 9(3)
26(3) | 9(1) | 9(1)"

theorem toStateCourtsAct_checked : Checked provisions StateCourtsAct.provisions toStateCourtsAct .nil :=
  checked StateCourtsAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
39(5) | 67 | 67
39(5) | 68 | 68"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Parking Places Act 1974. -/
noncomputable def toParkingPlacesAct : Tree Ref := refs% "
43(6)(a) | 18(7) | 18(7)"

theorem toParkingPlacesAct_checked : Checked provisions ParkingPlacesAct.provisions toParkingPlacesAct .nil :=
  checked ParkingPlacesAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch4:(ii) | 5(2) | notHeld
Sch4:(ii) | 8(3) | notHeld
Sch4:(ii) | 8 | notHeld
Sch4:(b)(ii) | 5 | notHeld
Sch4:4 | 29 | notHeld
Sch4:4 | 11 | notHeld
Sch4:4 | 12 | notHeld
Sch5:2 | rules 9 | subsidiary
Sch5:6(a) | rules 10 | subsidiary
Sch5:6(b) | rules 8 | subsidiary
Sch5:6(c) | rules 9 | subsidiary
Sch5:6(d) | rule 8 | subsidiary
Sch5:8 | 41 | earlierVersion
Sch5:8 | 24C | earlierVersion
Sch5:8 | 18 | amendingAct"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨646, 246, 3, 15, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toRoadTrafficAct.size + toRapidTransitSystemsAct.size + toStreetWorksAct.size + toCrossBorderRailwaysAct.size + toCustomsAct.size + toMotorVehiclesThirdPartyRisksAndCompensationAct.size + toBusServicesIndustryAct.size + toCompaniesAct.size + toPublicSectorGovernanceAct.size + toInterpretationAct.size + toStateCourtsAct.size + toCriminalProcedureCode.size + toParkingPlacesAct.size, ownMissing.size, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toRoadTrafficAct_checked
#print axioms toRapidTransitSystemsAct_checked
#print axioms toStreetWorksAct_checked
#print axioms toCrossBorderRailwaysAct_checked
#print axioms toCustomsAct_checked
#print axioms toMotorVehiclesThirdPartyRisksAndCompensationAct_checked
#print axioms toBusServicesIndustryAct_checked
#print axioms toCompaniesAct_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toInterpretationAct_checked
#print axioms toStateCourtsAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toParkingPlacesAct_checked

end Law.LandTransportAuthorityOfSingaporeAct
