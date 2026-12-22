import Law
import Tables.RegistrationOfCriminalsAct
import Tables.PenalCode
import Tables.ArmsOffencesAct
import Tables.BanishmentAct
import Tables.CasinoControlAct
import Tables.ChitFundsAct
import Tables.CommonGamingHousesAct
import Tables.CompaniesAct
import Tables.ComputerMisuseAct
import Tables.CriminalProcedureCode
import Tables.CustomsAct
import Tables.EmploymentAct
import Tables.ForeignRecruitingAct
import Tables.HirePurchaseAct
import Tables.HostageTakingAct
import Tables.KidnappingAct
import Tables.LandTitlesAct
import Tables.MisuseOfDrugsAct
import Tables.MoneylendersAct
import Tables.NewspaperAndPrintingPressesAct
import Tables.OrganisedCrimeAct
import Tables.PublicTrusteeAct
import Tables.RailwaysAct
import Tables.RegistrationOfDeedsAct
import Tables.RoadTrafficAct
import Tables.SeditionAct
import Tables.SocietiesAct
import Tables.TradeDisputesAct
import Tables.UndesirablePublicationsAct
import Tables.VandalismAct
import Tables.WomensCharter
import Tables.CentralProvidentFundAct
import Tables.CopyrightAct
import Tables.EarlyChildhoodDevelopmentCentresAct
import Tables.EmploymentOfForeignManpowerAct
import Tables.ForeignEmployeeDormitoriesAct
import Tables.GoodsAndServicesTaxAct
import Tables.ImmigrationAct
import Tables.InfrastructureProtectionAct
import Tables.MentalCapacityAct
import Tables.PassportsAct
import Tables.PreventionOfHumanTraffickingAct
import Tables.PropertyTaxAct
import Tables.RemoteGamblingAct
import Tables.SecuritiesAndFuturesAct
import Tables.SilverSupportSchemeAct
import Tables.StampDutiesAct
import Tables.TerrorismSuppressionOfFinancingAct
import Tables.TerrorismSuppressionOfMisuseOfRadioactiveMaterialAct
import Tables.TradeMarksAct
import Tables.UnitedNationsAct
import Tables.WorkInjuryCompensationAct
import Tables.WorkforceSingaporeAgencyAct
import Tables.WorkplaceSafetyAndHealthAct
import Tables.ArmsAndExplosivesAct
import Tables.BettingAct
import Tables.DangerousFireworksAct
import Tables.InternalSecurityAct
import Tables.PoliceForceAct
import Tables.PrisonsAct
import Tables.CriminalLawTemporaryProvisionsAct
import Tables.ChildrenAndYoungPersonsAct
import Tables.IntoxicatingSubstancesAct
/-! Registration of Criminals Act 1949. 2020 Revised Edition. 682 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.RegistrationOfCriminalsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2 | 2
Sch1 | 15 | 15
Sch2 | 2 | 2
Sch2 | 7(1) | 7(1)
Sch2 | 15 | 15
Sch3 | 7C(a) | 7C(a)
Sch3 | 15 | 15
2(e) | First | Sch1
2(e) | Second | Sch2
2(e) | 13F | 13F
2(a) | 13A(3) | 13A(3)
2(b) | 13A(3) | 13A(3)
2(e) | 4 | 4
2(e) | 3 | 3
4(1)(d) | 5 | 5
6 | 7 | 7
6(a) | 9 | 9
6(a) | 11 | 11
6(a) | 12 | 12
6(c) | 5 | 5
7(1)(a) | Second | Sch2
7(3) | (2) | 7(2)
7(3) | 4 | 4
7(3) | 6 | 6
7B(1) | 7C | 7C
7B(2) | 7C | 7C
7C | 7B | 7B
7C(a) | Third | Sch3
7C(g) | 7B | 7B
7C(g) | 7D | 7D
7D(1) | 7C | 7C
7D(2) | (1) | 7D(1)
7D(3) | (1) | 7D(1)
7D(5) | (2) | 7D(2)
7D(5) | 7E(1)(b) | 7E(1)(b)
7E(1) | (2) | 7E(2)
7E(2) | (1)(a) | 7E(1)(a)
7E(2) | (c) | 7E(1)(c)
7E(3) | (2) | 7E(2)
7E(3) | (1)(a) | 7E(1)(a)
7E(3) | (c) | 7E(1)(c)
7E(3) | (2)(a) | 7E(2)(a)
7E(3) | (b) | 7E(2)(b)
7E(3) | (c) | 7E(2)(c)
7E(3) | (d) | 7E(2)(d)
7F(1)(a) | 7A(1) | 7A(1)
7F(2) | 7A(1) | 7A(1)
10 | 8(c) | 8(c)
10(b) | 8(c) | 8(c)
11(3) | (2) | 11(2)
11(4) | 7 | 7
12(2) | (1)(d) | 12(1)(d)
13(2) | (1) | 13(1)
13A(1)(d) | (2) | 13A(2)
13A(1)(d) | 13D | 13D
13A(2) | (3) | 13A(3)
13A(2) | (4) | 13A(4)
13A(3) | (2) | 13A(2)
13A(4) | (2) | 13A(2)
13A(4) | 13C | 13C
13B(2) | (1) | 13B(1)
13B(2) | 3 | Part3
13C(2) | (1) | 13C(1)
13C(3) | (1) | 13C(1)
13D(1) | (2) | 13D(2)
13D(1) | (3) | 13D(3)
13D(2) | (1) | 13D(1)
13D(3) | (2) | 13D(2)
13E(2) | (1) | 13E(1)
13E(5)(b) | (1) | 13E(1)
13G | 13B(1)(a) | 13B(1)(a)
13G | 13D | 13D
13G(f) | 7 | 7
13G(f) | 2 | Part2
13I(1)(b) | (2) | 13I(2)
13I(2) | (1)(b) | 13I(1)(b)
13I(2)(a)(ii) | (1)(a) | 13I(1)(a)
13I(2)(b) | (1)(d) | 13I(1)(d)
13I(3) | (1)(b) | 13I(1)(b)
13I(5) | 4 | 4
13I(5) | 5 | 5
13I(6)(b) | 9 | 9
13I(6)(b) | 7 | 7
13I(6)(c) | 2A | Part2A
13I(6)(c) | 3 | 3
14(1) | (2) | 14(2)
14(2) | (1) | 14(1)
14(2) | (1) | 14(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
Sch1 | 6 | Chap6
Sch1 | 131 | 131
Sch1 | 226 | 226
Sch1 | 12 | Chap12
Sch1 | 302 | 302
Sch1 | 304 | 304
Sch1 | 312 | 312
Sch1 | 363 | 363
Sch1 | 376 | 376
Sch1 | 379 | 379
Sch1 | 429 | 429
Sch1 | 447 | 447
Sch1 | 465 | 465
Sch1 | 489A | 489A
Sch1 | 5 | Chap5
Sch1 | 5A | Chap5A
Sch1 | 511 | 511
Sch1 | 130E | 130E
Sch1 | 363A | 363A
Sch1 | 364A | 364A
Sch1 | 375 | 375
Sch1 | 376 | 376
Sch1 | 376A | 376A
Sch1 | 376B | 376B
Sch1 | 376C | 376C
Sch1 | 376D | 376D
Sch1 | 376E | 376E
Sch1 | 376F | 376F
Sch1 | 376G | 376G
Sch1 | 377 | 377
Sch1 | 377B(4) | 377B(4)
Sch1 | 473A | 473A
Sch1 | 473B | 473B
Sch1 | 5 | Chap5
Sch1 | 5A | Chap5A
Sch1 | 511 | 511
Sch1 | 182 | 182
Sch1 | 204A | 204A
Sch1 | 268A | 268A
Sch1 | 268B | 268B
Sch1 | 272 | 272
Sch1 | 273 | 273
Sch1 | 274 | 274
Sch1 | 275 | 275
Sch1 | 276 | 276
Sch1 | 277 | 277
Sch1 | 278 | 278
Sch1 | 284 | 284
Sch1 | 285 | 285
Sch1 | 287 | 287
Sch1 | 288 | 288
Sch1 | 289 | 289
Sch1 | 292A | 292A
Sch1 | 304B | 304B
Sch1 | 304C | 304C
Sch1 | 308A | 308A
Sch1 | 308B | 308B
Sch1 | 323A | 323A
Sch1 | 334A | 334A
Sch1 | 335A | 335A
Sch1 | 335B | 335B
Sch1 | 376AA | 376AA
Sch1 | 376EA | 376EA
Sch1 | 376EB | 376EB
Sch1 | 376EC | 376EC
Sch1 | 376ED | 376ED
Sch1 | 376EE | 376EE
Sch1 | 376G | 376G
Sch1 | 376H | 376H
Sch1 | 377B | 377B
Sch1 | 377BB | 377BB
Sch1 | 377BC | 377BC
Sch1 | 377BD | 377BD
Sch1 | 377BE | 377BE
Sch1 | 377BF | 377BF
Sch1 | 377BG | 377BG
Sch1 | 377BH | 377BH
Sch1 | 377BI | 377BI
Sch1 | 377BJ | 377BJ
Sch1 | 377BK | 377BK
Sch1 | 377BL | 377BL
Sch1 | 407 | 407
Sch1 | 408 | 408
Sch1 | 409 | 409
Sch1 | 416A | 416A
Sch1 | 420A | 420A
Sch1 | 424A | 424A
Sch1 | 427 | 427
Sch1 | 448 | 448
Sch1 | 453 | 453
Sch1 | 489A | 489A
Sch1 | 489E | 489E
Sch1 | 489F | 489F
Sch1 | 489G | 489G
Sch1 | 489H | 489H
Sch1 | 489I | 489I
Sch1 | 5 | Chap5
Sch1 | 5A | Chap5A
Sch1 | 512 | 512
Sch2 | 143 | 143
Sch2 | 151A | 151A
Sch2 | 161 | 161
Sch2 | 162 | 162
Sch2 | 164 | 164
Sch2 | 165 | 165
Sch2 | 167 | 167
Sch2 | 169 | 169
Sch2 | 170 | 170
Sch2 | 177 | 177
Sch2 | 181 | 181
Sch2 | 189 | 189
Sch2 | 193 | 193
Sch2 | 203 | 203
Sch2 | 224 | 224
Sch2 | 225 | 225
Sch2 | 225A | 225A
Sch2 | 227 | 227
Sch2 | 270 | 270
Sch2 | 281 | 281
Sch2 | 295 | 295
Sch2 | 324 | 324
Sch2 | 343 | 343
Sch2 | 353 | 353
Sch2 | 427 | 427
Sch2 | 493 | 493
Sch2 | 504 | 504
Sch2 | 5 | Chap5
Sch2 | 5A | Chap5A
Sch2 | 511 | 511
Sch2 | 204A | 204A
Sch2 | 204B | 204B
Sch2 | 298A | 298A
Sch2 | 5 | Chap5
Sch2 | 5A | Chap5A
Sch2 | 511 | 511
Sch3 | 147 | 147
Sch3 | 148 | 148
Sch3 | 304 | 304
Sch3 | 130E | 130E
Sch3 | 363A | 363A
Sch3 | 364A | 364A
Sch3 | 375 | 375
Sch3 | 376 | 376
Sch3 | 376A | 376A
Sch3 | 376F(3) | 376F(3)
Sch3 | 376G | 376G
Sch3 | 377(4) | 377(4)
Sch3 | 377B(4) | 377B(4)
Sch3 | 302(2) | 302(2)
Sch3 | 304B | 304B
Sch3 | 304C | 304C
Sch3 | 308 | 308
Sch3 | 308A | 308A
Sch3 | 323A | 323A
Sch3 | 329 | 329
Sch3 | 331 | 331
Sch3 | 333 | 333
Sch3 | 367 | 367
Sch3 | 376AA | 376AA
Sch3 | 376B | 376B
Sch3 | 376C | 376C
Sch3 | 376D | 376D
Sch3 | 376E | 376E
Sch3 | 376EA | 376EA
Sch3 | 377BG | 377BG
Sch3 | 377BH | 377BH
Sch3 | 377BI | 377BI
Sch3 | 377BL | 377BL"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toPenalCodeMissing : Tree Ref := refs% "
Sch1 | 429 | 429 | old law on purpose
Sch1 | 364A | 364A | old law on purpose
Sch2 | 151A | 151A | old law on purpose
Sch2 | 227 | 227 | old law on purpose
Sch2 | 343 | 343 | old law on purpose
Sch2 | 493 | 493 | old law on purpose
Sch3 | 364A | 364A | old law on purpose"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode toPenalCodeMissing :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Arms Offences Act 1973. -/
noncomputable def toArmsOffencesAct : Tree Ref := refs% "
Sch1 | 3 | 3
Sch1 | 8 | 8"

theorem toArmsOffencesAct_checked : Checked provisions ArmsOffencesAct.provisions toArmsOffencesAct .nil :=
  checked ArmsOffencesAct.sorted (by decide +kernel)

/-- To Banishment Act 1959. -/
noncomputable def toBanishmentAct : Tree Ref := refs% "
Sch1 | 14 | 14"

theorem toBanishmentAct_checked : Checked provisions BanishmentAct.provisions toBanishmentAct .nil :=
  checked BanishmentAct.sorted (by decide +kernel)

/-- To Casino Control Act 2006. -/
noncomputable def toCasinoControlAct : Tree Ref := refs% "
Sch1 | 105(3)(b) | 105(3)(b)
Sch1 | 171 | 171
Sch1 | 172 | 172
Sch1 | 173 | 173
Sch1 | 174 | 174
Sch1 | 175 | 175
Sch1 | 177 | 177
Sch1 | 190 | 190
Sch1 | 172A | 172A
Sch1 | 175A | 175A"

theorem toCasinoControlAct_checked : Checked provisions CasinoControlAct.provisions toCasinoControlAct .nil :=
  checked CasinoControlAct.sorted (by decide +kernel)

/-- To Chit Funds Act 1971. -/
noncomputable def toChitFundsAct : Tree Ref := refs% "
Sch1 | 4 | 4
Sch1 | 18 | 18
Sch1 | 20 | 20"

theorem toChitFundsAct_checked : Checked provisions ChitFundsAct.provisions toChitFundsAct .nil :=
  checked ChitFundsAct.sorted (by decide +kernel)

/-- To Common Gaming Houses Act 1961. -/
noncomputable def toCommonGamingHousesAct : Tree Ref := refs% "
Sch1 | 4 | 4
Sch1 | 5 | 5
Sch1 | 6 | 6
Sch1 | 8(3) | 8(3)
Sch1 | 8(4) | 8(4)"

theorem toCommonGamingHousesAct_checked : Checked provisions CommonGamingHousesAct.provisions toCommonGamingHousesAct .nil :=
  checked CommonGamingHousesAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
Sch1 | 338 | 338
Sch1 | 401(2) | 401(2)
Sch1 | 402 | 402
Sch1 | 404 | 404
Sch1 | 406 | 406
Sch1 | 340(5) | 340(5)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toCompaniesActMissing : Tree Ref := refs% "
Sch1 | 338 | 338 | old law on purpose
Sch1 | 340(5) | 340(5) | old law on purpose"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct toCompaniesActMissing :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Computer Misuse Act 1993. -/
noncomputable def toComputerMisuseAct : Tree Ref := refs% "
Sch1 | 10(1)(a) | 10(1)(a)"

theorem toComputerMisuseAct_checked : Checked provisions ComputerMisuseAct.provisions toComputerMisuseAct .nil :=
  checked ComputerMisuseAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
Sch1 | 14 | 14
Sch1 | 311 | 311
7DA(1) | 336 | 336"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Customs Act 1960. -/
noncomputable def toCustomsAct : Tree Ref := refs% "
Sch1 | 136(1) | 136(1)"

theorem toCustomsAct_checked : Checked provisions CustomsAct.provisions toCustomsAct .nil :=
  checked CustomsAct.sorted (by decide +kernel)

/-- To Employment Act 1968. -/
noncomputable def toEmploymentAct : Tree Ref := refs% "
Sch1 | 113 | 113
Sch1 | 34(2) | 34(2)
Sch1 | 107(b) | 107(b)"

theorem toEmploymentAct_checked : Checked provisions EmploymentAct.provisions toEmploymentAct .nil :=
  checked EmploymentAct.sorted (by decide +kernel)

/-- To Foreign Recruiting Act 1875. -/
noncomputable def toForeignRecruitingAct : Tree Ref := refs% "
Sch1 | 5 | 5"

theorem toForeignRecruitingAct_checked : Checked provisions ForeignRecruitingAct.provisions toForeignRecruitingAct .nil :=
  checked ForeignRecruitingAct.sorted (by decide +kernel)

/-- To Hire-Purchase Act 1969. -/
noncomputable def toHirePurchaseAct : Tree Ref := refs% "
Sch1 | 37 | 37"

theorem toHirePurchaseAct_checked : Checked provisions HirePurchaseAct.provisions toHirePurchaseAct .nil :=
  checked HirePurchaseAct.sorted (by decide +kernel)

/-- To Hostage-Taking Act 2010. -/
noncomputable def toHostageTakingAct : Tree Ref := refs% "
Sch1 | 3 | 3
Sch3 | 3 | 3"

theorem toHostageTakingAct_checked : Checked provisions HostageTakingAct.provisions toHostageTakingAct .nil :=
  checked HostageTakingAct.sorted (by decide +kernel)

/-- To Kidnapping Act 1961. -/
noncomputable def toKidnappingAct : Tree Ref := refs% "
Sch1 | 3 | 3
Sch1 | 4 | 4
Sch1 | 5 | 5"

theorem toKidnappingAct_checked : Checked provisions KidnappingAct.provisions toKidnappingAct .nil :=
  checked KidnappingAct.sorted (by decide +kernel)

/-- To Land Titles Act 1993. -/
noncomputable def toLandTitlesAct : Tree Ref := refs% "
Sch1 | 20(4) | 20(4)
Sch1 | 153(1) | 153(1)"

theorem toLandTitlesAct_checked : Checked provisions LandTitlesAct.provisions toLandTitlesAct .nil :=
  checked LandTitlesAct.sorted (by decide +kernel)

/-- To Misuse of Drugs Act 1973. -/
noncomputable def toMisuseOfDrugsAct : Tree Ref := refs% "
Sch1 | 2 | Part2
Sch1 | 31(2) | 31(2)
Sch1 | (2A) | 31(2A)
Sch1 | 31A(2) | 31A(2)
Sch1 | (2A) | 31A(2A)
Sch1 | 8(b) | 8(b)
Sch1 | 31(2) | 31(2)
Sch1 | 33(4) | 33(4)
Sch1 | (4AA) | 33(4AA)
Sch1 | 33A(1) | 33A(1)
Sch1 | (1B) | 33A(1B)
Sch1 | (2) | 33A(2)
Sch1 | 31A(2) | 31A(2)
Sch1 | 33(4AB) | 33(4AB)
Sch1 | 33A(1A) | 33A(1A)
Sch1 | (1B) | 33A(1B)
Sch1 | (2) | 33A(2)
Sch1 | 5(1) | 5(1)
Sch1 | 7 | 7
Sch1 | 33(4A) | 33(4A)
Sch1 | (4B) | 33(4B)
Sch1 | 11A | 11A
Sch1 | 33(4C) | 33(4C)
Sch3 | 5 | 5
Sch3 | 3 | 3
13F(2)(aa)(iii) | 40D | 40D"

theorem toMisuseOfDrugsAct_checked : Checked provisions MisuseOfDrugsAct.provisions toMisuseOfDrugsAct .nil :=
  checked MisuseOfDrugsAct.sorted (by decide +kernel)

/-- To Moneylenders Act 2008. -/
noncomputable def toMoneylendersAct : Tree Ref := refs% "
Sch1 | 8 | 8
Sch1 | 32 | 32"

theorem toMoneylendersAct_checked : Checked provisions MoneylendersAct.provisions toMoneylendersAct .nil :=
  checked MoneylendersAct.sorted (by decide +kernel)

/-- To Newspaper and Printing Presses Act 1974. -/
noncomputable def toNewspaperAndPrintingPressesAct : Tree Ref := refs% "
Sch1 | 7 | 7
Sch1 | 11 | 11
Sch1 | 14 | 14
Sch1 | 22 | 22"

theorem toNewspaperAndPrintingPressesAct_checked : Checked provisions NewspaperAndPrintingPressesAct.provisions toNewspaperAndPrintingPressesAct .nil :=
  checked NewspaperAndPrintingPressesAct.sorted (by decide +kernel)

/-- To Organised Crime Act 2015. -/
noncomputable def toOrganisedCrimeAct : Tree Ref := refs% "
Sch1 | 5(1) | 5(1)
Sch1 | 6(1) | 6(1)
Sch1 | (2) | 6(2)
Sch1 | (4) | 6(4)
Sch1 | 7(1) | 7(1)
Sch1 | (2) | 7(2)
Sch1 | 8(1) | 8(1)
Sch1 | (2) | 8(2)
Sch1 | 9(1) | 9(1)
Sch1 | (2) | 9(2)
Sch1 | 10(1) | 10(1)
Sch1 | (2) | 10(2)
Sch1 | 11(3) | 11(3)
Sch1 | 12(1) | 12(1)
Sch1 | (2) | 12(2)
Sch1 | 26(3) | 26(3)
Sch1 | (5) | 26(5)
Sch1 | 39(5) | 39(5)
Sch1 | 44(1) | 44(1)
Sch1 | 73(12) | 73(12)
Sch1 | 74(2) | 74(2)
Sch1 | 3(2) | 3(2)
Sch1 | 13 | 13
Sch3 | 5 | 5
Sch3 | 6 | 6
Sch3 | 7 | 7
Sch3 | 12 | 12"

theorem toOrganisedCrimeAct_checked : Checked provisions OrganisedCrimeAct.provisions toOrganisedCrimeAct .nil :=
  checked OrganisedCrimeAct.sorted (by decide +kernel)

/-- To Public Trustee Act 1915. -/
noncomputable def toPublicTrusteeAct : Tree Ref := refs% "
Sch1 | 22(10) | 22(10)"

theorem toPublicTrusteeAct_checked : Checked provisions PublicTrusteeAct.provisions toPublicTrusteeAct .nil :=
  checked PublicTrusteeAct.sorted (by decide +kernel)

/-- To Railways Act 1905. -/
noncomputable def toRailwaysAct : Tree Ref := refs% "
Sch1 | 86 | 86
Sch1 | 87 | 87"

theorem toRailwaysAct_checked : Checked provisions RailwaysAct.provisions toRailwaysAct .nil :=
  checked RailwaysAct.sorted (by decide +kernel)

/-- To Registration of Deeds Act 1988. -/
noncomputable def toRegistrationOfDeedsAct : Tree Ref := refs% "
Sch1 | 26 | 26
Sch1 | 27 | 27"

theorem toRegistrationOfDeedsAct_checked : Checked provisions RegistrationOfDeedsAct.provisions toRegistrationOfDeedsAct .nil :=
  checked RegistrationOfDeedsAct.sorted (by decide +kernel)

/-- To Road Traffic Act 1961. -/
noncomputable def toRoadTrafficAct : Tree Ref := refs% "
Sch1 | 64(2) | 64(2)
Sch1 | (2A) | 64(2A)
Sch1 | 65(2) | 65(2)
Sch1 | (3) | 65(3)"

theorem toRoadTrafficAct_checked : Checked provisions RoadTrafficAct.provisions toRoadTrafficAct .nil :=
  checked RoadTrafficAct.sorted (by decide +kernel)

/-- To Sedition Act 1948. -/
noncomputable def toSeditionAct : Tree Ref := refs% "
Sch1 | 4 | 4"

theorem toSeditionAct_checked : Checked provisions SeditionAct.provisions toSeditionAct .nil :=
  checked SeditionAct.sorted (by decide +kernel)

/-- To Societies Act 1966. -/
noncomputable def toSocietiesAct : Tree Ref := refs% "
Sch1 | 14 | 14
Sch1 | 15 | 15
Sch1 | 23 | 23
Sch1 | 29(4) | 29(4)
Sch1 | 62 | 62
Sch1 | 70 | 70
Sch1 | 74 | 74
Sch1 | 78 | 78
Sch1 | 79 | 79"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toSocietiesActMissing : Tree Ref := refs% "
Sch1 | 62 | 62 | old law on purpose
Sch1 | 70 | 70 | old law on purpose
Sch1 | 74 | 74 | old law on purpose
Sch1 | 78 | 78 | old law on purpose
Sch1 | 79 | 79 | old law on purpose"

theorem toSocietiesAct_checked : Checked provisions SocietiesAct.provisions toSocietiesAct toSocietiesActMissing :=
  checked SocietiesAct.sorted (by decide +kernel)

/-- To Trade Disputes Act 1941. -/
noncomputable def toTradeDisputesAct : Tree Ref := refs% "
Sch1 | 5 | 5
Sch1 | 6 | 6
Sch1 | 7 | 7
Sch1 | 8 | 8
Sch1 | 9 | 9
Sch1 | 11 | 11"

theorem toTradeDisputesAct_checked : Checked provisions TradeDisputesAct.provisions toTradeDisputesAct .nil :=
  checked TradeDisputesAct.sorted (by decide +kernel)

/-- To Undesirable Publications Act 1967. -/
noncomputable def toUndesirablePublicationsAct : Tree Ref := refs% "
Sch1 | 6 | 6
Sch1 | 7 | 7"

theorem toUndesirablePublicationsAct_checked : Checked provisions UndesirablePublicationsAct.provisions toUndesirablePublicationsAct .nil :=
  checked UndesirablePublicationsAct.sorted (by decide +kernel)

/-- To Vandalism Act 1966. -/
noncomputable def toVandalismAct : Tree Ref := refs% "
Sch1 | 3 | 3"

theorem toVandalismAct_checked : Checked provisions VandalismAct.provisions toVandalismAct .nil :=
  checked VandalismAct.sorted (by decide +kernel)

/-- To Women’s Charter 1961. -/
noncomputable def toWomensCharter : Tree Ref := refs% "
Sch1 | 36 | 36
Sch1 | 41 | 41
Sch1 | 11 | Part11
Sch1 | 6A | 6A
Sch1 | 6B | 6B
Sch1 | 6C | 6C
Sch1 | 41 | 41"

theorem toWomensCharter_checked : Checked provisions WomensCharter.provisions toWomensCharter .nil :=
  checked WomensCharter.sorted (by decide +kernel)

/-- To Central Provident Fund Act 1953. -/
noncomputable def toCentralProvidentFundAct : Tree Ref := refs% "
Sch1 | 5(6) | 5(6)
Sch1 | 7(3) | 7(3)
Sch1 | (5) | 7(5)
Sch1 | 58A | 58A
Sch1 | 59 | 59
Sch1 | 70 | 70"

theorem toCentralProvidentFundAct_checked : Checked provisions CentralProvidentFundAct.provisions toCentralProvidentFundAct .nil :=
  checked CentralProvidentFundAct.sorted (by decide +kernel)

/-- To Copyright Act 2021. -/
noncomputable def toCopyrightAct : Tree Ref := refs% "
Sch1 | 136 | 136
Sch1 | 444(1) | 444(1)
Sch1 | 445(a) | 445(a)
Sch1 | 446(1) | 446(1)
Sch1 | 448 | 448
Sch1 | 449 | 449
Sch1 | 450(1) | 450(1)"

theorem toCopyrightAct_checked : Checked provisions CopyrightAct.provisions toCopyrightAct .nil :=
  checked CopyrightAct.sorted (by decide +kernel)

/-- To Early Childhood Development Centres Act 2017. -/
noncomputable def toEarlyChildhoodDevelopmentCentresAct : Tree Ref := refs% "
Sch1 | 39 | 39"

theorem toEarlyChildhoodDevelopmentCentresAct_checked : Checked provisions EarlyChildhoodDevelopmentCentresAct.provisions toEarlyChildhoodDevelopmentCentresAct .nil :=
  checked EarlyChildhoodDevelopmentCentresAct.sorted (by decide +kernel)

/-- To Employment of Foreign Manpower Act 1990. -/
noncomputable def toEmploymentOfForeignManpowerAct : Tree Ref := refs% "
Sch1 | 22(3) | 22(3)
Sch1 | 22A(1) | 22A(1)
Sch1 | (2) | 22A(2)
Sch1 | 22B | 22B"

theorem toEmploymentOfForeignManpowerAct_checked : Checked provisions EmploymentOfForeignManpowerAct.provisions toEmploymentOfForeignManpowerAct .nil :=
  checked EmploymentOfForeignManpowerAct.sorted (by decide +kernel)

/-- To Foreign Employee Dormitories Act 2015. -/
noncomputable def toForeignEmployeeDormitoriesAct : Tree Ref := refs% "
Sch1 | 7 | 7
Sch1 | 26(1) | 26(1)"

theorem toForeignEmployeeDormitoriesAct_checked : Checked provisions ForeignEmployeeDormitoriesAct.provisions toForeignEmployeeDormitoriesAct .nil :=
  checked ForeignEmployeeDormitoriesAct.sorted (by decide +kernel)

/-- To Goods and Services Tax Act 1993. -/
noncomputable def toGoodsAndServicesTaxAct : Tree Ref := refs% "
Sch1 | 62(1) | 62(1)
Sch1 | 63 | 63
Sch1 | 65 | 65
Sch1 | 66 | 66
Sch1 | 84(2D) | 84(2D)
Sch1 | (2E) | 84(2E)"

theorem toGoodsAndServicesTaxAct_checked : Checked provisions GoodsAndServicesTaxAct.provisions toGoodsAndServicesTaxAct .nil :=
  checked GoodsAndServicesTaxAct.sorted (by decide +kernel)

/-- To Immigration Act 1959. -/
noncomputable def toImmigrationAct : Tree Ref := refs% "
Sch1 | 9(5) | 9(5)
Sch1 | (6) | 9(6)
Sch1 | 57B | 57B
Sch1 | 57C | 57C
Sch2 | 5 | 5
Sch2 | 6 | 6
Sch2 | 8(5) | 8(5)
Sch2 | 9(5) | 9(5)
Sch2 | 19 | 19
Sch2 | 26 | 26
Sch2 | 36 | 36
Sch2 | 57 | 57"

theorem toImmigrationAct_checked : Checked provisions ImmigrationAct.provisions toImmigrationAct .nil :=
  checked ImmigrationAct.sorted (by decide +kernel)

/-- To Infrastructure Protection Act 2017. -/
noncomputable def toInfrastructureProtectionAct : Tree Ref := refs% "
Sch1 | 20(2) | 20(2)
Sch1 | 21(6) | 21(6)
Sch1 | 27(5) | 27(5)
Sch1 | 28(2) | 28(2)
Sch1 | 29(4) | 29(4)
Sch1 | 30(5) | 30(5)
Sch1 | 60(3) | 60(3)
Sch1 | 68(5) | 68(5)
Sch1 | 70 | 70
Sch1 | 71(2) | 71(2)"

theorem toInfrastructureProtectionAct_checked : Checked provisions InfrastructureProtectionAct.provisions toInfrastructureProtectionAct .nil :=
  checked InfrastructureProtectionAct.sorted (by decide +kernel)

/-- To Mental Capacity Act 2008. -/
noncomputable def toMentalCapacityAct : Tree Ref := refs% "
Sch1 | 42 | 42"

theorem toMentalCapacityAct_checked : Checked provisions MentalCapacityAct.provisions toMentalCapacityAct .nil :=
  checked MentalCapacityAct.sorted (by decide +kernel)

/-- To Passports Act 2007. -/
noncomputable def toPassportsAct : Tree Ref := refs% "
Sch1 | 36(1) | 36(1)
Sch1 | (2) | 36(2)
Sch1 | (3) | 36(3)
Sch1 | (4) | 36(4)
Sch1 | 37 | 37
Sch1 | 38 | 38
Sch1 | 39 | 39
Sch1 | 40 | 40
Sch1 | 41(1) | 41(1)
Sch1 | (2) | 41(2)
Sch1 | (3) | 41(3)
Sch1 | (4) | 41(4)
Sch1 | 42(1) | 42(1)
Sch1 | (2) | 42(2)
Sch1 | 44 | 44
Sch1 | 47 | 47"

theorem toPassportsAct_checked : Checked provisions PassportsAct.provisions toPassportsAct .nil :=
  checked PassportsAct.sorted (by decide +kernel)

/-- To Prevention of Human Trafficking Act 2014. -/
noncomputable def toPreventionOfHumanTraffickingAct : Tree Ref := refs% "
Sch1 | 3 | 3
Sch1 | 5 | 5
Sch1 | 6 | 6"

theorem toPreventionOfHumanTraffickingAct_checked : Checked provisions PreventionOfHumanTraffickingAct.provisions toPreventionOfHumanTraffickingAct .nil :=
  checked PreventionOfHumanTraffickingAct.sorted (by decide +kernel)

/-- To Property Tax Act 1960. -/
noncomputable def toPropertyTaxAct : Tree Ref := refs% "
Sch1 | 56 | 56
Sch1 | 57 | 57"

theorem toPropertyTaxAct_checked : Checked provisions PropertyTaxAct.provisions toPropertyTaxAct .nil :=
  checked PropertyTaxAct.sorted (by decide +kernel)

/-- To Remote Gambling Act 2014. -/
noncomputable def toRemoteGamblingAct : Tree Ref := refs% "
Sch1 | 9 | 9
Sch1 | 10 | 10
Sch1 | 11 | 11
Sch1 | 12 | 12
Sch1 | 13 | 13"

theorem toRemoteGamblingAct_checked : Checked provisions RemoteGamblingAct.provisions toRemoteGamblingAct .nil :=
  checked RemoteGamblingAct.sorted (by decide +kernel)

/-- To Securities and Futures Act 2001. -/
noncomputable def toSecuritiesAndFuturesAct : Tree Ref := refs% "
Sch1 | 140 | 140
Sch1 | 197 | 197
Sch1 | 198 | 198
Sch1 | 199 | 199
Sch1 | 200 | 200
Sch1 | 201 | 201
Sch1 | 201A | 201A
Sch1 | 201B | 201B
Sch1 | 202 | 202
Sch1 | 203 | 203
Sch1 | 207 | 207
Sch1 | 209 | 209
Sch1 | 218 | 218
Sch1 | 219 | 219"

theorem toSecuritiesAndFuturesAct_checked : Checked provisions SecuritiesAndFuturesAct.provisions toSecuritiesAndFuturesAct .nil :=
  checked SecuritiesAndFuturesAct.sorted (by decide +kernel)

/-- To Silver Support Scheme Act 2015. -/
noncomputable def toSilverSupportSchemeAct : Tree Ref := refs% "
Sch1 | 8 | 8
Sch1 | 9 | 9
Sch1 | 11 | 11
Sch1 | 14 | 14
Sch1 | 15 | 15"

theorem toSilverSupportSchemeAct_checked : Checked provisions SilverSupportSchemeAct.provisions toSilverSupportSchemeAct .nil :=
  checked SilverSupportSchemeAct.sorted (by decide +kernel)

/-- To Stamp Duties Act 1929. -/
noncomputable def toStampDutiesAct : Tree Ref := refs% "
Sch1 | 3 | 3
Sch1 | 4 | 4"

theorem toStampDutiesAct_checked : Checked provisions StampDutiesAct.provisions toStampDutiesAct .nil :=
  checked StampDutiesAct.sorted (by decide +kernel)

/-- To Terrorism (Suppression of Financing) Act 2002. -/
noncomputable def toTerrorismSuppressionOfFinancingAct : Tree Ref := refs% "
Sch1 | 3 | 3
Sch1 | 4 | 4
Sch1 | 5 | 5
Sch1 | 6 | 6
Sch1 | 8 | 8
Sch1 | 9 | 9
Sch1 | 10 | 10
Sch1 | 10B | 10B
Sch1 | 14 | 14"

theorem toTerrorismSuppressionOfFinancingAct_checked : Checked provisions TerrorismSuppressionOfFinancingAct.provisions toTerrorismSuppressionOfFinancingAct .nil :=
  checked TerrorismSuppressionOfFinancingAct.sorted (by decide +kernel)

/-- To Terrorism (Suppression of Misuse of Radioactive Material) Act 2017. -/
noncomputable def toTerrorismSuppressionOfMisuseOfRadioactiveMaterialAct : Tree Ref := refs% "
Sch1 | 4 | 4
Sch1 | 5 | 5
Sch1 | 6 | 6
Sch1 | 7 | 7
Sch1 | 8 | 8
Sch1 | 9 | 9
Sch1 | 10 | 10"

theorem toTerrorismSuppressionOfMisuseOfRadioactiveMaterialAct_checked : Checked provisions TerrorismSuppressionOfMisuseOfRadioactiveMaterialAct.provisions toTerrorismSuppressionOfMisuseOfRadioactiveMaterialAct .nil :=
  checked TerrorismSuppressionOfMisuseOfRadioactiveMaterialAct.sorted (by decide +kernel)

/-- To Trade Marks Act 1998. -/
noncomputable def toTradeMarksAct : Tree Ref := refs% "
Sch1 | 47 | 47
Sch1 | 49 | 49
Sch1 | 50 | 50
Sch2 | 46 | 46
Sch2 | 48 | 48"

theorem toTradeMarksAct_checked : Checked provisions TradeMarksAct.provisions toTradeMarksAct .nil :=
  checked TradeMarksAct.sorted (by decide +kernel)

/-- To United Nations Act 2001. -/
noncomputable def toUnitedNationsAct : Tree Ref := refs% "
Sch1 | 5 | 5"

theorem toUnitedNationsAct_checked : Checked provisions UnitedNationsAct.provisions toUnitedNationsAct .nil :=
  checked UnitedNationsAct.sorted (by decide +kernel)

/-- To Work Injury Compensation Act 2019. -/
noncomputable def toWorkInjuryCompensationAct : Tree Ref := refs% "
Sch1 | 35(2)(c) | 35(2)(c)
Sch1 | 35(2)(d) | 35(2)(d)
Sch1 | 35(2)(c) | 35(2)(c)
Sch1 | 62(1) | 62(1)
Sch1 | (3) | 62(3)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toWorkInjuryCompensationActMissing : Tree Ref := refs% "
Sch1 | 35(2)(c) | 35(2)(c) | old law on purpose
Sch1 | 35(2)(d) | 35(2)(d) | old law on purpose
Sch1 | 35(2)(c) | 35(2)(c) | old law on purpose"

theorem toWorkInjuryCompensationAct_checked : Checked provisions WorkInjuryCompensationAct.provisions toWorkInjuryCompensationAct toWorkInjuryCompensationActMissing :=
  checked WorkInjuryCompensationAct.sorted (by decide +kernel)

/-- To Workforce Singapore Agency Act 2003. -/
noncomputable def toWorkforceSingaporeAgencyAct : Tree Ref := refs% "
Sch1 | 43(1) | 43(1)"

theorem toWorkforceSingaporeAgencyAct_checked : Checked provisions WorkforceSingaporeAgencyAct.provisions toWorkforceSingaporeAgencyAct .nil :=
  checked WorkforceSingaporeAgencyAct.sorted (by decide +kernel)

/-- To Workplace Safety and Health Act 2006. -/
noncomputable def toWorkplaceSafetyAndHealthAct : Tree Ref := refs% "
Sch1 | 15(3) | 15(3)
Sch1 | 21(6) | 21(6)
Sch1 | (7) | 21(7)
Sch1 | 25(5) | 25(5)
Sch1 | 53 | 53
Sch1 | 2 | Part2
Sch1 | 2 | Part2"

theorem toWorkplaceSafetyAndHealthAct_checked : Checked provisions WorkplaceSafetyAndHealthAct.provisions toWorkplaceSafetyAndHealthAct .nil :=
  checked WorkplaceSafetyAndHealthAct.sorted (by decide +kernel)

/-- To Arms and Explosives Act 1913. -/
noncomputable def toArmsAndExplosivesAct : Tree Ref := refs% "
Sch2 | 10 | 10
Sch2 | 13 | 13
Sch2 | 22 | 22
Sch2 | 26 | 26
Sch2 | 27(2) | 27(2)"

theorem toArmsAndExplosivesAct_checked : Checked provisions ArmsAndExplosivesAct.provisions toArmsAndExplosivesAct .nil :=
  checked ArmsAndExplosivesAct.sorted (by decide +kernel)

/-- To Betting Act 1960. -/
noncomputable def toBettingAct : Tree Ref := refs% "
Sch2 | 3 | 3
Sch2 | 4 | 4"

theorem toBettingAct_checked : Checked provisions BettingAct.provisions toBettingAct .nil :=
  checked BettingAct.sorted (by decide +kernel)

/-- To Dangerous Fireworks Act 1972. -/
noncomputable def toDangerousFireworksAct : Tree Ref := refs% "
Sch2 | 6 | 6"

theorem toDangerousFireworksAct_checked : Checked provisions DangerousFireworksAct.provisions toDangerousFireworksAct .nil :=
  checked DangerousFireworksAct.sorted (by decide +kernel)

/-- To Internal Security Act 1960. -/
noncomputable def toInternalSecurityAct : Tree Ref := refs% "
Sch3 | 58 | 58
Sch3 | 59 | 59
Sch3 | 60 | 60"

theorem toInternalSecurityAct_checked : Checked provisions InternalSecurityAct.provisions toInternalSecurityAct .nil :=
  checked InternalSecurityAct.sorted (by decide +kernel)

/-- To Police Force Act 2004. -/
noncomputable def toPoliceForceAct : Tree Ref := refs% "
2(ca) | 65B(1) | 65B(1)
2(e) | 65A | 65A"

theorem toPoliceForceAct_checked : Checked provisions PoliceForceAct.provisions toPoliceForceAct .nil :=
  checked PoliceForceAct.sorted (by decide +kernel)

/-- To Prisons Act 1933. -/
noncomputable def toPrisonsAct : Tree Ref := refs% "
7A(2) | 52 | 52"

theorem toPrisonsAct_checked : Checked provisions PrisonsAct.provisions toPrisonsAct .nil :=
  checked PrisonsAct.sorted (by decide +kernel)

/-- To Criminal Law (Temporary Provisions) Act 1955. -/
noncomputable def toCriminalLawTemporaryProvisionsAct : Tree Ref := refs% "
7B(4)(c) | 30(1) | 30(1)
7C(d) | 30(1) | 30(1)
13F(2)(aa)(i) | 27C | 27C"

theorem toCriminalLawTemporaryProvisionsAct_checked : Checked provisions CriminalLawTemporaryProvisionsAct.provisions toCriminalLawTemporaryProvisionsAct .nil :=
  checked CriminalLawTemporaryProvisionsAct.sorted (by decide +kernel)

/-- To Children and Young Persons Act 1993. -/
noncomputable def toChildrenAndYoungPersonsAct : Tree Ref := refs% "
7DA(2) | 2(1) | 2(1)
7DA(2) | 44(1)(e) | 44(1)(e)
7DA(2) | (f) | 44(1)(f)
7DA(2) | (g) | 44(1)(g)
7DA(2) | (h) | 44(1)(h)
7DA(2) | (i) | 44(1)(h)(i)
7DA(2) | (j) | 44(1)(j)
7E(3) | 2(1) | 2(1)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toChildrenAndYoungPersonsActMissing : Tree Ref := refs% "
7DA(2) | 44(1)(e) | 44(1)(e) | renumbered
7DA(2) | (f) | 44(1)(f) | renumbered
7DA(2) | (g) | 44(1)(g) | renumbered
7DA(2) | (h) | 44(1)(h) | renumbered
7DA(2) | (i) | 44(1)(h)(i) | renumbered
7DA(2) | (j) | 44(1)(j) | renumbered"

theorem toChildrenAndYoungPersonsAct_checked : Checked provisions ChildrenAndYoungPersonsAct.provisions toChildrenAndYoungPersonsAct toChildrenAndYoungPersonsActMissing :=
  checked ChildrenAndYoungPersonsAct.sorted (by decide +kernel)

/-- To Intoxicating Substances Act 1987. -/
noncomputable def toIntoxicatingSubstancesAct : Tree Ref := refs% "
13F(2)(aa)(ii) | 26D | 26D"

theorem toIntoxicatingSubstancesAct_checked : Checked provisions IntoxicatingSubstancesAct.provisions toIntoxicatingSubstancesAct .nil :=
  checked IntoxicatingSubstancesAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch1 | 158(9) | earlierVersion
Sch1 | 3 | earlierVersion
Sch1 | 4 | earlierVersion
Sch1 | 5 | earlierVersion
Sch1 | 6 | earlierVersion
Sch1 | 7 | earlierVersion
Sch1 | 8 | earlierVersion
Sch1 | 9 | earlierVersion
Sch1 | 8A | earlierVersion
Sch1 | 8B | earlierVersion
Sch1 | 10 | earlierVersion
Sch1 | 142 | earlierVersion
Sch1 | 55 | earlierVersion
Sch1 | 30 | earlierVersion
Sch1 | 48 | earlierVersion
Sch1 | 55 | earlierVersion
Sch1 | 97 | earlierVersion
Sch1 | 118 | earlierVersion
Sch1 | 1970 | earlierVersion
Sch1 | 19 | earlierVersion
Sch1 | 46 | earlierVersion
Sch1 | 47 | earlierVersion
Sch1 | 14 | earlierVersion
Sch1 | 27 | earlierVersion
Sch1 | 16(1)(b) | earlierVersion
Sch1 | (h) | earlierVersion
Sch1 | 33 | earlierVersion
Sch1 | 13(1)(b) | earlierVersion
Sch1 | (g) | earlierVersion
Sch1 | 19 | earlierVersion
Sch1 | 4 | notHeld
Sch1 | 24(4) | earlierVersion
Sch1 | 25(3) | earlierVersion
Sch1 | 26(5) | earlierVersion
Sch1 | 26(3) | earlierVersion
Sch1 | 66(1) | earlierVersion
Sch1 | 10(3) | notHeld
Sch1 | 6(1) | earlierVersion
Sch1 | 8 | earlierVersion
Sch1 | 16 | earlierVersion
Sch1 | 17 | earlierVersion
Sch1 | 5(1) | earlierVersion
Sch1 | 7 | earlierVersion
Sch1 | 12 | earlierVersion
Sch1 | 13 | earlierVersion
Sch1 | 45(3) | earlierVersion
Sch1 | 50 | earlierVersion
Sch1 | 51 | earlierVersion
Sch1 | 53 | earlierVersion
Sch1 | 54 | earlierVersion
Sch1 | 39(2) | earlierVersion
Sch1 | 43 | earlierVersion
Sch1 | 44 | earlierVersion
Sch1 | 46 | earlierVersion
Sch1 | 47 | earlierVersion
Sch1 | 6(1) | earlierVersion
Sch1 | (2) | earlierVersion
Sch1 | (4) | earlierVersion
Sch1 | 16(1) | earlierVersion
Sch1 | (2) | earlierVersion
Sch1 | 17(3) | earlierVersion
Sch1 | 29 | earlierVersion
Sch1 | 31(1) | earlierVersion
Sch1 | (2) | earlierVersion
Sch1 | 33(1) | earlierVersion
Sch1 | (2) | earlierVersion
Sch1 | (4) | earlierVersion
Sch1 | 6(1) | earlierVersion
Sch1 | (2) | earlierVersion
Sch1 | (4) | earlierVersion
Sch1 | 15(1) | earlierVersion
Sch1 | (2) | earlierVersion
Sch1 | 18(3) | earlierVersion
Sch1 | 22 | earlierVersion
Sch1 | 22B(1) | earlierVersion
Sch1 | (2) | earlierVersion
Sch1 | 23(1) | earlierVersion
Sch1 | (2) | earlierVersion
Sch1 | (4) | earlierVersion
Sch1 | 37L(1) | earlierVersion
Sch1 | 37IE(1) | earlierVersion
Sch1 | 37J(3) | earlierVersion
Sch1 | 49 | earlierVersion
Sch1 | 28B | earlierVersion
Sch1 | 62 | earlierVersion
Sch1 | 64 | earlierVersion
Sch1 | 65(3) | earlierVersion
Sch1 | 65(4) | earlierVersion
Sch1 | 65(3A) | earlierVersion
Sch3 | 369 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
Sch1 | 241A | brokenTable
Sch1 | 254A | brokenTable
Sch1 | 1 | quotedText
Sch1 | 1A | quotedText
Sch1 | X | quotedText
Sch1 | 5 | unclearAct
Sch1 | Third | brokenTable
Sch1 | 236 | brokenTable
Sch1 | 405 | brokenTable
Sch1 | 406 | brokenTable
Sch1 | 407 | brokenTable
Sch1 | 58 | unclearAct
Sch1 | 19 | unclearAct
Sch1 | 22 | unclearAct
Sch1 | 26 | unclearAct
Sch1 | 35(1) | unclearAct
Sch1 | 20(1) | brokenTable
Sch1 | 20(2) | brokenTable
Sch1 | 58(a) | brokenTable
Sch1 | (c) | brokenTable
Sch1 | 5 | quotedText
Sch1 | 5A | quotedText
Sch1 | 512 | brokenTable
Sch2 | 5(6) | brokenTable
Sch2 | 22(1)(c) | brokenTable
Sch2 | (d) | brokenTable
Sch2 | 20 | brokenTable
Sch2 | 23 | brokenTable
Sch3 | 307 | unclearAct
Sch3 | 325 | unclearAct
Sch3 | 326 | unclearAct
Sch3 | 354 | unclearAct
Sch3 | 354A | unclearAct
Sch3 | 363 | unclearAct
Sch3 | 364 | unclearAct
Sch3 | 376 | unclearAct
Sch3 | 376B | unclearAct
Sch3 | 376C | unclearAct
Sch3 | 395 | unclearAct
Sch3 | 400 | unclearAct
Sch3 | 224 | unclearAct"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨263, 551, 23, 90, 41⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPenalCode.size + toArmsOffencesAct.size + toBanishmentAct.size + toCasinoControlAct.size + toChitFundsAct.size + toCommonGamingHousesAct.size + toCompaniesAct.size + toComputerMisuseAct.size + toCriminalProcedureCode.size + toCustomsAct.size + toEmploymentAct.size + toForeignRecruitingAct.size + toHirePurchaseAct.size + toHostageTakingAct.size + toKidnappingAct.size + toLandTitlesAct.size + toMisuseOfDrugsAct.size + toMoneylendersAct.size + toNewspaperAndPrintingPressesAct.size + toOrganisedCrimeAct.size + toPublicTrusteeAct.size + toRailwaysAct.size + toRegistrationOfDeedsAct.size + toRoadTrafficAct.size + toSeditionAct.size + toSocietiesAct.size + toTradeDisputesAct.size + toUndesirablePublicationsAct.size + toVandalismAct.size + toWomensCharter.size + toCentralProvidentFundAct.size + toCopyrightAct.size + toEarlyChildhoodDevelopmentCentresAct.size + toEmploymentOfForeignManpowerAct.size + toForeignEmployeeDormitoriesAct.size + toGoodsAndServicesTaxAct.size + toImmigrationAct.size + toInfrastructureProtectionAct.size + toMentalCapacityAct.size + toPassportsAct.size + toPreventionOfHumanTraffickingAct.size + toPropertyTaxAct.size + toRemoteGamblingAct.size + toSecuritiesAndFuturesAct.size + toSilverSupportSchemeAct.size + toStampDutiesAct.size + toTerrorismSuppressionOfFinancingAct.size + toTerrorismSuppressionOfMisuseOfRadioactiveMaterialAct.size + toTradeMarksAct.size + toUnitedNationsAct.size + toWorkInjuryCompensationAct.size + toWorkforceSingaporeAgencyAct.size + toWorkplaceSafetyAndHealthAct.size + toArmsAndExplosivesAct.size + toBettingAct.size + toDangerousFireworksAct.size + toInternalSecurityAct.size + toPoliceForceAct.size + toPrisonsAct.size + toCriminalLawTemporaryProvisionsAct.size + toChildrenAndYoungPersonsAct.size + toIntoxicatingSubstancesAct.size, toPenalCodeMissing.size + toCompaniesActMissing.size + toSocietiesActMissing.size + toWorkInjuryCompensationActMissing.size + toChildrenAndYoungPersonsActMissing.size, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPenalCode_checked
#print axioms toArmsOffencesAct_checked
#print axioms toBanishmentAct_checked
#print axioms toCasinoControlAct_checked
#print axioms toChitFundsAct_checked
#print axioms toCommonGamingHousesAct_checked
#print axioms toCompaniesAct_checked
#print axioms toComputerMisuseAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toCustomsAct_checked
#print axioms toEmploymentAct_checked
#print axioms toForeignRecruitingAct_checked
#print axioms toHirePurchaseAct_checked
#print axioms toHostageTakingAct_checked
#print axioms toKidnappingAct_checked
#print axioms toLandTitlesAct_checked
#print axioms toMisuseOfDrugsAct_checked
#print axioms toMoneylendersAct_checked
#print axioms toNewspaperAndPrintingPressesAct_checked
#print axioms toOrganisedCrimeAct_checked
#print axioms toPublicTrusteeAct_checked
#print axioms toRailwaysAct_checked
#print axioms toRegistrationOfDeedsAct_checked
#print axioms toRoadTrafficAct_checked
#print axioms toSeditionAct_checked
#print axioms toSocietiesAct_checked
#print axioms toTradeDisputesAct_checked
#print axioms toUndesirablePublicationsAct_checked
#print axioms toVandalismAct_checked
#print axioms toWomensCharter_checked
#print axioms toCentralProvidentFundAct_checked
#print axioms toCopyrightAct_checked
#print axioms toEarlyChildhoodDevelopmentCentresAct_checked
#print axioms toEmploymentOfForeignManpowerAct_checked
#print axioms toForeignEmployeeDormitoriesAct_checked
#print axioms toGoodsAndServicesTaxAct_checked
#print axioms toImmigrationAct_checked
#print axioms toInfrastructureProtectionAct_checked
#print axioms toMentalCapacityAct_checked
#print axioms toPassportsAct_checked
#print axioms toPreventionOfHumanTraffickingAct_checked
#print axioms toPropertyTaxAct_checked
#print axioms toRemoteGamblingAct_checked
#print axioms toSecuritiesAndFuturesAct_checked
#print axioms toSilverSupportSchemeAct_checked
#print axioms toStampDutiesAct_checked
#print axioms toTerrorismSuppressionOfFinancingAct_checked
#print axioms toTerrorismSuppressionOfMisuseOfRadioactiveMaterialAct_checked
#print axioms toTradeMarksAct_checked
#print axioms toUnitedNationsAct_checked
#print axioms toWorkInjuryCompensationAct_checked
#print axioms toWorkforceSingaporeAgencyAct_checked
#print axioms toWorkplaceSafetyAndHealthAct_checked
#print axioms toArmsAndExplosivesAct_checked
#print axioms toBettingAct_checked
#print axioms toDangerousFireworksAct_checked
#print axioms toInternalSecurityAct_checked
#print axioms toPoliceForceAct_checked
#print axioms toPrisonsAct_checked
#print axioms toCriminalLawTemporaryProvisionsAct_checked
#print axioms toChildrenAndYoungPersonsAct_checked
#print axioms toIntoxicatingSubstancesAct_checked

end Law.RegistrationOfCriminalsAct
