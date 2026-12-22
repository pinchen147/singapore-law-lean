import Law
import Tables.PublicEntertainmentsAct
import Tables.CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct
import Tables.MisuseOfDrugsAct
import Tables.OrganisedCrimeAct
import Tables.PenalCode
import Tables.PreventionOfHumanTraffickingAct
import Tables.SocietiesAct
import Tables.WomensCharter
import Tables.PlanningAct
import Tables.CriminalProcedureCode
/-! Public Entertainments Act 1958. 2020 Revised Edition. 155 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PublicEntertainmentsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2(1) | 2(1)
Sch1 | (2) | 2(2)
Sch1 | (5) | 2(5)
Sch1:1(g) | (a) | Sch1:1(a)
Sch1:1(g) | (f) | Sch1:1(f)
Sch1:1(d) | (a) | Sch1:1(a)
Sch1:1(d) | (f) | Sch1:1(f)
Sch2 | 2(5) | 2(5)
Sch2 | 14(3) | 14(3)
2(1)(b) | First | Sch1
2(1)(b) | 3 | 3
2(1)(b) | 3(2) | 3(2)
2(1)(a) | 24 | 24
2(1)(a) | 25 | 25
2(1)(a) | 26 | 26
2(1)(a) | 27 | 27
2(1)(a) | 31 | 31
2(1)(a)(i) | 16 | 16
2(1)(a)(i) | 17 | 17
2(1)(a)(i) | 18 | 18
2(1)(b) | First | Sch1
2(1)(b) | 20 | 20
2(1)(b) | 3 | 3
2(2) | (1) | 2(1)
2(2) | 16(7) | 16(7)
2(2) | First | Sch1
2(6) | (5) | 2(5)
5(2) | (1) | 5(1)
5(3) | (1) | 5(1)
6 | 5 | 5
7 | 5 | 5
10(3) | (2) | 10(2)
10(3) | 15 | 15
10(4) | (2) | 10(2)
11(2) | 15(1) | 15(1)
11(3) | (1) | 11(1)
11(3) | (2) | 11(2)
11(4) | (1) | 11(1)
11(4) | (2) | 11(2)
11(4)(b) | 15(1) | 15(1)
11(5) | (4) | 11(4)
14(2) | 5(3)(a) | 5(3)(a)
14(3) | (5) | 14(5)
14(3)(a) | Second | Sch2
14(4) | 15(1) | 15(1)
14(4) | (1)(e) | 14(1)(e)
15(1) | 10 | 10
15(1) | 11 | 11
15(1) | 14(4) | 14(4)
15(1) | 28(1)(c) | 28(1)(c)
15(2)(a) | 28(1)(c) | 28(1)(c)
15(3) | 14 | 14
16(5) | (4) | 16(4)
16(7) | 17 | 17
16(7) | 18 | 18
17(2)(a) | (1) | 17(1)
17(2)(b) | (1)(a) | 17(1)(a)
17(2)(c) | 16 | 16
18(1) | 16(2) | 16(2)
18(1) | (6) | 16(6)
18(2) | (1) | 18(1)
19 | 20 | 20
19 | 21 | 21
19 | 22 | 22
19(a)(i) | 20 | 20
19(a) | 10(1) | 10(1)
19(b) | 11(4) | 11(4)
19(c) | 13(1) | 13(1)
19(d) | 14(1) | 14(1)
19(e) | 16(2) | 16(2)
19(e) | 16(3) | 16(3)
19(f) | 17(2) | 17(2)
19(g) | 18(1) | 18(1)
21(2)(b) | 33 | 33
21(3) | (1) | 21(1)
21(5) | (1) | 21(1)
22 | 21 | 21
23(2)(a) | 16 | 16
23(2)(a) | 17 | 17
23(2)(a) | 18 | 18
24(2)(c) | (1) | 24(1)
24(2)(d) | (c) | 24(2)(c)
24(2)(e) | 25(6) | 25(6)
24(2)(e) | (c) | 24(2)(c)
24(3) | (2)(c) | 24(2)(c)
24(4) | (2) | 24(2)
24(5) | (4)(b) | 24(4)(b)
24(5)(a) | 25(6) | 25(6)
24(6) | 25 | 25
24(6) | 26 | 26
25(1) | 24 | 24
25(1)(f) | (e) | 25(1)(e)
25(4) | (1)(c) | 25(1)(c)
25(5) | (6) | 25(6)
25(5) | (1)(b) | 25(1)(b)
25(6) | (5) | 25(5)
25(6) | 24(2)(e) | 24(2)(e)
25(7)(a) | (1) | 25(1)
25(7)(b) | (1)(c) | 25(1)(c)
26(1) | 25(6) | 25(6)
26(2) | (1)(b) | 26(1)(b)
28(1)(e) | (a) | 28(1)(a)
28(1)(e) | (b) | 28(1)(b)
28(1)(f) | (c) | 28(1)(c)
28(1)(f) | (d) | 28(1)(d)
28(2) | (1) | 28(1)
33(2)(a) | 16 | 16
33(2)(a) | 17 | 17
33(2)(a) | 18 | 18"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Corruption, Drug Trafficking and Other Serious Crimes (Confiscation of Benefits) Act 1992. -/
noncomputable def toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct : Tree Ref := refs% "
Sch2 | 50 | 50
Sch2 | 51 | 51
Sch2 | 53 | 53
Sch2 | 54 | 54"

theorem toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct_checked : Checked provisions CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.provisions toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct .nil :=
  checked CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.sorted (by decide +kernel)

/-- To Misuse of Drugs Act 1973. -/
noncomputable def toMisuseOfDrugsAct : Tree Ref := refs% "
Sch2 | 5 | 5
Sch2 | 6 | 6
Sch2 | 7 | 7
Sch2 | 8 | 8
Sch2 | 8A | 8A
Sch2 | 9 | 9
Sch2:7 | 10 | 10
Sch2:7 | 10A | 10A
Sch2:7 | 11 | 11
Sch2:10 | 11A | 11A
Sch2:10 | 11E | 11E
Sch2:10 | 13 | 13"

theorem toMisuseOfDrugsAct_checked : Checked provisions MisuseOfDrugsAct.provisions toMisuseOfDrugsAct .nil :=
  checked MisuseOfDrugsAct.sorted (by decide +kernel)

/-- To Organised Crime Act 2015. -/
noncomputable def toOrganisedCrimeAct : Tree Ref := refs% "
Sch2:10 | 5 | 5
Sch2:10 | 6 | 6
Sch2:10 | 7 | 7
Sch2:10 | 8 | 8
Sch2:10 | 9 | 9
Sch2:10 | 10 | 10
Sch2:10 | 11 | 11
Sch2:10 | 12 | 12
Sch2:10 | 13 | 13"

theorem toOrganisedCrimeAct_checked : Checked provisions OrganisedCrimeAct.provisions toOrganisedCrimeAct .nil :=
  checked OrganisedCrimeAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
Sch2:10 | 372 | 372
Sch2:2 | 373 | 373
Sch2:3 | 373A | 373A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Prevention of Human Trafficking Act 2014. -/
noncomputable def toPreventionOfHumanTraffickingAct : Tree Ref := refs% "
Sch2 | 3 | 3
Sch2 | 5 | 5
Sch2 | 6 | 6"

theorem toPreventionOfHumanTraffickingAct_checked : Checked provisions PreventionOfHumanTraffickingAct.provisions toPreventionOfHumanTraffickingAct .nil :=
  checked PreventionOfHumanTraffickingAct.sorted (by decide +kernel)

/-- To Societies Act 1966. -/
noncomputable def toSocietiesAct : Tree Ref := refs% "
Sch2 | 14 | 14
Sch2 | 15 | 15
Sch2 | 16 | 16
Sch2 | 17 | 17
Sch2 | 18 | 18
Sch2 | 23 | 23"

theorem toSocietiesAct_checked : Checked provisions SocietiesAct.provisions toSocietiesAct .nil :=
  checked SocietiesAct.sorted (by decide +kernel)

/-- To Women’s Charter 1961. -/
noncomputable def toWomensCharter : Tree Ref := refs% "
Sch2 | 140 | 140
Sch2 | 141 | 141
Sch2 | 142 | 142
Sch2 | 146 | 146
Sch2:5 | 147 | 147
Sch2:5 | 148 | 148"

theorem toWomensCharter_checked : Checked provisions WomensCharter.provisions toWomensCharter .nil :=
  checked WomensCharter.sorted (by decide +kernel)

/-- To Planning Act 1998. -/
noncomputable def toPlanningAct : Tree Ref := refs% "
2(3)(a) | 21(6) | 21(6)"

theorem toPlanningAct_checked : Checked provisions PlanningAct.provisions toPlanningAct .nil :=
  checked PlanningAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
26(1)(a) | 364 | 364
27(2) | 65 | 65"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

def counts : Counts := ⟨329, 155, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.size + toMisuseOfDrugsAct.size + toOrganisedCrimeAct.size + toPenalCode.size + toPreventionOfHumanTraffickingAct.size + toSocietiesAct.size + toWomensCharter.size + toPlanningAct.size + toCriminalProcedureCode.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct_checked
#print axioms toMisuseOfDrugsAct_checked
#print axioms toOrganisedCrimeAct_checked
#print axioms toPenalCode_checked
#print axioms toPreventionOfHumanTraffickingAct_checked
#print axioms toSocietiesAct_checked
#print axioms toWomensCharter_checked
#print axioms toPlanningAct_checked
#print axioms toCriminalProcedureCode_checked

end Law.PublicEntertainmentsAct
