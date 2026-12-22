import Law
import Tables.MassageEstablishmentsAct
import Tables.ChildrenAndYoungPersonsAct
import Tables.CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct
import Tables.EmploymentOfForeignManpowerAct
import Tables.EmploymentAgenciesAct
import Tables.ImmigrationAct
import Tables.OrganisedCrimeAct
import Tables.PenalCode
import Tables.PreventionOfHumanTraffickingAct
import Tables.SocietiesAct
import Tables.WomensCharter
import Tables.PlanningAct
import Tables.CriminalProcedureCode
import Tables.InterpretationAct
import Tables.LiquorControlSupplyAndConsumptionAct
/-! Massage Establishments Act 2017. 2020 Revised Edition. 254 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MassageEstablishmentsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 11 | 11
Sch | 12(1) | 12(1)
Sch | 33 | 33
2(1) | 4(1) | 4(1)
2(1) | 7(1) | 7(1)
2(1) | 3(a) | 3(a)
2(1) | 19(1) | 19(1)
4(2) | (1) | 4(1)
5(4) | (1) | 5(1)
5(4) | (2) | 5(2)
5(4) | (3) | 5(3)
5(5) | (4) | 5(4)
5(5) | (4) | 5(4)
5(5)(a) | (4) | 5(4)
5(5)(a) | (1) | 5(1)
5(5)(a)(i) | (4) | 5(4)
5(5)(a)(i) | (1) | 5(1)
5(5)(b) | (4) | 5(4)
5(5)(b) | (2) | 5(2)
5(5)(b)(i) | (4) | 5(4)
5(5)(b)(i) | (2) | 5(2)
6(3) | (1) | 6(1)
6(4)(b) | (3)(b) | 6(3)(b)
7(4) | (3)(b) | 7(3)(b)
7(5) | (4) | 7(4)
7(7) | (3) | 7(3)
7(7) | (4) | 7(4)
7(9)(b) | (a) | 7(9)(a)
8(2) | 12 | 12
9(2) | (1) | 9(1)
10(3) | (2) | 10(2)
10(4) | (3) | 10(3)
10(4) | (2) | 10(2)
10(6)(a) | (5)(a) | 10(5)(a)
10(6)(b) | (5)(b) | 10(5)(b)
10(6)(c) | (2) | 10(2)
10(7) | (6) | 10(6)
10(8) | (6) | 10(6)
10(8) | (7) | 10(7)
11(1) | the Schedule | Sch
11(2) | (1) | 11(1)
12(1)(b) | 7(4) | 7(4)
12(1)(b) | (5) | 7(5)
12(1)(c) | the Schedule | Sch
12(1)(e) | 7(3)(f) | 7(3)(f)
12(3) | (2) | 12(2)
12(4) | (3) | 12(3)
12(4) | (2) | 12(2)
12(7)(b) | (a) | 12(7)(a)
12(8) | (7) | 12(7)
13(3) | (1) | 13(1)
13(3) | (2) | 13(2)
14(2) | (1) | 14(1)
14(3) | (1) | 14(1)
14(4)(b) | (3)(b) | 14(3)(b)
15(2) | (1)(a) | 15(1)(a)
15(3) | (1) | 15(1)
15(4) | (1) | 15(1)
15(6)(b) | (a) | 15(6)(a)
16(2) | 15 | 15
17(1) | 15 | 15
17(2) | 15 | 15
17(3) | (2) | 17(2)
17(4) | (3) | 17(3)
17(4) | (2) | 17(2)
17(5) | 15 | 15
17(6) | (5) | 17(5)
17(7) | 15 | 15
17(8) | (5) | 17(5)
17(8)(b) | (a) | 17(8)(a)
17(9) | 15 | 15
17(9) | (8) | 17(8)
19(1)(a)(i) | 5(4) | 5(4)
19(1)(a)(i) | 5(1) | 5(1)
19(1)(b) | (a) | 19(1)(a)
19(3) | (1)(a) | 19(1)(a)
19(4) | (2) | 19(2)
19(5) | (2) | 19(2)
19(6) | (5) | 19(5)
20(2) | (1) | 20(1)
21(2) | (1) | 21(1)
22(2) | (1) | 22(1)
23(2)(c) | (1) | 23(1)
23(2)(e) | 24(6) | 24(6)
23(3) | (2)(c) | 23(2)(c)
23(4) | (2) | 23(2)
23(5) | (4)(b) | 23(4)(b)
23(5)(a) | 24(6) | 24(6)
23(6) | 24 | 24
24(1)(f) | (e) | 24(1)(e)
24(4) | (1)(c) | 24(1)(c)
24(5) | (6) | 24(6)
24(5) | (1)(b) | 24(1)(b)
24(6) | (5) | 24(5)
24(7)(a) | (1)(a) | 24(1)(a)
24(7)(a) | (b) | 24(1)(b)
24(7)(b) | (1)(c) | 24(1)(c)
25(1) | 23(2)(e) | 23(2)(e)
25(1) | (5) | 23(5)
25(1) | 24(5) | 24(5)
25(2) | (1)(b) | 25(1)(b)
26(2) | (1) | 26(1)
27(2) | (1) | 27(1)
27(2) | (1) | 27(1)
27(2)(a) | (1)(a) | 27(1)(a)
27(2)(a)(i) | (1)(a) | 27(1)(a)
27(2)(b) | (1)(b) | 27(1)(b)
27(2)(b)(i) | (1)(b) | 27(1)(b)
27(2)(c) | (1)(c) | 27(1)(c)
27(2)(c)(i) | (1)(c) | 27(1)(c)
28(1) | 5(4) | 5(4)
28(1) | 5(1) | 5(1)
28(1)(b) | 5(4) | 5(4)
28(1)(b) | 5(1) | 5(1)
28(2) | (1) | 28(1)
28(3) | (1) | 28(1)
28(3) | (1) | 28(1)
28(4) | (3) | 28(3)
28(4) | (1) | 28(1)
28(5) | (1) | 28(1)
28(6)(a) | (1) | 28(1)
28(6)(c) | 29(1) | 29(1)
28(6)(c) | 5(4) | 5(4)
28(6)(c) | 5(3) | 5(3)
28(7) | (6) | 28(6)
28(7) | 29(1) | 29(1)
29(1) | 5(4) | 5(4)
29(1) | 5(1) | 5(1)
29(1) | (3) | 5(3)
29(3) | (2) | 29(2)
29(4) | (3) | 29(3)
29(5)(a) | (1) | 29(1)
31 | 7(9) | 7(9)
31 | 10(7) | 10(7)
31 | 12(7) | 12(7)
31 | 15(6) | 15(6)
31 | 17(8) | 17(8)
31 | 22(1) | 22(1)
33(1) | the Schedule | Sch
33(2) | (1) | 33(1)
35(2) | (1) | 35(1)
36(1) | 3 | 3
36(3) | 6 | 6
36(4) | 15 | 15
36(5) | 15 | 15"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Children and Young Persons Act 1993. -/
noncomputable def toChildrenAndYoungPersonsAct : Tree Ref := refs% "
Sch:1 | 8 | 8
Sch:2 | 16 | 16
Sch:3 | 17 | 17"

theorem toChildrenAndYoungPersonsAct_checked : Checked provisions ChildrenAndYoungPersonsAct.provisions toChildrenAndYoungPersonsAct .nil :=
  checked ChildrenAndYoungPersonsAct.sorted (by decide +kernel)

/-- To Corruption, Drug Trafficking and Other Serious Crimes (Confiscation of Benefits) Act 1992. -/
noncomputable def toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct : Tree Ref := refs% "
Sch:1 | 51 | 51
Sch:2 | 54 | 54"

theorem toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct_checked : Checked provisions CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.provisions toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct .nil :=
  checked CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.sorted (by decide +kernel)

/-- To Employment of Foreign Manpower Act 1990. -/
noncomputable def toEmploymentOfForeignManpowerAct : Tree Ref := refs% "
Sch:1 | 5(6) | 5(6)
Sch:2 | 5(8) | 5(8)
Sch:3 | 22(1)(a) | 22(1)(a)
Sch:4 | 22(1)(d) | 22(1)(d)
Sch:5 | 22(1)(e) | 22(1)(e)
Sch:6 | 22(1)(f) | 22(1)(f)
Sch:7 | 22A(2) | 22A(2)
Sch:8 | 22B(1) | 22B(1)"

theorem toEmploymentOfForeignManpowerAct_checked : Checked provisions EmploymentOfForeignManpowerAct.provisions toEmploymentOfForeignManpowerAct .nil :=
  checked EmploymentOfForeignManpowerAct.sorted (by decide +kernel)

/-- To Employment Agencies Act 1958. -/
noncomputable def toEmploymentAgenciesAct : Tree Ref := refs% "
Sch:1 | 6(4) | 6(4)"

theorem toEmploymentAgenciesAct_checked : Checked provisions EmploymentAgenciesAct.provisions toEmploymentAgenciesAct .nil :=
  checked EmploymentAgenciesAct.sorted (by decide +kernel)

/-- To Immigration Act 1959. -/
noncomputable def toImmigrationAct : Tree Ref := refs% "
Sch:1 | 5(5) | 5(5)
Sch:2 | 6(1) | 6(1)
Sch:3 | 57(1)(aa) | 57(1)(aa)
Sch:4 | 57(1)(b) | 57(1)(b)
Sch:5 | 57(1)(c) | 57(1)(c)
Sch:6 | 57(1)(d) | 57(1)(d)
Sch:7 | 57(1)(k) | 57(1)(k)
Sch:8 | 57(1)(l) | 57(1)(l)"

theorem toImmigrationAct_checked : Checked provisions ImmigrationAct.provisions toImmigrationAct .nil :=
  checked ImmigrationAct.sorted (by decide +kernel)

/-- To Organised Crime Act 2015. -/
noncomputable def toOrganisedCrimeAct : Tree Ref := refs% "
Sch:1 | 5(1) | 5(1)
Sch:2 | 6(1) | 6(1)
Sch:3 | 6(2) | 6(2)
Sch:4 | 7(1) | 7(1)
Sch:5 | 7(2) | 7(2)
Sch:6 | 8(1) | 8(1)
Sch:7 | 8(2) | 8(2)
Sch:8 | 9(1) | 9(1)
Sch:9 | 9(2) | 9(2)
Sch:10 | 10(1) | 10(1)
Sch:11 | 10(2) | 10(2)
Sch:12 | 11 | 11
Sch:13 | 12(1) | 12(1)
Sch:14 | 12(2) | 12(2)
Sch:15 | 26(3) | 26(3)
Sch:16 | 26(5) | 26(5)
Sch:17 | 39(5) | 39(5)
Sch:18 | 44(1) | 44(1)
Sch:19 | 73(12) | 73(12)
Sch:20 | 74(2) | 74(2)"

theorem toOrganisedCrimeAct_checked : Checked provisions OrganisedCrimeAct.provisions toOrganisedCrimeAct .nil :=
  checked OrganisedCrimeAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
Sch:1 | 294 | 294
Sch:2 | 354 | 354
Sch:3 | 354A | 354A
Sch:4 | 370 | 370
Sch:5 | 371 | 371
Sch:6 | 372 | 372
Sch:7 | 373 | 373
Sch:8 | 373A | 373A
Sch:9 | 375 | 375
Sch:10 | 376 | 376
Sch:11 | 376A | 376A
Sch:12 | 376AA | 376AA
Sch:13 | 376B | 376B
Sch:14 | 376C | 376C
Sch:15 | 376D | 376D
Sch:16 | 376E | 376E
Sch:17 | 376EA | 376EA
Sch:18 | 376EB | 376EB
Sch:19 | 376EC | 376EC
Sch:20 | 376ED | 376ED
Sch:21 | 376EE | 376EE
Sch:22 | 376F | 376F
Sch:23 | 376H | 376H
Sch:24 | 377BA | 377BA
Sch:25 | 377BB | 377BB
Sch:26 | 377BC | 377BC
Sch:27 | 377BD | 377BD
Sch:28 | 377BE | 377BE
Sch:29 | 377BF | 377BF
Sch:30 | 377BG | 377BG
Sch:31 | 377BH | 377BH
Sch:32 | 377BI | 377BI
Sch:33 | 377BJ | 377BJ
Sch:34 | 377BK | 377BK
Sch:35 | 377BL | 377BL
28(5) | 225C | 225C
29(4) | 188 | 188"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Prevention of Human Trafficking Act 2014. -/
noncomputable def toPreventionOfHumanTraffickingAct : Tree Ref := refs% "
Sch:1 | 3 | 3
Sch:2 | 6 | 6"

theorem toPreventionOfHumanTraffickingAct_checked : Checked provisions PreventionOfHumanTraffickingAct.provisions toPreventionOfHumanTraffickingAct .nil :=
  checked PreventionOfHumanTraffickingAct.sorted (by decide +kernel)

/-- To Societies Act 1966. -/
noncomputable def toSocietiesAct : Tree Ref := refs% "
Sch:1 | 14(2) | 14(2)
Sch:2 | 14(3) | 14(3)
Sch:3 | 15 | 15
Sch:4 | 16 | 16
Sch:5 | 17 | 17
Sch:6 | 18 | 18
Sch:7 | 23(2) | 23(2)"

theorem toSocietiesAct_checked : Checked provisions SocietiesAct.provisions toSocietiesAct .nil :=
  checked SocietiesAct.sorted (by decide +kernel)

/-- To Women’s Charter 1961. -/
noncomputable def toWomensCharter : Tree Ref := refs% "
Sch:1 | 140 | 140
Sch:2 | 141 | 141
Sch:3 | 142 | 142
Sch:4 | 145 | 145
Sch:5 | 146 | 146
Sch:6 | 146A | 146A
Sch:7 | 147 | 147
Sch:8 | 148 | 148"

theorem toWomensCharter_checked : Checked provisions WomensCharter.provisions toWomensCharter .nil :=
  checked WomensCharter.sorted (by decide +kernel)

/-- To Planning Act 1998. -/
noncomputable def toPlanningAct : Tree Ref := refs% "
7(3)(d) | 21(6) | 21(6)"

theorem toPlanningAct_checked : Checked provisions PlanningAct.provisions toPlanningAct .nil :=
  checked PlanningAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
25(1)(a) | 364 | 364"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
28(2) | 48A | 48A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Liquor Control (Supply and Consumption) Act 2015. -/
noncomputable def toLiquorControlSupplyAndConsumptionAct : Tree Ref := refs% "
34 | 14(1) | 14(1)"

theorem toLiquorControlSupplyAndConsumptionAct_checked : Checked provisions LiquorControlSupplyAndConsumptionAct.provisions toLiquorControlSupplyAndConsumptionAct .nil :=
  checked LiquorControlSupplyAndConsumptionAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch:36 | 509 | earlierVersion
5(5)(a)(ii) | 9(a) | earlierLaw
5(5)(b)(ii) | 9(e) | earlierLaw
19(1)(a)(ii) | 9(a) | earlierLaw
27(2)(a)(ii) | 9(b) | earlierLaw
27(2)(b)(ii) | 9(c) | earlierLaw
27(2)(c)(ii) | 9(d) | earlierLaw
36(4) | rule 7 | subsidiary
36(5) | rule 7 | subsidiary"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨390, 245, 0, 9, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toChildrenAndYoungPersonsAct.size + toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.size + toEmploymentOfForeignManpowerAct.size + toEmploymentAgenciesAct.size + toImmigrationAct.size + toOrganisedCrimeAct.size + toPenalCode.size + toPreventionOfHumanTraffickingAct.size + toSocietiesAct.size + toWomensCharter.size + toPlanningAct.size + toCriminalProcedureCode.size + toInterpretationAct.size + toLiquorControlSupplyAndConsumptionAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toChildrenAndYoungPersonsAct_checked
#print axioms toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct_checked
#print axioms toEmploymentOfForeignManpowerAct_checked
#print axioms toEmploymentAgenciesAct_checked
#print axioms toImmigrationAct_checked
#print axioms toOrganisedCrimeAct_checked
#print axioms toPenalCode_checked
#print axioms toPreventionOfHumanTraffickingAct_checked
#print axioms toSocietiesAct_checked
#print axioms toWomensCharter_checked
#print axioms toPlanningAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toInterpretationAct_checked
#print axioms toLiquorControlSupplyAndConsumptionAct_checked

end Law.MassageEstablishmentsAct
