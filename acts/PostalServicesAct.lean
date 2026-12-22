import Law
import Tables.PostalServicesAct
import Tables.BuildingMaintenanceAndStrataManagementAct
import Tables.HousingAndDevelopmentAct
import Tables.TownCouncilsAct
import Tables.InfoCommunicationsMediaDevelopmentAuthorityAct
import Tables.PropertyTaxAct
import Tables.LandTitlesStrataAct
import Tables.BuildingControlAct
import Tables.SingaporeLandAuthorityAct
import Tables.BusServicesIndustryAct
import Tables.RapidTransitSystemsAct
import Tables.PeoplesAssociationAct
import Tables.CompaniesAct
import Tables.CriminalProcedureCode
import Tables.PenalCode
import Tables.LimitedLiabilityPartnershipsAct
/-! Postal Services Act 1999. 2020 Revised Edition. 410 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PostalServicesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 3B(1) | 3B(1)
2(1) | 23M | 23M
2(1) | 24 | 24
2(1) | (a) | 2(1)(a)
2(1)(b) | 3 | 3
2(1)(b) | 6 | 6
2(1)(b) | 23B(a) | 23B(a)
2(1)(b) | 23B | 23B
2(1)(b) | 23C(1) | 23C(1)
2(1)(b) | 7 | 7
2(1)(b) | 24 | 24
2(3) | (2) | 2(2)
3A(2) | (1) | 3A(1)
3A(4) | (3) | 3A(3)
3B(1) | the Schedule | Sch
5(1) | 4 | 4
5(2) | (1) | 5(1)
5(3) | (1)(e) | 5(1)(e)
5(3)(b) | (a) | 5(3)(a)
5(3)(b) | (a) | 5(3)(a)
6(1)(a) | 4 | 4
6(2) | (1) | 6(1)
6(3) | (2) | 6(2)
6(4) | (1) | 6(1)
6(6) | (1) | 6(1)
6(6) | 4 | 4
7A(1) | 6 | 6
7A(2) | (1) | 7A(1)
8(1) | 6 | 6
8(3) | (2) | 8(2)
8(4)(a) | 56 | 56
8(5) | (2) | 8(2)
8(5) | (2) | 8(2)
8(5) | (2) | 8(2)
9(1) | 6 | 6
9(1)(c) | 25 | 25
9(1)(c) | 26D | 26D
9(1)(c) | 26F(2) | 26F(2)
9(1)(d) | 26B | 26B
9(2)(a) | (1) | 9(1)
9(2)(d) | (1)(e) | 9(1)(e)
9(2)(d) | (f) | 9(1)(f)
9(3) | (1)(e) | 9(1)(e)
9(4) | (1)(e) | 9(1)(e)
9(5) | (4) | 9(4)
9(6) | (1) | 9(1)
10(1) | 6 | 6
10(1)(a) | 6 | 6
10(1)(b) | 45 | 45
10(2) | (1) | 10(1)
10(2) | 2 | 2
10(2) | 10 | 10
10(2) | 10A | 10A
10(2) | 11 | 11
10(2) | 12 | 12
10(2) | 13 | 13
10(2) | 18 | 18
10(2) | 21 | 21
10(2) | 23 | 23
10(2) | 27 | 27
10(2) | 34 | 34
10(2) | 36 | 36
10(2) | 38 | 38
10(2) | 40 | 40
10(2) | 44 | 44
10(2) | 57 | 57
10(2) | 58 | 58
11(2) | (1) | 11(1)
11(2) | (1) | 11(1)
12 | 11(1) | 11(1)
14 | 13 | 13
16(1)(c) | (a) | 16(1)(a)
16(1)(c) | (b) | 16(1)(b)
16(2) | (1) | 16(1)
16(2)(b) | (a) | 16(2)(a)
16(3)(b) | (a) | 16(3)(a)
16(3)(c) | (1) | 16(1)
16(4) | (3) | 16(3)
16(5) | (3) | 16(3)
16(5)(a) | (3) | 16(3)
16(5)(e) | (1) | 16(1)
16(6) | (5) | 16(5)
16(6) | (5)(b) | 16(5)(b)
16(7)(a) | (3) | 16(3)
16(7)(c) | (1) | 16(1)
16(8) | (5) | 16(5)
16(8) | (7) | 16(7)
16(10) | (9) | 16(9)
16(10) | (9)(b) | 16(9)(b)
16(10) | (9) | 16(9)
16(11) | (10) | 16(10)
16(12) | (9) | 16(9)
16(12) | (10) | 16(10)
16(12) | (11) | 16(11)
16(13)(c) | (a) | 16(13)(a)
16(13)(c) | (b) | 16(13)(b)
17(1) | (2) | 17(2)
17(1)(a) | 16(3)(a) | 16(3)(a)
17(1)(b) | 16(5)(a) | 16(5)(a)
17(1)(b) | (b) | 16(5)(b)
17(2) | (1) | 17(1)
17(4) | 16(13) | 16(13)
19(2) | (1) | 19(1)
19(3) | (1) | 19(1)
19(7) | (6) | 19(6)
19(8) | (7) | 19(7)
19(9) | 6 | 6
23(2) | (1) | 23(1)
23(5) | (4) | 23(4)
23(5) | (3) | 23(3)
23A(c) | (a) | 23A(a)
23A(c) | (b) | 23A(b)
23A(b) | (a) | 23A(a)
23B(b) | (a) | 23B(a)
23B(c) | (a) | 23B(a)
23B(c) | (b) | 23B(b)
23C(2) | (1) | 23C(1)
23C(2) | 23B | 23B
23D(1) | 23C(1) | 23C(1)
23D(1)(a) | 23C(1) | 23C(1)
23D(1)(b) | 45 | 45
23D(2) | (1) | 23D(1)
23D(2)(a) | 2 | 2
23D(2)(a) | 23A | 23A
23D(2)(a) | 23G | 23G
23D(2)(a) | 23L | 23L
23D(2)(a) | 23Q | 23Q
23D(2)(a) | 39A | 39A
23D(2)(a) | 39J | 39J
23D(2)(a) | 57(3) | 57(3)
23D(2)(a) | 58 | 58
23E(1) | 23D | 23D
23E(3) | (1)(a) | 23E(1)(a)
23G(2) | (1) | 23G(1)
23G(3) | (2) | 23G(2)
23H(1)(c) | (a) | 23H(1)(a)
23H(1)(c) | (b) | 23H(1)(b)
23H(2) | (1) | 23H(1)
23I(1) | 23J | 23J
23I(1)(a) | (b) | 23I(1)(b)
23I(1)(a) | (c) | 23I(1)(c)
23I(2) | (1) | 23I(1)
23I(3) | (2) | 23I(2)
23I(4) | (1) | 23I(1)
23J(1) | 23I(1) | 23I(1)
23J(2) | (1)(a) | 23J(1)(a)
23J(3)(b) | (a) | 23J(3)(a)
23J(5) | (1)(a) | 23J(1)(a)
23J(6) | (1)(a) | 23J(1)(a)
23J(6)(b)(iii) | (5) | 23J(5)
23K(2) | (1) | 23K(1)
23K(2) | 23I(2) | 23I(2)
23L(1)(a) | 23H | 23H
23L(1)(a) | 23I | 23I
23L(2) | (1) | 23L(1)
23L(3) | (2)(b) | 23L(2)(b)
23M(1) | 24 | 24
23M(1)(a)(iii) | (ii) | 23M(1)(a)(ii)
23M(1)(b) | (a) | 23M(1)(a)
23M(2) | (1) | 23M(1)
23M(3) | (1) | 23M(1)
23M(4) | (1) | 23M(1)
23M(4)(b) | (a) | 23M(4)(a)
23M(5) | (4) | 23M(4)
23M(6) | (1) | 23M(1)
23M(7) | (8) | 23M(8)
23M(8) | (1) | 23M(1)
23N(1)(a) | 23M(1) | 23M(1)
23N(1)(b) | (a) | 23N(1)(a)
23N(2) | (1)(a) | 23N(1)(a)
23N(3) | (1)(a) | 23N(1)(a)
23N(4) | (3) | 23N(3)
23N(5)(a) | 23M(1) | 23M(1)
23N(6) | (5) | 23N(5)
23N(7) | (5) | 23N(5)
23N(8) | (5) | 23N(5)
23O(1) | 23M | 23M
23O(1) | 23N | 23N
23O(1) | (2) | 23O(2)
23O(2)(b) | (a)(i) | 23O(2)(a)(i)
23O(3) | (2) | 23O(2)
23O(3)(a) | (2)(a)(i) | 23O(2)(a)(i)
23O(4) | (2) | 23O(2)
23O(5) | (2) | 23O(2)
23O(6) | (5) | 23O(5)
23O(7) | (2) | 23O(2)
23O(8) | (2) | 23O(2)
23P | 23G(3) | 23G(3)
23P | 23H(2) | 23H(2)
23P | 23I(2) | 23I(2)
23P | 23K(2) | 23K(2)
23Q(1) | 23G | 23G
23Q(1) | 23H | 23H
23Q(1) | 23I | 23I
23Q(1) | 23K | 23K
23Q(2) | 23M(1) | 23M(1)
23R(3) | (2) | 23R(2)
23R(4) | (1) | 23R(1)
23R(4) | (2)(a) | 23R(2)(a)
24(1)(c) | (a) | 24(1)(a)
24(1)(c) | (b) | 24(1)(b)
24(2) | (1)(g) | 24(1)(g)
24(2) | 7A(2) | 7A(2)
24(5) | (1) | 24(1)
24(5)(b) | (a) | 24(5)(a)
24(6) | (4) | 24(4)
24(8) | (8) | 24(8)
25(2) | 7A(1) | 7A(1)
25(3) | (1) | 25(1)
25(4) | (1) | 25(1)
25(4) | (2) | 25(2)
26(2)(a) | 24 | 24
26A(1)(b) | 26H | 26H
26A(1)(b) | 26H | 26H
26A(1)(b) | 26C | 26C
26B(2) | (4) | 26B(4)
26B(4) | (2) | 26B(2)
26C(1) | 24 | 24
26C(2) | (1) | 26C(1)
26C(2)(e) | 26B | 26B
26D(1) | 25 | 25
26D(1)(b) | 26B(2) | 26B(2)
26D(1)(b) | (3) | 26B(3)
26D(1)(b) | (4) | 26B(4)
26D(1)(b) | (3) | 26D(3)
26D(1)(b) | (4) | 26D(4)
26D(2) | (3) | 26D(3)
26D(2) | (4) | 26D(4)
26D(2)(a) | 26B | 26B
26D(2)(b) | 26B | 26B
26D(2)(c) | 26B | 26B
26D(3) | (1)(a) | 26D(1)(a)
26D(3) | (b) | 26D(1)(b)
26D(3) | (2) | 26D(2)
26D(4) | (1) | 26D(1)
26D(4) | (2) | 26D(2)
26D(5) | (3) | 26D(3)
26D(5) | (4) | 26D(4)
26D(6) | (5) | 26D(5)
26D(7) | (3) | 26D(3)
26D(7) | (4) | 26D(4)
26D(9) | 26B(2) | 26B(2)
26D(9) | (3) | 26B(3)
26D(9) | (4) | 26B(4)
26D(9)(b) | 26B(2) | 26B(2)
26D(9)(b) | (3) | 26B(3)
26F(2) | (1) | 26F(1)
26G(1) | (4) | 26G(4)
26G(1)(b) | (2) | 26G(2)
26G(2) | (1) | 26G(1)
26G(3) | (2)(a) | 26G(2)(a)
26G(4) | (1) | 26G(1)
26G(4)(b) | (a) | 26G(4)(a)
26G(5) | (4)(a) | 26G(4)(a)
26G(6) | (1) | 26G(1)
26G(7) | (6) | 26G(6)
26H(2) | (1) | 26H(1)
27(2) | (1) | 27(1)
29(2) | (1) | 29(1)
29(3) | (1) | 29(1)
29(4) | (3) | 29(3)
29(5) | (1) | 29(1)
29(5) | (6) | 29(6)
29(6) | (5) | 29(5)
29(7) | (1) | 29(1)
32(3) | (1) | 32(1)
32(4) | (3) | 32(3)
33 | 5 | 5
33(a) | 6 | 6
33(b) | 6 | 6
33(c) | 6 | 6
34(3) | (1) | 34(1)
34(4) | 11(1) | 11(1)
36(2) | (1)(b) | 36(1)(b)
38(3) | (1) | 38(1)
38(3) | (2) | 38(2)
38(4) | (1) | 38(1)
38(4) | (2) | 38(2)
39C(2)(a) | (1) | 39C(1)
39C(2)(b) | (1) | 39C(1)
39C(3) | (1) | 39C(1)
39C(4) | (1) | 39C(1)
39C(5) | (4) | 39C(4)
39C(6) | (1) | 39C(1)
39C(6) | (7) | 39C(7)
39C(7) | (6) | 39C(6)
39F(2) | (1) | 39F(1)
39F(4) | (3) | 39F(3)
39G(2) | 23A | 23A
39H(1) | (3) | 39H(3)
39H(3) | (1) | 39H(1)
39I(2) | (1) | 39I(1)
39I(2)(b)(ii) | (i) | 39I(2)(b)(i)
39J(1) | (2) | 39J(2)
39J(2) | (1) | 39J(1)
41(1) | 40 | 40
44(2) | (1) | 44(1)
45(2) | (1) | 45(1)
45(3) | (1) | 45(1)
45(3) | (2) | 45(2)
45(4) | (1) | 45(1)
45(5) | (1) | 45(1)
45(5) | (2) | 45(2)
45(6) | (1) | 45(1)
45(6) | (2) | 45(2)
45(8) | (6) | 45(6)
46(2) | (1) | 46(1)
46(7)(a) | (1) | 46(1)
46(7)(b) | (1) | 46(1)
46(7)(c) | (1) | 46(1)
46(8) | (7) | 46(7)
46(8) | (1) | 46(1)
46A(2) | (1)(c) | 46A(1)(c)
46A(3) | (1)(c) | 46A(1)(c)
46A(4)(a) | (1)(a) | 46A(1)(a)
46A(4)(b) | (1)(b) | 46A(1)(b)
47(3) | 28 | 28
47(3) | 31 | 31
47(3) | 34(1) | 34(1)
47(3) | (4) | 34(4)
47(3) | 35 | 35
47(3) | 36 | 36
47(3) | 37 | 37
47(3) | 38 | 38
47(3) | 39 | 39
47(3) | 39B | 39B
47(3) | 39E | 39E
47(3) | 39H(1) | 39H(1)
47(3) | 39I(1) | 39I(1)
47(3) | 39J(1) | 39J(1)
48(1) | 33 | 33
48(3) | 46(10) | 46(10)
48A(1)(a) | 39G | 39G
48A(1)(b) | 39G | 39G
48A(3) | (2)(c) | 48A(2)(c)
48A(3) | (2)(b) | 48A(2)(b)
48A(4) | 46(10) | 46(10)
48A(4) | 23A | 23A
48B(2)(a) | (1) | 48B(1)
48B(2)(b) | (a) | 48B(2)(a)
48C(1) | 33 | 33
48C(1) | 48 | 48
48C(2) | 39G | 39G
48C(2) | 48A | 48A
48C(3) | (1) | 48C(1)
48C(3) | (2) | 48C(2)
48D(1) | 23(3) | 23(3)
48D(1) | (5) | 23(5)
48D(1) | 23R(4) | 23R(4)
48D(1) | 48C | 48C
48D(2) | (1)(b) | 48D(1)(b)
48D(2) | (c) | 48D(1)(c)
49 | 48 | 48
50(2) | 46(10) | 46(10)
55(3) | (2) | 55(2)
55(5) | (2) | 55(2)
55A(3) | (2) | 55A(2)
55A(5) | (2) | 55A(2)
56(1)(b) | 24 | 24
56(1)(b) | 26C | 26C
56(1)(b) | 25 | 25
56(1)(b) | 26D | 26D
56(1)(b) | 26F(2) | 26F(2)
56(2) | 6(1) | 6(1)
56(2) | 9(1) | 9(1)
56(2) | 26B | 26B
56(2) | 26D | 26D
56(3)(a) | 23J(5) | 23J(5)
56(3)(a) | 23M(8) | 23M(8)
56(3)(a) | 23N(1)(a) | 23N(1)(a)
56(3)(a) | (5) | 23N(5)
56(3)(b) | 23M(1) | 23M(1)
56(3)(b) | 23O(2)(a) | 23O(2)(a)
56(4) | (1) | 56(1)
56(4) | (2) | 56(2)
56(4) | (3) | 56(3)
56(5) | (1) | 56(1)
56(5) | (2) | 56(2)
56(5) | (3) | 56(3)
56(6) | (4) | 56(4)
56(6) | (5) | 56(5)
57(2) | (1) | 57(1)
59(2) | (1) | 59(1)
61(2) | (1) | 61(1)
61(2)(e) | 11(1) | 11(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Building Maintenance and Strata Management Act 2004. -/
noncomputable def toBuildingMaintenanceAndStrataManagementAct : Tree Ref := refs% "
2(1) | 2(1) | 2(1)
16(13)(c) | 2(1) | 2(1)"

theorem toBuildingMaintenanceAndStrataManagementAct_checked : Checked provisions BuildingMaintenanceAndStrataManagementAct.provisions toBuildingMaintenanceAndStrataManagementAct .nil :=
  checked BuildingMaintenanceAndStrataManagementAct.sorted (by decide +kernel)

/-- To Housing and Development Act 1959. -/
noncomputable def toHousingAndDevelopmentAct : Tree Ref := refs% "
2(1)(b) | 3 | 3
23A(b)(i) | 2(1) | 2(1)"

theorem toHousingAndDevelopmentAct_checked : Checked provisions HousingAndDevelopmentAct.provisions toHousingAndDevelopmentAct .nil :=
  checked HousingAndDevelopmentAct.sorted (by decide +kernel)

/-- To Town Councils Act 1988. -/
noncomputable def toTownCouncilsAct : Tree Ref := refs% "
2(1)(b) | 4 | 4"

theorem toTownCouncilsAct_checked : Checked provisions TownCouncilsAct.provisions toTownCouncilsAct .nil :=
  checked TownCouncilsAct.sorted (by decide +kernel)

/-- To Info-Communications Media Development Authority Act 2016. -/
noncomputable def toInfoCommunicationsMediaDevelopmentAuthorityAct : Tree Ref := refs% "
3(1) | 3 | 3"

theorem toInfoCommunicationsMediaDevelopmentAuthorityAct_checked : Checked provisions InfoCommunicationsMediaDevelopmentAuthorityAct.provisions toInfoCommunicationsMediaDevelopmentAuthorityAct .nil :=
  checked InfoCommunicationsMediaDevelopmentAuthorityAct.sorted (by decide +kernel)

/-- To Property Tax Act 1960. -/
noncomputable def toPropertyTaxAct : Tree Ref := refs% "
16(13)(c) | 51(1) | 51(1)
23A(e) | 10 | 10"

theorem toPropertyTaxAct_checked : Checked provisions PropertyTaxAct.provisions toPropertyTaxAct .nil :=
  checked PropertyTaxAct.sorted (by decide +kernel)

/-- To Land Titles (Strata) Act 1967. -/
noncomputable def toLandTitlesStrataAct : Tree Ref := refs% "
16(13)(c) | 3(1) | 3(1)"

theorem toLandTitlesStrataAct_checked : Checked provisions LandTitlesStrataAct.provisions toLandTitlesStrataAct .nil :=
  checked LandTitlesStrataAct.sorted (by decide +kernel)

/-- To Building Control Act 1989. -/
noncomputable def toBuildingControlAct : Tree Ref := refs% "
23A(e) | 2(1) | 2(1)"

theorem toBuildingControlAct_checked : Checked provisions BuildingControlAct.provisions toBuildingControlAct .nil :=
  checked BuildingControlAct.sorted (by decide +kernel)

/-- To Singapore Land Authority Act 2001. -/
noncomputable def toSingaporeLandAuthorityAct : Tree Ref := refs% "
23A(b) | 3 | 3"

theorem toSingaporeLandAuthorityAct_checked : Checked provisions SingaporeLandAuthorityAct.provisions toSingaporeLandAuthorityAct .nil :=
  checked SingaporeLandAuthorityAct.sorted (by decide +kernel)

/-- To Bus Services Industry Act 2015. -/
noncomputable def toBusServicesIndustryAct : Tree Ref := refs% "
23A(a)(ii) | 2 | 2"

theorem toBusServicesIndustryAct_checked : Checked provisions BusServicesIndustryAct.provisions toBusServicesIndustryAct .nil :=
  checked BusServicesIndustryAct.sorted (by decide +kernel)

/-- To Rapid Transit Systems Act 1995. -/
noncomputable def toRapidTransitSystemsAct : Tree Ref := refs% "
23A(a)(iii) | 2 | 2"

theorem toRapidTransitSystemsAct_checked : Checked provisions RapidTransitSystemsAct.provisions toRapidTransitSystemsAct .nil :=
  checked RapidTransitSystemsAct.sorted (by decide +kernel)

/-- To People’s Association Act 1960. -/
noncomputable def toPeoplesAssociationAct : Tree Ref := refs% "
23A(a)(iv) | 2(1) | 2(1)"

theorem toPeoplesAssociationAct_checked : Checked provisions PeoplesAssociationAct.provisions toPeoplesAssociationAct .nil :=
  checked PeoplesAssociationAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
26A(1)(b) | 4(1) | 4(1)
26A(1)(b) | 4(1) | 4(1)
26F(4)(b) | 4(1) | 4(1)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
34(1)(c) | 20 | 20
39H(1)(c) | 20 | 20
48D(1)(a) | 364(1) | 364(1)"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
55(4)(a) | 5 | Chap5
55(4)(a) | 5A | Chap5A
55A(4)(a) | 5 | Chap5
55A(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
55(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

def counts : Counts := ⟨937, 410, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toBuildingMaintenanceAndStrataManagementAct.size + toHousingAndDevelopmentAct.size + toTownCouncilsAct.size + toInfoCommunicationsMediaDevelopmentAuthorityAct.size + toPropertyTaxAct.size + toLandTitlesStrataAct.size + toBuildingControlAct.size + toSingaporeLandAuthorityAct.size + toBusServicesIndustryAct.size + toRapidTransitSystemsAct.size + toPeoplesAssociationAct.size + toCompaniesAct.size + toCriminalProcedureCode.size + toPenalCode.size + toLimitedLiabilityPartnershipsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toBuildingMaintenanceAndStrataManagementAct_checked
#print axioms toHousingAndDevelopmentAct_checked
#print axioms toTownCouncilsAct_checked
#print axioms toInfoCommunicationsMediaDevelopmentAuthorityAct_checked
#print axioms toPropertyTaxAct_checked
#print axioms toLandTitlesStrataAct_checked
#print axioms toBuildingControlAct_checked
#print axioms toSingaporeLandAuthorityAct_checked
#print axioms toBusServicesIndustryAct_checked
#print axioms toRapidTransitSystemsAct_checked
#print axioms toPeoplesAssociationAct_checked
#print axioms toCompaniesAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toPenalCode_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.PostalServicesAct
