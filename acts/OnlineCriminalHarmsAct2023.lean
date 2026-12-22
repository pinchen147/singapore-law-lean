import Law
import Tables.OnlineCriminalHarmsAct2023
import Tables.CasinoControlAct
import Tables.ChildrenAndYoungPersonsAct
import Tables.CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct
import Tables.GamblingControlAct2022
import Tables.ImmigrationAct
import Tables.IntoxicatingSubstancesAct
import Tables.MiscellaneousOffencesPublicOrderAndNuisanceAct
import Tables.MoneylendersAct
import Tables.NationalRegistrationAct
import Tables.OrganisedCrimeAct
import Tables.PassportsAct
import Tables.PenalCode
import Tables.PreciousStonesAndPreciousMetalsPreventionOfMoneyLaunderingAndTerrorismFinancingAct
import Tables.ProtectionFromHarassmentAct
import Tables.PublicOrderAct
import Tables.RoadTrafficAct
import Tables.SocietiesAct
import Tables.TerrorismSuppressionOfBombingsAct
import Tables.UnitedNationsAct
import Tables.WomensCharter
import Tables.TelecommunicationsAct
/-! Online Criminal Harms Act 2023. Act 24 of 2023. 321 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.OnlineCriminalHarmsAct2023

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2(1) | 2(1)
Sch2 | 2(1) | 2(1)
Sch2 | 19(1) | 19(1)
Sch3 | 19(1)(b) | 19(1)(b)
Sch3:8(a) | 4 | Part4
2(1)(d) | 10 | 10
2(1)(d) | 29 | 29
2(1)(c) | 11 | 11
2(1)(c) | 12 | 12
2(1)(c) | 30 | 30
2(1)(c) | 4 | 4
2(1)(c) | 22(1) | 22(1)
2(1)(c) | 21(1) | 21(1)
2(1)(c) | 21(2) | 21(2)
2(1)(c) | 26(7) | 26(7)
2(1)(c) | 3 | 3
2(1)(c) | 4 | 4
2(1)(c) | 20(1) | 20(1)
2(1)(c) | 9 | 9
2(1)(f) | 24 | 24
2(1)(b) | 2 | Part2
2(1)(b) | 6 | Part6
2(1)(b) | Second | Sch2
2(1)(b) | 2 | Part2
2(1)(e) | 6 | Part6
2(1)(b) | 2 | Part2
2(1)(b) | 2 | Part2
2(1)(b) | 7 | 7
2(1)(b) | 23 | 23
2(1)(b) | 60 | 60
2(1)(b) | 38 | 38
2(1)(b) | 2 | Sch1:Part2
2(1)(b) | First | Sch1
2(1)(b) | 31 | 31
2(1)(b)(ii) | 1 | Sch1:Part1
2(1)(b)(ii) | First | Sch1
2(1)(b)(ii) | 8 | 8
4(2) | (1) | 4(1)
4(3) | (1)(b) | 4(1)(b)
4(4) | (1) | 4(1)
4(4) | (2) | 4(2)
5(2) | (1) | 5(1)
6(1) | 2 | Part2
6(2) | 2 | Part2
6(3) | 2 | Part2
7 | 2 | Part2
11(2) | (1) | 11(1)
13(1) | 2 | Part2
13(2) | 2 | Part2
13(3) | 2 | Part2
13(4) | 2 | Part2
13(5) | 2 | Part2
13(5) | 2 | Part2
13(5)(b) | 2 | Part2
13(5)(b) | 14(1) | 14(1)
13(5)(b) | 17(1) | 17(1)
13(5)(b) | 41(3) | 41(3)
13(7) | (6) | 13(6)
13(8) | (6) | 13(6)
14(1)(a) | 2 | Part2
14(1)(b) | 2 | Part2
14(1)(b) | 2 | Part2
14(2) | 2 | Part2
14(2) | (1)(a) | 14(1)(a)
14(2) | 2 | Part2
15 | 2 | Part2
15 | 2 | Part2
16(1) | 2 | Part2
16(2) | (1) | 16(1)
16(2)(b) | 2 | Part2
16(3) | 2 | Part2
17(1) | 2 | Part2
17(1) | 16 | 16
17(1)(a) | 2 | Part2
17(1)(b) | 2 | Part2
17(1)(c) | 2 | Part2
17(1)(c) | 2 | Part2
17(2) | (1) | 17(1)
17(2) | 2 | Part2
18(1) | 17(2) | 17(2)
18(1) | 2 | Part2
18(1) | 2 | Part2
18(1) | 8 | Part8
18(2) | (1) | 18(1)
18(2) | 2 | Part2
19(1) | Second | Sch2
19(1)(b) | Third | Sch3
19(2) | 20 | 20
20(3) | (1) | 20(1)
20(4) | (1) | 20(1)
21(1) | 19 | 19
22(5) | 21(3) | 21(3)
23(2) | (1) | 23(1)
23(4) | (1) | 23(1)
23(4) | (3) | 23(3)
24(1) | 19 | 19
24(4) | (1) | 24(1)
24(4) | (3) | 24(3)
24(6) | (5)(a) | 24(5)(a)
25 | 4 | Part4
25 | 20(1) | 20(1)
25 | 20(2) | 20(2)
25 | 22(1) | 22(1)
25 | 21(1) | 21(1)
25 | 21(2) | 21(2)
25 | 24(1) | 24(1)
25 | 24(5)(b) | 24(5)(b)
26(1) | 25 | 25
26(2) | (1) | 26(1)
26(3) | (1) | 26(1)
26(3)(b) | (2) | 26(2)
26(4) | (1) | 26(1)
26(5)(a) | (3) | 26(3)
26(5)(a) | (4) | 26(4)
27(1) | 26 | 26
27(2) | 26(7) | 26(7)
28(1) | 6 | Part6
28(1) | 2 | Part2
28(1) | 6 | Part6
28(2) | 6 | Part6
28(3) | 6 | Part6
29(2)(a) | 2 | Part2
29(2)(b) | 2 | Part2
29(2)(b) | 6 | Part6
30(2)(a) | 2 | Part2
30(2)(b) | 2 | Part2
30(2)(b) | 6 | Part6
32(1) | 6 | Part6
32(2) | 6 | Part6
32(3) | 6 | Part6
32(4) | 6 | Part6
32(5) | 6 | Part6
32(5) | 6 | Part6
32(5)(b) | 6 | Part6
32(5)(b) | 33(1) | 33(1)
32(5)(b) | 36(1) | 36(1)
32(5)(b) | 41(3) | 41(3)
32(7) | (6) | 32(6)
32(8) | (6) | 32(6)
33(1)(a) | 6 | Part6
33(1)(b) | 6 | Part6
33(1)(b) | 6 | Part6
33(2) | 6 | Part6
33(2) | (1) | 33(1)
33(2) | 6 | Part6
34 | 6 | Part6
34 | 6 | Part6
34(b) | 6 | Part6
35(1) | 6 | Part6
35(2) | (1) | 35(1)
35(2)(b) | 6 | Part6
35(3) | 6 | Part6
36(1) | 6 | Part6
36(1) | 35 | 35
36(1)(a) | 6 | Part6
36(1)(b) | 6 | Part6
36(1)(c) | 6 | Part6
36(1)(c) | 6 | Part6
36(2) | (1) | 36(1)
36(2) | 6 | Part6
37(1) | 36(2) | 36(2)
37(1) | 6 | Part6
37(1) | 6 | Part6
37(1) | 8 | Part8
37(2) | (1) | 37(1)
37(2) | 6 | Part6
38(2) | (3) | 38(3)
41(1) | 18 | 18
41(1) | 37 | 37
41(3) | 2 | Part2
41(3) | 6 | Part6
41(5) | (3) | 41(3)
42(1) | 2 | Part2
42(1) | 41(3) | 41(3)
42(1)(a) | 6(1) | 6(1)
42(1)(b) | 7 | 7
42(2) | 41(3) | 41(3)
42(2)(a) | 29(2) | 29(2)
42(3) | 41(3) | 41(3)
42(3)(a) | 30(2) | 30(2)
42(4) | 41(3) | 41(3)
43(1) | 2 | Part2
43(1) | 18 | 18
43(1) | 6 | Part6
43(1) | 37 | 37
43(1) | 17(2) | 17(2)
43(1) | 36(2) | 36(2)
43(2)(a) | 15 | 15
43(2)(a) | 2 | Part2
43(2)(a) | 6 | Part6
43(2)(c) | 44 | 44
43(3) | 44 | 44
43(3) | 18 | 18
44(2) | (1) | 44(1)
44(2)(h) | 18 | 18
44(2)(h) | 37 | 37
44(3) | (1) | 44(1)
45(6)(a) | (2) | 45(2)
45(6)(a) | (3) | 45(3)
45(6)(a) | (4) | 45(4)
45(6)(a) | (5) | 45(5)
45(7) | (8) | 45(8)
45(7)(c) | (5)(b) | 45(5)(b)
45(7)(c) | (5)(b) | 45(5)(b)
45(8)(a) | (6)(a) | 45(6)(a)
45(8)(b) | (6)(b) | 45(6)(b)
45(8)(b) | (6)(b) | 45(6)(b)
45(9) | (7) | 45(7)
45(9) | (8) | 45(8)
45(9) | 50 | 50
45(9) | 51 | 51
45(9) | 52 | 52
45(9) | 53 | 53
47 | 2 | Part2
47 | 6 | Part6
49 | 47 | 47
49 | 48 | 48
50(6) | (1) | 50(1)
50(7) | (2) | 50(2)
50(7) | (4) | 50(4)
50(8) | (3) | 50(3)
50(8) | (5) | 50(5)
51(3) | (1) | 51(1)
51(3) | (2) | 51(2)
52(4) | (1) | 52(1)
52(5) | (2) | 52(2)
52(5) | (3) | 52(3)
53(1)(a) | 47 | 47
53(1)(a) | 48 | 48
53(2) | (1) | 53(1)
54(1) | 50 | 50
54(1) | 52 | 52
54(1) | 53 | 53
54(1)(a) | 2 | Part2
54(1)(a) | 6 | Part6
54(1)(a) | 47 | 47
54(1)(a) | 48 | 48
54(1)(b) | 2 | Part2
54(1)(b) | 6 | Part6
54(2) | 51 | 51
54(3)(a) | 2 | Part2
54(3)(a) | 6 | Part6
55(1)(a) | 50 | 50
55(1)(a) | 51 | 51
55(1)(a) | 52 | 52
55(1)(b) | (a) | 55(1)(a)
55(2)(a) | 53 | 53
55(2)(b) | (a) | 55(2)(a)
57(1)(a) | 2 | Part2
57(1)(e) | 6 | Part6
57(1)(f) | 47 | 47
59(2) | (1) | 59(1)
59(3) | (1) | 59(1)
60(2) | (1) | 60(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Casino Control Act 2006. -/
noncomputable def toCasinoControlAct : Tree Ref := refs% "
Sch1:3 | 11 | Part11"

theorem toCasinoControlAct_checked : Checked provisions CasinoControlAct.provisions toCasinoControlAct .nil :=
  checked CasinoControlAct.sorted (by decide +kernel)

/-- To Children and Young Persons Act 1993. -/
noncomputable def toChildrenAndYoungPersonsAct : Tree Ref := refs% "
Sch1:5 | 2 | Part2"

theorem toChildrenAndYoungPersonsAct_checked : Checked provisions ChildrenAndYoungPersonsAct.provisions toChildrenAndYoungPersonsAct .nil :=
  checked ChildrenAndYoungPersonsAct.sorted (by decide +kernel)

/-- To Corruption, Drug Trafficking and Other Serious Crimes (Confiscation of Benefits) Act 1992. -/
noncomputable def toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct : Tree Ref := refs% "
Sch1:8 | 6 | Part6
Sch1:8 | 7 | Part7"

theorem toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct_checked : Checked provisions CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.provisions toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct .nil :=
  checked CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.sorted (by decide +kernel)

/-- To Gambling Control Act 2022. -/
noncomputable def toGamblingControlAct2022 : Tree Ref := refs% "
Sch1:11 | 2 | Part2
Sch1:11 | 6 | Part6"

theorem toGamblingControlAct2022_checked : Checked provisions GamblingControlAct2022.provisions toGamblingControlAct2022 .nil :=
  checked GamblingControlAct2022.sorted (by decide +kernel)

/-- To Immigration Act 1959. -/
noncomputable def toImmigrationAct : Tree Ref := refs% "
Sch1:15 | 57 | 57
Sch1:15 | 57B | 57B
Sch1:15 | 57C | 57C"

theorem toImmigrationAct_checked : Checked provisions ImmigrationAct.provisions toImmigrationAct .nil :=
  checked ImmigrationAct.sorted (by decide +kernel)

/-- To Intoxicating Substances Act 1987. -/
noncomputable def toIntoxicatingSubstancesAct : Tree Ref := refs% "
Sch1:18 | 2 | Part2"

theorem toIntoxicatingSubstancesAct_checked : Checked provisions IntoxicatingSubstancesAct.provisions toIntoxicatingSubstancesAct .nil :=
  checked IntoxicatingSubstancesAct.sorted (by decide +kernel)

/-- To Miscellaneous Offences (Public Order and Nuisance) Act 1906. -/
noncomputable def toMiscellaneousOffencesPublicOrderAndNuisanceAct : Tree Ref := refs% "
Sch1:22 | 14A | 14A
Sch1:22 | 14D | 14D
Sch1:22 | 20 | 20
Sch1:22 | 27A | 27A"

theorem toMiscellaneousOffencesPublicOrderAndNuisanceAct_checked : Checked provisions MiscellaneousOffencesPublicOrderAndNuisanceAct.provisions toMiscellaneousOffencesPublicOrderAndNuisanceAct .nil :=
  checked MiscellaneousOffencesPublicOrderAndNuisanceAct.sorted (by decide +kernel)

/-- To Moneylenders Act 2008. -/
noncomputable def toMoneylendersAct : Tree Ref := refs% "
Sch1:24 | 19 | 19
Sch1:24 | 25 | 25
Sch1:24 | 27 | 27
Sch1:24 | 47 | 47
Sch1:24 | 49 | 49
Sch1:24 | 50 | 50
Sch1:24 | 93 | 93"

theorem toMoneylendersAct_checked : Checked provisions MoneylendersAct.provisions toMoneylendersAct .nil :=
  checked MoneylendersAct.sorted (by decide +kernel)

/-- To National Registration Act 1965. -/
noncomputable def toNationalRegistrationAct : Tree Ref := refs% "
Sch1:25 | 16(1)(e) | 16(1)(e)
Sch1:25 | (2) | 16(2)
Sch1:25 | (3) | 16(3)"

theorem toNationalRegistrationAct_checked : Checked provisions NationalRegistrationAct.provisions toNationalRegistrationAct .nil :=
  checked NationalRegistrationAct.sorted (by decide +kernel)

/-- To Organised Crime Act 2015. -/
noncomputable def toOrganisedCrimeAct : Tree Ref := refs% "
Sch1:27 | 2 | Part2"

theorem toOrganisedCrimeAct_checked : Checked provisions OrganisedCrimeAct.provisions toOrganisedCrimeAct .nil :=
  checked OrganisedCrimeAct.sorted (by decide +kernel)

/-- To Passports Act 2007. -/
noncomputable def toPassportsAct : Tree Ref := refs% "
Sch1:28 | 5 | Part5"

theorem toPassportsAct_checked : Checked provisions PassportsAct.provisions toPassportsAct .nil :=
  checked PassportsAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
Sch1:29 | 5 | Chap5
Sch1:29 | 5A | Chap5A
Sch1:29 | 23 | Chap23
Sch1:2 | 383 | 383
Sch1:2 | 389 | 389
Sch1:2 | 405 | 405
Sch1:2 | 409 | 409
Sch1:2 | 415 | 415
Sch1:2 | 420A | 420A
Sch1:2 | 424A | 424A
Sch2:2 | 383 | 383
Sch2:2 | 389 | 389
Sch2:2 | 405 | 405
Sch2:2 | 409 | 409
Sch2:2 | 415 | 415
Sch2:2 | 420A | 420A
Sch2:2 | 424A | 424A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Precious Stones and Precious Metals (Prevention of Money Laundering and Terrorism Financing) Act 2019. -/
noncomputable def toPreciousStonesAndPreciousMetalsPreventionOfMoneyLaunderingAndTerrorismFinancingAct : Tree Ref := refs% "
Sch1:30 | 3 | Part3"

theorem toPreciousStonesAndPreciousMetalsPreventionOfMoneyLaunderingAndTerrorismFinancingAct_checked : Checked provisions PreciousStonesAndPreciousMetalsPreventionOfMoneyLaunderingAndTerrorismFinancingAct.provisions toPreciousStonesAndPreciousMetalsPreventionOfMoneyLaunderingAndTerrorismFinancingAct .nil :=
  checked PreciousStonesAndPreciousMetalsPreventionOfMoneyLaunderingAndTerrorismFinancingAct.sorted (by decide +kernel)

/-- To Protection from Harassment Act 2014. -/
noncomputable def toProtectionFromHarassmentAct : Tree Ref := refs% "
Sch1:32 | 2 | Part2"

theorem toProtectionFromHarassmentAct_checked : Checked provisions ProtectionFromHarassmentAct.provisions toProtectionFromHarassmentAct .nil :=
  checked ProtectionFromHarassmentAct.sorted (by decide +kernel)

/-- To Public Order Act 2009. -/
noncomputable def toPublicOrderAct : Tree Ref := refs% "
Sch1:33 | 6A | 6A
Sch1:33 | 47(3)(a) | 47(3)(a)"

theorem toPublicOrderAct_checked : Checked provisions PublicOrderAct.provisions toPublicOrderAct .nil :=
  checked PublicOrderAct.sorted (by decide +kernel)

/-- To Road Traffic Act 1961. -/
noncomputable def toRoadTrafficAct : Tree Ref := refs% "
Sch1:36 | 116 | 116"

theorem toRoadTrafficAct_checked : Checked provisions RoadTrafficAct.provisions toRoadTrafficAct .nil :=
  checked RoadTrafficAct.sorted (by decide +kernel)

/-- To Societies Act 1966. -/
noncomputable def toSocietiesAct : Tree Ref := refs% "
Sch1:37 | 14 | 14
Sch1:37 | 18 | 18
Sch1:37 | 23 | 23"

theorem toSocietiesAct_checked : Checked provisions SocietiesAct.provisions toSocietiesAct .nil :=
  checked SocietiesAct.sorted (by decide +kernel)

/-- To Terrorism (Suppression of Bombings) Act 2007. -/
noncomputable def toTerrorismSuppressionOfBombingsAct : Tree Ref := refs% "
Sch1:38 | 3 | 3
Sch1:38 | 4 | 4"

theorem toTerrorismSuppressionOfBombingsAct_checked : Checked provisions TerrorismSuppressionOfBombingsAct.provisions toTerrorismSuppressionOfBombingsAct .nil :=
  checked TerrorismSuppressionOfBombingsAct.sorted (by decide +kernel)

/-- To United Nations Act 2001. -/
noncomputable def toUnitedNationsAct : Tree Ref := refs% "
Sch1:41 | 2(1) | 2(1)"

theorem toUnitedNationsAct_checked : Checked provisions UnitedNationsAct.provisions toUnitedNationsAct .nil :=
  checked UnitedNationsAct.sorted (by decide +kernel)

/-- To Women’s Charter 1961. -/
noncomputable def toWomensCharter : Tree Ref := refs% "
Sch1:43 | 65 | 65
Sch1:43 | 11 | Part11
Sch1:43 | 170 | 170
Sch1:43 | 171 | 171
Sch1:43 | 173 | 173
Sch1:43 | 174 | 174
Sch1:43 | 178 | 178"

theorem toWomensCharter_checked : Checked provisions WomensCharter.provisions toWomensCharter .nil :=
  checked WomensCharter.sorted (by decide +kernel)

/-- To Telecommunications Act 1999. -/
noncomputable def toTelecommunicationsAct : Tree Ref := refs% "
2(1)(b)(ii) | 2 | 2"

theorem toTelecommunicationsAct_checked : Checked provisions TelecommunicationsAct.provisions toTelecommunicationsAct .nil :=
  checked TelecommunicationsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch1:35 | 50 | notHeld
Sch2:2 | 12 | treaty
Sch2:2 | 18 | treaty"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
Sch1:2 | 12 | quotedText
Sch1:2 | 18 | quotedText"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨538, 316, 0, 3, 2⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCasinoControlAct.size + toChildrenAndYoungPersonsAct.size + toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.size + toGamblingControlAct2022.size + toImmigrationAct.size + toIntoxicatingSubstancesAct.size + toMiscellaneousOffencesPublicOrderAndNuisanceAct.size + toMoneylendersAct.size + toNationalRegistrationAct.size + toOrganisedCrimeAct.size + toPassportsAct.size + toPenalCode.size + toPreciousStonesAndPreciousMetalsPreventionOfMoneyLaunderingAndTerrorismFinancingAct.size + toProtectionFromHarassmentAct.size + toPublicOrderAct.size + toRoadTrafficAct.size + toSocietiesAct.size + toTerrorismSuppressionOfBombingsAct.size + toUnitedNationsAct.size + toWomensCharter.size + toTelecommunicationsAct.size, 0, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCasinoControlAct_checked
#print axioms toChildrenAndYoungPersonsAct_checked
#print axioms toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct_checked
#print axioms toGamblingControlAct2022_checked
#print axioms toImmigrationAct_checked
#print axioms toIntoxicatingSubstancesAct_checked
#print axioms toMiscellaneousOffencesPublicOrderAndNuisanceAct_checked
#print axioms toMoneylendersAct_checked
#print axioms toNationalRegistrationAct_checked
#print axioms toOrganisedCrimeAct_checked
#print axioms toPassportsAct_checked
#print axioms toPenalCode_checked
#print axioms toPreciousStonesAndPreciousMetalsPreventionOfMoneyLaunderingAndTerrorismFinancingAct_checked
#print axioms toProtectionFromHarassmentAct_checked
#print axioms toPublicOrderAct_checked
#print axioms toRoadTrafficAct_checked
#print axioms toSocietiesAct_checked
#print axioms toTerrorismSuppressionOfBombingsAct_checked
#print axioms toUnitedNationsAct_checked
#print axioms toWomensCharter_checked
#print axioms toTelecommunicationsAct_checked

end Law.OnlineCriminalHarmsAct2023
