import Law
import Tables.CriminalLawTemporaryProvisionsAct
import Tables.SecuritiesAndFuturesAct
import Tables.ArmsOffencesAct
import Tables.HostageTakingAct
import Tables.InternalSecurityAct
import Tables.KidnappingAct
import Tables.MisuseOfDrugsAct
import Tables.PenalCode
import Tables.SocietiesAct
import Tables.OrganisedCrimeAct
import Tables.PoliceForceAct
import Tables.IndustrialRelationsAct
import Tables.EvidenceAct
import Tables.RegistrationOfCriminalsAct
import Tables.IntoxicatingSubstancesAct
/-! Criminal Law (Temporary Provisions) Act 1955. 2020 Revised Edition. 216 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CriminalLawTemporaryProvisionsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 5 | 5
Sch1 | 6(5) | 6(5)
Sch1:(7) | 6(6) | 6(6)
Sch2 | 16(1) | 16(1)
Sch3 | 35 | 35
Sch4 | 30(3) | 30(3)
3(4) | (3) | 3(3)
5 | 1 | Sch1:Part1
5 | First | Sch1
6(2) | (1) | 6(1)
6(3) | (1) | 6(1)
6(4) | (1) | 6(1)
6(5) | (2) | 6(2)
6(5)(c) | 2 | Sch1:Part2
6(5)(c) | First | Sch1
6(6) | (4) | 6(4)
6(6)(c) | 2 | Sch1:Part2
6(6)(c) | First | Sch1
6(7) | (4) | 6(4)
6(8) | (2) | 6(2)
6(8) | (4) | 6(4)
6(9) | (2) | 6(2)
6(9) | (4) | 6(4)
7 | 6 | 6
13(2) | (1) | 13(1)
13(3) | (1) | 13(1)
14(3) | (2) | 14(2)
16(1) | Second | Sch2
16(2) | (1) | 16(1)
16(3) | (1) | 16(1)
18 | 9 | 9
22(2) | (1) | 22(1)
24(2) | (1) | 24(1)
26(2) | (1) | 26(1)
27(1) | 27A | 27A
27(1) | 27B | 27B
27(1) | 27C | 27C
27(1)(d) | (2) | 27(2)
27(1)(d) | (3) | 27(3)
27(1)(d) | 30(1) | 30(1)
27(1)(d) | 32 | 32
27(1)(d) | 38 | 38
27(2) | (3) | 27(3)
27(2) | 27A | 27A
27(3) | (2) | 27(2)
27A(1) | (2) | 27A(2)
27A(1)(c) | 27B(1) | 27B(1)
27A(2) | (1) | 27A(1)
27A(2)(a) | 44 | 44
27A(2)(a) | 45 | 45
27A(2)(b) | 30(1) | 30(1)
27A(2)(b) | 32 | 32
27A(2)(b) | 38 | 38
27A(3) | (2) | 27A(2)
27A(3)(a) | (1) | 27A(1)
27A(3)(b) | (1) | 27A(1)
27A(3)(c) | (5) | 27A(5)
27A(3)(c) | 27B(1) | 27B(1)
27A(4) | (2) | 27A(2)
27A(4) | (3) | 27A(3)
27A(5)(b) | 27(2) | 27(2)
27B(1) | 27A(1)(c) | 27A(1)(c)
27B(2) | (1) | 27B(1)
27B(3) | 27A | 27A
27B(4) | 27A | 27A
27C(1)(a) | 27A | 27A
27C(1)(b) | 27A | 27A
27C(2) | (1) | 27C(1)
27C(3) | 27A | 27A
27C(3)(b) | (1) | 27C(1)
27C(4) | (2)(d) | 27C(2)(d)
27C(4)(a) | (1)(a) | 27C(1)(a)
27C(4)(b) | (1)(b) | 27C(1)(b)
27C(4)(c) | (1) | 27C(1)
30(2) | (1) | 30(1)
30(3) | Fourth | Sch4
31(1) | 30(1) | 30(1)
31(1) | 39 | 39
32(1) | 30(1) | 30(1)
32(1) | 31(3) | 31(3)
32(2) | 31 | 31
32(2) | (1) | 32(1)
32(2) | 30(1) | 30(1)
33(1) | 30(1) | 30(1)
33(1) | 32 | 32
33(1) | 49 | 49
33(2)(a) | (1) | 33(1)
33(2)(b) | 49 | 49
33(3) | (1) | 33(1)
33(3) | (2) | 33(2)
33(4) | (1) | 33(1)
35 | Third | Sch3
38(1) | 31(3) | 31(3)
38(2) | 31(3) | 31(3)
38A | 30(1) | 30(1)
38A | 32 | 32
38A | 31(3) | 31(3)
38A | 38 | 38
40(3) | 49 | 49
41 | 49 | 49
42(1) | 30(1) | 30(1)
42(2) | 30(1) | 30(1)
42(3) | 30(1) | 30(1)
42(4) | (2) | 42(2)
42(4) | (3) | 42(3)
43(2) | (1) | 43(1)
43(3) | (1) | 43(1)
43(4) | (1) | 43(1)
43(5) | (4) | 43(4)
43(6) | (1) | 43(1)
43(6) | (4) | 43(4)
43(7) | (1) | 43(1)
43(7) | (4) | 43(4)
43(9) | 30(1) | 30(1)
44(1) | 30(1) | 30(1)
45(1) | 30(1) | 30(1)
45(2) | (1) | 45(1)
47(1) | 44 | 44
47(1) | 45 | 45
47(1) | 46 | 46
47(2) | 44(2) | 44(2)
47(2) | 46 | 46
47(3) | 44(3) | 44(3)
47(4) | (5) | 47(5)
47(4) | 44(3) | 44(3)
47(4) | 45(1) | 45(1)
47(5) | (4) | 47(4)
47(5) | 44(3) | 44(3)
47(5) | 45(1) | 45(1)
47(6) | 33(3) | 33(3)
49(2) | (1) | 49(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Securities and Futures Act 2001. -/
noncomputable def toSecuritiesAndFuturesAct : Tree Ref := refs% "
Sch1:29(a) | 2(1) | 2(1)"

theorem toSecuritiesAndFuturesAct_checked : Checked provisions SecuritiesAndFuturesAct.provisions toSecuritiesAndFuturesAct .nil :=
  checked SecuritiesAndFuturesAct.sorted (by decide +kernel)

/-- To Arms Offences Act 1973. -/
noncomputable def toArmsOffencesAct : Tree Ref := refs% "
Sch2:1 | 3 | 3
Sch2:1 | 6 | 6
Sch2:1 | 7 | 7
Sch2:2 | 3 | 3
Sch2:2 | 4 | 4
Sch3:1 | 3 | 3
Sch3:1 | 4 | 4
Sch3:1 | 6 | 6
Sch3:1 | 7 | 7"

theorem toArmsOffencesAct_checked : Checked provisions ArmsOffencesAct.provisions toArmsOffencesAct .nil :=
  checked ArmsOffencesAct.sorted (by decide +kernel)

/-- To Hostage-Taking Act 2010. -/
noncomputable def toHostageTakingAct : Tree Ref := refs% "
Sch3:3 | 3 | 3"

theorem toHostageTakingAct_checked : Checked provisions HostageTakingAct.provisions toHostageTakingAct .nil :=
  checked HostageTakingAct.sorted (by decide +kernel)

/-- To Internal Security Act 1960. -/
noncomputable def toInternalSecurityAct : Tree Ref := refs% "
Sch3:4 | 58 | 58
Sch3:4 | 59 | 59"

theorem toInternalSecurityAct_checked : Checked provisions InternalSecurityAct.provisions toInternalSecurityAct .nil :=
  checked InternalSecurityAct.sorted (by decide +kernel)

/-- To Kidnapping Act 1961. -/
noncomputable def toKidnappingAct : Tree Ref := refs% "
Sch3:5 | 3 | 3
Sch3:5 | 4 | 4
Sch3:5 | 5 | 5"

theorem toKidnappingAct_checked : Checked provisions KidnappingAct.provisions toKidnappingAct .nil :=
  checked KidnappingAct.sorted (by decide +kernel)

/-- To Misuse of Drugs Act 1973. -/
noncomputable def toMisuseOfDrugsAct : Tree Ref := refs% "
Sch3:6 | 5 | 5
27C(2)(c)(ii) | 40D | 40D
47(7) | 3 | 3
47(7) | 3 | 3"

theorem toMisuseOfDrugsAct_checked : Checked provisions MisuseOfDrugsAct.provisions toMisuseOfDrugsAct .nil :=
  checked MisuseOfDrugsAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
Sch3:7 | 143 | 143
Sch3:7 | 144 | 144
Sch3:7 | 145 | 145
Sch3:7 | 147 | 147
Sch3:7 | 148 | 148
Sch3:7 | 307 | 307
Sch3:7 | 323 | 323
Sch3:7 | 324 | 324
Sch3:7 | 325 | 325
Sch3:7 | 326 | 326
Sch3:7 | 327 | 327
Sch3:7 | 332 | 332
Sch3:7 | 333 | 333
Sch3:7 | 346 | 346
Sch3:7 | 347 | 347
Sch3:7 | 352 | 352
Sch3:7 | 353 | 353
Sch3:7 | 356 | 356
Sch3:7 | 357 | 357
Sch3:7 | 363 | 363
Sch3:7 | 363A | 363A
Sch3:7 | 364 | 364
Sch3:7 | 364A | 364A
Sch3:7 | 365 | 365
Sch3:7 | 368 | 368
Sch3:7 | 384 | 384
Sch3:7 | 385 | 385
Sch3:7 | 386 | 386
Sch3:7 | 387 | 387
Sch3:7 | 392 | 392
Sch3:7 | 393 | 393
Sch3:7 | 394 | 394
Sch3:7 | 395 | 395
Sch3:7 | 396 | 396
Sch3:7 | 397 | 397
Sch3:7 | 399 | 399
Sch3:7 | 400 | 400
Sch3:7 | 401 | 401
Sch3:7 | 402 | 402
Sch3:7 | 447 | 447
Sch3:7 | 448 | 448
Sch3:7 | 449 | 449
Sch3:7 | 450 | 450
Sch3:7 | 451 | 451
Sch3:7 | 452 | 452
Sch3:7 | 453 | 453
Sch3:7 | 506 | 506
Sch3:7 | 512 | 512
Sch3:7 | 5 | Chap5
17(1) | 23 | Chap23"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toPenalCodeMissing : Tree Ref := refs% "
Sch3:7 | 364A | 364A | old law on purpose"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode toPenalCodeMissing :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Societies Act 1966. -/
noncomputable def toSocietiesAct : Tree Ref := refs% "
Sch3:8 | 14 | 14
Sch3:8 | 15 | 15"

theorem toSocietiesAct_checked : Checked provisions SocietiesAct.provisions toSocietiesAct .nil :=
  checked SocietiesAct.sorted (by decide +kernel)

/-- To Organised Crime Act 2015. -/
noncomputable def toOrganisedCrimeAct : Tree Ref := refs% "
Sch4:1 | 48(1) | 48(1)"

theorem toOrganisedCrimeAct_checked : Checked provisions OrganisedCrimeAct.provisions toOrganisedCrimeAct .nil :=
  checked OrganisedCrimeAct.sorted (by decide +kernel)

/-- To Police Force Act 2004. -/
noncomputable def toPoliceForceAct : Tree Ref := refs% "
2(c) | 8 | Part8"

theorem toPoliceForceAct_checked : Checked provisions PoliceForceAct.provisions toPoliceForceAct .nil :=
  checked PoliceForceAct.sorted (by decide +kernel)

/-- To Industrial Relations Act 1960. -/
noncomputable def toIndustrialRelationsAct : Tree Ref := refs% "
6(10)(a) | 21(2) | 21(2)
6(10)(a) | 23(1) | 23(1)
6(10)(b) | 31 | 31
6(10)(c) | 74(1) | 74(1)"

theorem toIndustrialRelationsAct_checked : Checked provisions IndustrialRelationsAct.provisions toIndustrialRelationsAct .nil :=
  checked IndustrialRelationsAct.sorted (by decide +kernel)

/-- To Evidence Act 1893. -/
noncomputable def toEvidenceAct : Tree Ref := refs% "
16(3) | 128 | 128"

theorem toEvidenceAct_checked : Checked provisions EvidenceAct.provisions toEvidenceAct .nil :=
  checked EvidenceAct.sorted (by decide +kernel)

/-- To Registration of Criminals Act 1949. -/
noncomputable def toRegistrationOfCriminalsAct : Tree Ref := refs% "
27C(2)(b) | 4 | 4
27C(2)(b) | 13F | 13F"

theorem toRegistrationOfCriminalsAct_checked : Checked provisions RegistrationOfCriminalsAct.provisions toRegistrationOfCriminalsAct .nil :=
  checked RegistrationOfCriminalsAct.sorted (by decide +kernel)

/-- To Intoxicating Substances Act 1987. -/
noncomputable def toIntoxicatingSubstancesAct : Tree Ref := refs% "
27C(2)(c)(i) | 26D | 26D"

theorem toIntoxicatingSubstancesAct_checked : Checked provisions IntoxicatingSubstancesAct.provisions toIntoxicatingSubstancesAct .nil :=
  checked IntoxicatingSubstancesAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
17(1) | 5 | treaty
27A(6) | 27 | earlierVersion
27A(6) | 37 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨311, 213, 1, 3, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toSecuritiesAndFuturesAct.size + toArmsOffencesAct.size + toHostageTakingAct.size + toInternalSecurityAct.size + toKidnappingAct.size + toMisuseOfDrugsAct.size + toPenalCode.size + toSocietiesAct.size + toOrganisedCrimeAct.size + toPoliceForceAct.size + toIndustrialRelationsAct.size + toEvidenceAct.size + toRegistrationOfCriminalsAct.size + toIntoxicatingSubstancesAct.size, toPenalCodeMissing.size, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toSecuritiesAndFuturesAct_checked
#print axioms toArmsOffencesAct_checked
#print axioms toHostageTakingAct_checked
#print axioms toInternalSecurityAct_checked
#print axioms toKidnappingAct_checked
#print axioms toMisuseOfDrugsAct_checked
#print axioms toPenalCode_checked
#print axioms toSocietiesAct_checked
#print axioms toOrganisedCrimeAct_checked
#print axioms toPoliceForceAct_checked
#print axioms toIndustrialRelationsAct_checked
#print axioms toEvidenceAct_checked
#print axioms toRegistrationOfCriminalsAct_checked
#print axioms toIntoxicatingSubstancesAct_checked

end Law.CriminalLawTemporaryProvisionsAct
