import Law
import Tables.PublicOrderAndSafetySpecialPowersAct
import Tables.PoliceForceAct
import Tables.SingaporeArmedForcesAct
import Tables.ImmigrationAct
import Tables.RoadTrafficAct
import Tables.AirNavigationAct
import Tables.TerrorismSuppressionOfFinancingAct
import Tables.TerrorismSuppressionOfBombingsAct
import Tables.TerrorismSuppressionOfMisuseOfRadioactiveMaterialAct
import Tables.GovernmentProceedingsAct
import Tables.CriminalProcedureCode
import Tables.PenalCode
import Tables.LimitedLiabilityPartnershipsAct
import Tables.TownCouncilsAct
/-! Public Order and Safety (Special Powers) Act 2018. 2020 Revised Edition. 250 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PublicOrderAndSafetySpecialPowersAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1) | 8(1) | 8(1)
2(1) | 30(1) | 30(1)
2(1)(c) | (a) | 2(1)(a)
2(1)(c) | (b) | 2(1)(b)
2(1)(c) | (a) | 2(1)(a)
2(1)(c) | (b) | 2(1)(b)
2(1)(c) | (a) | 2(1)(a)
2(1)(c) | (b) | 2(1)(b)
2(1)(b) | 11 | 11
2(1)(b) | 4 | Part4
2(1)(b) | 31 | 31
2(1)(b) | 35(4) | 35(4)
2(1)(b) | (5) | 35(5)
2(1)(b) | 48 | 48
2(1)(e) | 5(1)(c) | 5(1)(c)
2(1)(e) | 5(1)(a) | 5(1)(a)
2(1)(e) | (2) | 5(2)
2(1)(e) | 5(1)(b) | 5(1)(b)
2(1)(e) | (3) | 5(3)
2(1)(e) | 29 | 29
2(1)(e) | 29 | 29
2(1)(e) | 49 | 49
3(a)(iv) | (i) | 3(a)(i)
3(a)(iv) | (ii) | 3(a)(ii)
3(a)(iv) | (iii) | 3(a)(iii)
3(a)(v) | (i) | 3(a)(i)
3(a)(v) | (ii) | 3(a)(ii)
3(a)(v) | (iii) | 3(a)(iii)
8(2) | (1) | 8(1)
8(3) | (2) | 8(2)
9(2) | (1)(b) | 9(1)(b)
9(2) | 10(2) | 10(2)
10(1) | (2) | 10(2)
10(1) | 8(4) | 8(4)
10(3) | 8 | 8
12(1)(c) | 15(4) | 15(4)
12(1)(d) | (c) | 12(1)(c)
12(2) | (1)(c) | 12(1)(c)
13(3) | (2)(b) | 13(2)(b)
13(5) | (3) | 13(3)
13(5) | (4) | 13(4)
14(1) | (2) | 14(2)
14(1) | 13(4) | 13(4)
14(3) | 11 | 11
15(3) | (4) | 15(4)
15(3)(b) | 4 | Part4
15(3)(b) | 5 | Part5
15(4)(a) | 18 | 18
15(4)(a) | 19(1) | 19(1)
15(4)(a) | (2) | 19(2)
15(4)(a) | 20(1) | 20(1)
15(4)(a) | (2) | 20(2)
15(4)(a) | 24 | 24
15(4)(a) | 27(1)(a) | 27(1)(a)
15(4)(a) | (b) | 27(1)(b)
15(5) | (3)(a) | 15(3)(a)
15(5) | (b) | 15(3)(b)
16(3) | (2) | 16(2)
17(2) | (1) | 17(1)
17(5) | (4) | 17(4)
18(10) | (9) | 18(9)
19(1) | (3) | 19(3)
19(1)(c) | (a) | 19(1)(a)
19(2) | (3) | 19(3)
19(3) | (1) | 19(1)
19(3) | (2) | 19(2)
19(7) | (6) | 19(6)
20(4) | (2)(b) | 20(2)(b)
20(6) | (5) | 20(5)
21(2) | (1) | 21(1)
21(5) | (4) | 21(4)
22(3) | (1) | 22(1)
22(3) | (2) | 22(2)
22(3)(b) | (a)(iii) | 22(3)(a)(iii)
22(3)(d) | (a)(ii) | 22(3)(a)(ii)
23(3) | (1) | 23(1)
23(3) | (2) | 23(2)
23(3)(b) | (a)(ii) | 23(3)(a)(ii)
23(3)(c) | (a)(ii) | 23(3)(a)(ii)
23(3)(d) | (a)(ii) | 23(3)(a)(ii)
25(4) | (3) | 25(3)
27(3) | (2) | 27(2)
28(1) | (2) | 28(2)
28(1) | (3) | 28(3)
28(2) | (1) | 28(1)
28(3) | (1) | 28(1)
28(4) | (2)(a) | 28(2)(a)
28(4) | (3)(a) | 28(3)(a)
29(1)(a)(iii) | (i) | 29(1)(a)(i)
29(1)(a)(iii) | (ii) | 29(1)(a)(ii)
29(1)(b) | (a)(i) | 29(1)(a)(i)
29(1)(b) | (ii) | 29(1)(a)(ii)
29(1)(b) | (iii) | 29(1)(a)(iii)
29(2)(b) | 49 | 49
29(6) | (5) | 29(5)
30(1) | (2) | 30(2)
30(5) | (4) | 30(4)
30(7) | (6) | 30(6)
30(8) | (1) | 30(1)
30(8) | 31 | 31
30(8) | 44 | 44
31(1) | 30(4) | 30(4)
31(1) | (2) | 31(2)
31(2) | (1) | 31(1)
31(5) | (4) | 31(4)
32(3) | (2) | 32(2)
33(1) | 32 | 32
33(2) | 32 | 32
33(3) | 32 | 32
33(4) | 32 | 32
33(5) | (4) | 33(4)
33(5) | 32 | 32
33(6) | 32 | 32
33(6)(a) | 52 | 52
33(6)(b) | (a) | 33(6)(a)
33(7) | 32 | 32
33(7)(a) | (6)(a) | 33(6)(a)
33(7)(b) | (6)(b) | 33(6)(b)
34(1) | 32 | 32
34(2) | (1) | 34(1)
34(3) | 32 | 32
34(4) | (3) | 34(3)
34(5) | 32 | 32
34(5)(a) | (1) | 34(1)
34(5)(b) | (1) | 34(1)
34(6) | (5) | 34(5)
35(1) | (2) | 35(2)
35(1) | (8) | 35(8)
35(4) | (1) | 35(1)
35(5) | (4) | 35(4)
35(5)(b) | (a) | 35(5)(a)
35(5)(d) | (a) | 35(5)(a)
35(6)(a) | (4) | 35(4)
35(6)(a) | (5)(a) | 35(5)(a)
35(6)(a) | (b) | 35(5)(b)
35(6)(a) | (c) | 35(5)(c)
35(6)(b) | (5)(d) | 35(5)(d)
35(6)(b) | (e) | 35(5)(e)
35(7) | (6) | 35(6)
36(1) | 35 | 35
36(2)(a) | 35 | 35
36(2)(a) | 35 | 35
36(2)(b) | 35 | 35
37(2) | (1) | 37(1)
38(2) | (1) | 38(1)
38(2) | (1)(a) | 38(1)(a)
38(2) | (b) | 38(1)(b)
38(2) | (c) | 38(1)(c)
38(2) | (d) | 38(1)(d)
38(3) | (1) | 38(1)
39(2) | (1) | 39(1)
39(3) | (1) | 39(1)
40(1)(b)(i) | 39 | 39
40(1)(c) | (b) | 40(1)(b)
40(2) | (1) | 40(1)
41(2) | (1) | 41(1)
41(4) | (3) | 41(3)
41(5) | (3) | 41(3)
41(7) | (3) | 41(3)
43(2) | (1) | 43(1)
44(2) | (1) | 44(1)
44(3) | (1) | 44(1)
45(3) | (2) | 45(2)
45(5) | (2) | 45(2)
46(3) | (2) | 46(2)
46(5) | (2) | 46(2)
46(6)(b) | 45(6) | 45(6)
48(6)(b) | (2)(b) | 48(2)(b)
48(8) | (2)(b) | 48(2)(b)
49(1) | 29 | 29
49(3) | 29 | 29
52(1) | 13(2) | 13(2)
52(1) | 30(4) | 30(4)
52(5) | (1) | 52(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Police Force Act 2004. -/
noncomputable def toPoliceForceAct : Tree Ref := refs% "
2(1) | 6(1) | 6(1)
2(1)(b) | 9 | Part9
2(2) | 65(1)(a) | 65(1)(a)
51(2) | 25 | 25"

theorem toPoliceForceAct_checked : Checked provisions PoliceForceAct.provisions toPoliceForceAct .nil :=
  checked PoliceForceAct.sorted (by decide +kernel)

/-- To Singapore Armed Forces Act 1972. -/
noncomputable def toSingaporeArmedForcesAct : Tree Ref := refs% "
2(1)(d) | 201C(9) | 201C(9)
2(1)(b) | 2(1) | 2(1)
2(1)(b) | 201E | 201E
2(1)(b) | 201C(9) | 201C(9)
50(2)(b) | 12 | Part12
50(2)(b) | 12A | Part12A"

theorem toSingaporeArmedForcesAct_checked : Checked provisions SingaporeArmedForcesAct.provisions toSingaporeArmedForcesAct .nil :=
  checked SingaporeArmedForcesAct.sorted (by decide +kernel)

/-- To Immigration Act 1959. -/
noncomputable def toImmigrationAct : Tree Ref := refs% "
2(1)(a) | 3 | 3"

theorem toImmigrationAct_checked : Checked provisions ImmigrationAct.provisions toImmigrationAct .nil :=
  checked ImmigrationAct.sorted (by decide +kernel)

/-- To Road Traffic Act 1961. -/
noncomputable def toRoadTrafficAct : Tree Ref := refs% "
2(1)(b) | 2(1) | 2(1)"

theorem toRoadTrafficAct_checked : Checked provisions RoadTrafficAct.provisions toRoadTrafficAct .nil :=
  checked RoadTrafficAct.sorted (by decide +kernel)

/-- To Air Navigation Act 1966. -/
noncomputable def toAirNavigationAct : Tree Ref := refs% "
2(1)(e) | 2(1) | 2(1)
43(3)(b) | 2(1) | 2(1)"

theorem toAirNavigationAct_checked : Checked provisions AirNavigationAct.provisions toAirNavigationAct .nil :=
  checked AirNavigationAct.sorted (by decide +kernel)

/-- To Terrorism (Suppression of Financing) Act 2002. -/
noncomputable def toTerrorismSuppressionOfFinancingAct : Tree Ref := refs% "
3(a)(i) | 2(2) | 2(2)
3(a)(i) | (3) | 2(3)"

theorem toTerrorismSuppressionOfFinancingAct_checked : Checked provisions TerrorismSuppressionOfFinancingAct.provisions toTerrorismSuppressionOfFinancingAct .nil :=
  checked TerrorismSuppressionOfFinancingAct.sorted (by decide +kernel)

/-- To Terrorism (Suppression of Bombings) Act 2007. -/
noncomputable def toTerrorismSuppressionOfBombingsAct : Tree Ref := refs% "
3(a)(ii) | 2 | 2"

theorem toTerrorismSuppressionOfBombingsAct_checked : Checked provisions TerrorismSuppressionOfBombingsAct.provisions toTerrorismSuppressionOfBombingsAct .nil :=
  checked TerrorismSuppressionOfBombingsAct.sorted (by decide +kernel)

/-- To Terrorism (Suppression of Misuse of Radioactive Material) Act 2017. -/
noncomputable def toTerrorismSuppressionOfMisuseOfRadioactiveMaterialAct : Tree Ref := refs% "
3(a)(iii) | 2 | 2"

theorem toTerrorismSuppressionOfMisuseOfRadioactiveMaterialAct_checked : Checked provisions TerrorismSuppressionOfMisuseOfRadioactiveMaterialAct.provisions toTerrorismSuppressionOfMisuseOfRadioactiveMaterialAct .nil :=
  checked TerrorismSuppressionOfMisuseOfRadioactiveMaterialAct.sorted (by decide +kernel)

/-- To Government Proceedings Act 1956. -/
noncomputable def toGovernmentProceedingsAct : Tree Ref := refs% "
15(5)(b) | 14 | 14"

theorem toGovernmentProceedingsAct_checked : Checked provisions GovernmentProceedingsAct.provisions toGovernmentProceedingsAct .nil :=
  checked GovernmentProceedingsAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
26(3) | 370 | 370
26(3) | 371 | 371
26(3) | 372 | 372"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
42(2) | 143 | 143
42(2) | 144 | 144
42(2) | 145 | 145
42(2) | 147 | 147
42(2) | 148 | 148
42(2) | 151 | 151
42(2) | 152 | 152
42(2) | 153 | 153
42(2) | 157 | 157
42(2) | 158 | 158
42(2) | 267B | 267B
42(2) | 379 | 379
42(2) | 380 | 380
42(2) | 381 | 381
42(2) | 382 | 382
45(4)(a) | 5 | Chap5
45(4)(a) | 5A | Chap5A
46(4)(a) | 5 | Chap5
46(4)(a) | 5A | Chap5A
48(1)(b) | 143 | 143
48(1)(b) | 144 | 144
48(1)(b) | 145 | 145
48(1)(b) | 147 | 147
48(1)(b) | 148 | 148
48(1)(b) | 151 | 151
48(1)(b) | 152 | 152
48(1)(b) | 153 | 153
48(1)(b) | 157 | 157
48(1)(b) | 158 | 158
48(1)(b) | 267B | 267B
48(1)(b) | 379 | 379
48(1)(b) | 380 | 380
48(1)(b) | 381 | 381
48(1)(b) | 382 | 382
48(2)(b) | 143 | 143
48(2)(b) | 144 | 144
48(2)(b) | 145 | 145
48(2)(b) | 147 | 147
48(2)(b) | 148 | 148
48(2)(b) | 151 | 151
48(2)(b) | 152 | 152
48(2)(b) | 153 | 153
48(2)(b) | 157 | 157
48(2)(b) | 158 | 158
48(2)(b) | 267B | 267B
48(2)(b) | 379 | 379
48(2)(b) | 380 | 380
48(2)(b) | 381 | 381
48(2)(b) | 382 | 382
48(2)(b) | 427 | 427
48(2)(b) | 435 | 435
48(2)(b) | 436 | 436"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
45(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Town Councils Act 1988. -/
noncomputable def toTownCouncilsAct : Tree Ref := refs% "
50(2)(c)(vii) | 25 | 25"

theorem toTownCouncilsAct_checked : Checked provisions TownCouncilsAct.provisions toTownCouncilsAct .nil :=
  checked TownCouncilsAct.sorted (by decide +kernel)

def counts : Counts := ⟨641, 250, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPoliceForceAct.size + toSingaporeArmedForcesAct.size + toImmigrationAct.size + toRoadTrafficAct.size + toAirNavigationAct.size + toTerrorismSuppressionOfFinancingAct.size + toTerrorismSuppressionOfBombingsAct.size + toTerrorismSuppressionOfMisuseOfRadioactiveMaterialAct.size + toGovernmentProceedingsAct.size + toCriminalProcedureCode.size + toPenalCode.size + toLimitedLiabilityPartnershipsAct.size + toTownCouncilsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPoliceForceAct_checked
#print axioms toSingaporeArmedForcesAct_checked
#print axioms toImmigrationAct_checked
#print axioms toRoadTrafficAct_checked
#print axioms toAirNavigationAct_checked
#print axioms toTerrorismSuppressionOfFinancingAct_checked
#print axioms toTerrorismSuppressionOfBombingsAct_checked
#print axioms toTerrorismSuppressionOfMisuseOfRadioactiveMaterialAct_checked
#print axioms toGovernmentProceedingsAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toPenalCode_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toTownCouncilsAct_checked

end Law.PublicOrderAndSafetySpecialPowersAct
