import Law
import Tables.TerrorismSuppressionOfFinancingAct
import Tables.MaritimeOffencesAct
import Tables.TerrorismSuppressionOfBombingsAct
import Tables.InternationallyProtectedPersonsAct
import Tables.HostageTakingAct
import Tables.RadiationProtectionAct
import Tables.PenalCode
import Tables.TerrorismSuppressionOfMisuseOfRadioactiveMaterialAct
import Tables.PoliceForceAct
import Tables.CompaniesAct
import Tables.EvidenceAct
import Tables.MutualAssistanceInCriminalMattersAct
import Tables.ExtraditionAct
/-! Terrorism (Suppression of Financing) Act 2002. 2020 Revised Edition. 225 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.TerrorismSuppressionOfFinancingAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2(1) | 2(1)
Sch1 | 38 | 38
Sch2 | 2(2) | 2(2)
Sch2 | 38 | 38
Sch2:(d)(ii) | (b) | Sch2:(b)
Sch2:(d)(ii) | (c) | Sch2:(c)
Sch2:(c) | (a) | Sch2:(a)
Sch2:(c) | (b) | Sch2:(b)
Sch2:(f) | (a) | Sch2:(a)
Sch2:(f) | (b) | Sch2:(b)
Sch2:(f) | (d) | Sch2:(d)
Sch2:(f) | (e) | Sch2:(e)
2(1)(a) | 3 | 3
2(1)(a) | 4 | 4
2(1)(a) | 5 | 5
2(1)(a) | 6 | 6
2(1)(b) | First | Sch1
2(1)(b) | First | Sch1
2(2) | (3) | 2(3)
2(2)(b)(ii) | Second | Sch2
2(3) | (2) | 2(2)
2(4) | (2) | 2(2)
2(5) | (3) | 2(3)
3(2) | (1) | 3(1)
4(2) | (1) | 4(1)
5(2) | (1) | 5(1)
6(1)(b) | (a) | 6(1)(a)
6(1)(c) | (a) | 6(1)(a)
6(2) | (1) | 6(1)
6(3) | (1) | 6(1)
6A | 3 | 3
6A | 4 | 4
6A | 5 | 5
6A | 6 | 6
6B | 3 | 3
6B | 4 | 4
6B | 5 | 5
6B | 6 | 6
6B | 3 | 3
6B | 4 | 4
6B | 5 | 5
6B | 6 | 6
7(1) | (2) | 7(2)
7(1) | 4(b) | 4(b)
7(1) | 6 | 6
7(2) | (1) | 7(1)
7(2) | 4(b) | 4(b)
7(3) | (1) | 7(1)
7(4) | (1) | 7(1)
7(4)(b) | 4(b) | 4(b)
7(4)(b) | 6 | 6
7(4)(b) | 8 | 8
8(2) | (1) | 8(1)
8(3) | (1) | 8(1)
8(3) | (2) | 8(2)
8(3)(a) | (1)(a) | 8(1)(a)
8(3)(a) | (1)(b) | 8(1)(b)
8(3)(b) | (a) | 8(3)(a)
8(3)(c)(i) | (1) | 8(1)
8(3)(c)(i)(B) | (1)(a) | 8(1)(a)
8(3)(c)(i)(B) | (b) | 8(1)(b)
8(3)(c)(ii) | (2) | 8(2)
8(4) | (1) | 8(1)
8(5) | (1) | 8(1)
8(5) | (2) | 8(2)
9(2) | (1) | 9(1)
9(2)(a) | (1) | 9(1)
9(2)(b) | (1) | 9(1)
9(3) | (2) | 9(2)
10(2) | (1) | 10(1)
10(2)(b) | (a) | 10(2)(a)
10(3) | (1) | 10(1)
10A(1) | (3) | 10A(3)
10A(1)(a) | 8 | 8
10A(1)(a) | 9 | 9
10A(1)(a) | 10 | 10
10A(4) | 8 | 8
10A(4) | 9 | 9
10A(4) | 10 | 10
10B(2)(a) | 8 | 8
10B(2)(a) | 9 | 9
10B(2)(a) | 10 | 10
10B(3) | (1) | 10B(1)
10B(3) | (2) | 10B(2)
10B(4) | (1) | 10B(1)
10B(4) | (2) | 10B(2)
10B(5) | (4) | 10B(4)
10B(6) | (4) | 10B(4)
10B(7) | (3) | 10B(3)
10B(7) | (4) | 10B(4)
10B(8) | (1) | 10B(1)
10B(8) | (2) | 10B(2)
10B(8) | (1) | 10B(1)
10B(8) | (2) | 10B(2)
11(1) | 24 | 24
11(1)(a)(ii) | 24 | 24
11(2) | (1)(b) | 11(1)(b)
11(3) | (1)(b) | 11(1)(b)
11(4) | (1)(b) | 11(1)(b)
12 | 11 | 11
13 | 11(1)(a) | 11(1)(a)
13 | 11(1)(b) | 11(1)(b)
14 | 11(1)(b) | 11(1)(b)
14 | 11(4) | 11(4)
15(1) | 11 | 11
15(1)(b) | (a) | 15(1)(a)
15(2) | (1) | 15(1)
16(1) | 15 | 15
16(2) | 15 | 15
16(2) | (1)(b) | 16(1)(b)
16(3) | (4) | 16(4)
16(4) | (3) | 16(3)
17 | 11(1)(b) | 11(1)(b)
17 | 15(1) | 15(1)
17(a) | 18 | 18
17(a) | 19 | 19
17(b) | 20 | 20
18 | 15(2) | 15(2)
19(1) | 11(1)(a) | 11(1)(a)
19(1) | 11(1)(b) | 11(1)(b)
19(1)(a) | (4) | 19(4)
19(2) | (1)(a) | 19(1)(a)
19(3) | (1)(b) | 19(1)(b)
19(4) | (1)(a) | 19(1)(a)
19(4) | (2)(b) | 19(2)(b)
19(4) | 11(1)(b) | 11(1)(b)
19(4)(b) | (6) | 19(6)
19(4)(c)(ii) | (i) | 19(4)(c)(i)
19(5) | (4)(c) | 19(4)(c)
19(6) | (4)(b) | 19(4)(b)
19(6)(a)(ii) | (i) | 19(6)(a)(i)
19(6)(a)(ii) | 11(1)(a) | 11(1)(a)
19(6)(a)(ii) | 11(1)(b) | 11(1)(b)
20(1) | 11(1)(a) | 11(1)(a)
20(1) | 11(1)(b) | 11(1)(b)
22 | 21 | 21
23(1) | 21 | 21
23(2) | 21 | 21
23(3) | 21 | 21
24(1) | 21(a) | 21(a)
24(1) | (b) | 21(b)
24(2) | (1) | 24(1)
25(1) | 24 | 24
25(2) | (1) | 25(1)
26(1) | 21 | 21
26(2) | 23 | 23
26(2)(b) | (a) | 26(2)(a)
27(1) | 23(3) | 23(3)
27(1) | 24(1) | 24(1)
27(2) | (1) | 27(1)
28 | 24 | 24
28(a) | 11(1)(a) | 11(1)(a)
28(b) | 11(1)(b) | 11(1)(b)
28(c) | 15 | 15
29(a) | 24 | 24
29(b) | 11(1)(b) | 11(1)(b)
29(b) | 11(4) | 11(4)
29(b) | 11(4) | 11(4)
32(2) | (1) | 32(1)
32(2) | (3) | 32(3)
32(3) | (2) | 32(2)
33(2) | (3) | 33(3)
33(3) | (2) | 33(2)
33(4) | (3) | 33(3)
33(5)(b) | (b) | 33(5)(b)
33(6) | (5) | 33(5)
34(1) | 3 | 3
34(1) | 4 | 4
34(1) | 5 | 5
34(2) | 6 | 6
34(2) | 8 | 8
38(a) | First | Sch1
38(b) | Second | Sch2"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
7(1) | 4(b) | 4(b) | fault
7(2) | 4(b) | 4(b) | fault
7(4)(b) | 4(b) | 4(b) | fault"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Maritime Offences Act 2003. -/
noncomputable def toMaritimeOffencesAct : Tree Ref := refs% "
Sch2:1 | 3 | 3
Sch2:1 | 4 | 4
Sch2:1 | 5 | 5
Sch2:1 | 6 | 6
Sch2:1 | 7(4) | 7(4)
Sch2:1 | (5) | 7(5)
Sch2:1 | 8 | 8
Sch2:1 | 9 | 9
Sch2:1 | 10 | 10
Sch2:1 | 11(3) | 11(3)
Sch2:1 | (4) | 11(4)
Sch2:2 | 2 | 2
Sch2:2 | 7(1) | 7(1)
Sch2:2 | 11(1) | 11(1)"

theorem toMaritimeOffencesAct_checked : Checked provisions MaritimeOffencesAct.provisions toMaritimeOffencesAct .nil :=
  checked MaritimeOffencesAct.sorted (by decide +kernel)

/-- To Terrorism (Suppression of Bombings) Act 2007. -/
noncomputable def toTerrorismSuppressionOfBombingsAct : Tree Ref := refs% "
Sch2:2 | 3 | 3"

theorem toTerrorismSuppressionOfBombingsAct_checked : Checked provisions TerrorismSuppressionOfBombingsAct.provisions toTerrorismSuppressionOfBombingsAct .nil :=
  checked TerrorismSuppressionOfBombingsAct.sorted (by decide +kernel)

/-- To Internationally Protected Persons Act 2008. -/
noncomputable def toInternationallyProtectedPersonsAct : Tree Ref := refs% "
Sch2:(a) | 4 | 4
Sch2:(a) | 5 | 5
Sch2:(a) | 6 | 6
Sch2:(a) | 7 | 7
Sch2:(b) | First | Sch1
Sch2:(c) | Second | Sch2
Sch2:(d)(i) | 4 | 4
Sch2:(d)(i) | 5 | 5"

theorem toInternationallyProtectedPersonsAct_checked : Checked provisions InternationallyProtectedPersonsAct.provisions toInternationallyProtectedPersonsAct .nil :=
  checked InternationallyProtectedPersonsAct.sorted (by decide +kernel)

/-- To Hostage-Taking Act 2010. -/
noncomputable def toHostageTakingAct : Tree Ref := refs% "
Sch2 | 3 | 3"

theorem toHostageTakingAct_checked : Checked provisions HostageTakingAct.provisions toHostageTakingAct .nil :=
  checked HostageTakingAct.sorted (by decide +kernel)

/-- To Radiation Protection Act 2007. -/
noncomputable def toRadiationProtectionAct : Tree Ref := refs% "
Sch2:(a) | 29 | 29
Sch2:(a) | 31 | 31
Sch2:(b) | Second | Sch2
Sch2:(d) | 29 | 29
Sch2:(e) | Second | Sch2"

theorem toRadiationProtectionAct_checked : Checked provisions RadiationProtectionAct.provisions toRadiationProtectionAct .nil :=
  checked RadiationProtectionAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
Sch2:(f) | 34 | 34
Sch2:(f) | 35 | 35
Sch2:(f) | 37 | 37"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Terrorism (Suppression of Misuse of Radioactive Material) Act 2017. -/
noncomputable def toTerrorismSuppressionOfMisuseOfRadioactiveMaterialAct : Tree Ref := refs% "
Sch2 | 4 | 4
Sch2 | 5 | 5
Sch2 | 6(1) | 6(1)
Sch2 | 7(1) | 7(1)
Sch2 | 8 | 8
Sch2 | 9 | 9
Sch2 | 10 | 10"

theorem toTerrorismSuppressionOfMisuseOfRadioactiveMaterialAct_checked : Checked provisions TerrorismSuppressionOfMisuseOfRadioactiveMaterialAct.provisions toTerrorismSuppressionOfMisuseOfRadioactiveMaterialAct .nil :=
  checked TerrorismSuppressionOfMisuseOfRadioactiveMaterialAct.sorted (by decide +kernel)

/-- To Police Force Act 2004. -/
noncomputable def toPoliceForceAct : Tree Ref := refs% "
2(1) | 64 | 64"

theorem toPoliceForceAct_checked : Checked provisions PoliceForceAct.provisions toPoliceForceAct .nil :=
  checked PoliceForceAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
10B(5) | 6 | 6"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Evidence Act 1893. -/
noncomputable def toEvidenceAct : Tree Ref := refs% "
10B(10) | 3(7) | 3(7)
10B(10) | 128A(6) | 128A(6)"

theorem toEvidenceAct_checked : Checked provisions EvidenceAct.provisions toEvidenceAct .nil :=
  checked EvidenceAct.sorted (by decide +kernel)

/-- To Mutual Assistance in Criminal Matters Act 2000. -/
noncomputable def toMutualAssistanceInCriminalMattersAct : Tree Ref := refs% "
32(1) | 17 | 17
32(3) | 17 | 17"

theorem toMutualAssistanceInCriminalMattersAct_checked : Checked provisions MutualAssistanceInCriminalMattersAct.provisions toMutualAssistanceInCriminalMattersAct .nil :=
  checked MutualAssistanceInCriminalMattersAct.sorted (by decide +kernel)

/-- To Extradition Act 1968. -/
noncomputable def toExtraditionAct : Tree Ref := refs% "
33(1) | First | Sch1
33(2) | 4 | 4
33(4) | 4 | 4
33(5)(b) | 4 | 4
33(6) | 4 | 4
33(6) | 3 | 3
33(7)(a) | 4 | 4"

theorem toExtraditionAct_checked : Checked provisions ExtraditionAct.provisions toExtraditionAct .nil :=
  checked ExtraditionAct.sorted (by decide +kernel)

def counts : Counts := ⟨348, 225, 3, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toMaritimeOffencesAct.size + toTerrorismSuppressionOfBombingsAct.size + toInternationallyProtectedPersonsAct.size + toHostageTakingAct.size + toRadiationProtectionAct.size + toPenalCode.size + toTerrorismSuppressionOfMisuseOfRadioactiveMaterialAct.size + toPoliceForceAct.size + toCompaniesAct.size + toEvidenceAct.size + toMutualAssistanceInCriminalMattersAct.size + toExtraditionAct.size, ownMissing.size, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toMaritimeOffencesAct_checked
#print axioms toTerrorismSuppressionOfBombingsAct_checked
#print axioms toInternationallyProtectedPersonsAct_checked
#print axioms toHostageTakingAct_checked
#print axioms toRadiationProtectionAct_checked
#print axioms toPenalCode_checked
#print axioms toTerrorismSuppressionOfMisuseOfRadioactiveMaterialAct_checked
#print axioms toPoliceForceAct_checked
#print axioms toCompaniesAct_checked
#print axioms toEvidenceAct_checked
#print axioms toMutualAssistanceInCriminalMattersAct_checked
#print axioms toExtraditionAct_checked

end Law.TerrorismSuppressionOfFinancingAct
