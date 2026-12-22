import Law
import Tables.OrganisedCrimeAct
import Tables.ArmsOffencesAct
import Tables.BettingAct
import Tables.CasinoControlAct
import Tables.CommonGamingHousesAct
import Tables.ComputerMisuseAct
import Tables.CopyrightAct
import Tables.CustomsAct
import Tables.ExplosiveSubstancesAct
import Tables.GoodsAndServicesTaxAct
import Tables.ImmigrationAct
import Tables.IncomeTaxAct
import Tables.KidnappingAct
import Tables.MisuseOfDrugsAct
import Tables.PassportsAct
import Tables.PenalCode
import Tables.PreventionOfCorruptionAct
import Tables.PreventionOfHumanTraffickingAct
import Tables.RemoteGamblingAct
import Tables.TradeMarksAct
import Tables.WomensCharter
import Tables.CompaniesAct
import Tables.PoliceForceAct
import Tables.EvidenceAct
import Tables.CriminalProcedureCode
import Tables.CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct
import Tables.LimitedLiabilityPartnershipsAct
/-! Organised Crime Act 2015. 2020 Revised Edition. 611 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.OrganisedCrimeAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2(1) | 2(1)
Sch | 80(1) | 80(1)
2(1)(b) | 39 | 39
2(1)(b) | 21 | 21
2(1)(e) | 15 | 15
2(1)(b) | 2 | Part2
2(1)(a) | 5 | 5
2(1)(a) | 6 | 6
2(1)(a) | 7 | 7
2(1)(a) | 8 | 8
2(1)(a) | 9 | 9
2(1)(a) | 10 | 10
2(1)(a) | 11 | 11
2(1)(a) | 12 | 12
2(1)(b) | (a) | 2(1)(a)
2(1)(b) | the Schedule | Sch
2(4)(a) | 2 | Part2
2(4)(a) | 13 | 13
2(4)(c) | 73 | 73
2(4)(d) | 9 | Part9
3(1)(d) | (a) | 3(1)(a)
3(1)(d) | (b) | 3(1)(b)
3(1)(e) | (c) | 3(1)(c)
5(2) | (1) | 5(1)
6(3) | (4) | 6(4)
6(3) | (1) | 6(1)
6(3) | (2) | 6(2)
6(4) | (1) | 6(1)
6(4) | (2) | 6(2)
6(5) | (4) | 6(4)
6(5) | (1) | 6(1)
6(5) | (2) | 6(2)
7(1)(a) | 2 | Part2
7(2)(a) | 2 | Part2
7(3) | (1) | 7(1)
7(3) | (2) | 7(2)
7(3)(a) | (4) | 7(4)
7(3)(b) | (5) | 7(5)
7(3)(c) | (5) | 7(5)
7(3)(d) | (5) | 7(5)
7(3)(e) | (d) | 7(3)(d)
7(3)(e) | (d) | 7(3)(d)
7(3)(e) | (5) | 7(5)
7(3)(f) | (5) | 7(5)
7(4) | (3)(a) | 7(3)(a)
7(5) | (3)(b) | 7(3)(b)
7(5) | (f) | 7(3)(f)
7(6) | (4)(a) | 7(4)(a)
7(6) | (b) | 7(4)(b)
7(7) | (1) | 7(1)
7(7) | (2) | 7(2)
7(8) | (5) | 7(5)
7(8)(a) | (3)(b) | 7(3)(b)
7(8)(b) | (3)(c) | 7(3)(c)
7(8)(c) | (3)(d) | 7(3)(d)
7(8)(d) | (3)(e) | 7(3)(e)
7(8)(d) | (3)(d) | 7(3)(d)
7(8)(e) | (3)(f) | 7(3)(f)
8(1)(a) | 2 | Part2
8(2)(a) | 2 | Part2
9(1)(a) | 2 | Part2
9(2)(a) | 2 | Part2
10(1)(a) | 2 | Part2
10(2)(a) | 2 | Part2
11(1)(b)(i) | 2 | Part2
11(2)(b)(i) | 2 | Part2
11(3) | (1) | 11(1)
12(1)(a) | 2 | Part2
12(2)(a) | 2 | Part2
12(3) | (1) | 12(1)
12(3) | (2) | 12(2)
13(1)(b) | (3) | 13(3)
13(2)(b) | (3) | 13(3)
13(3) | (1) | 13(1)
13(3) | (2) | 13(2)
13(4) | (3) | 13(3)
14(1) | 4 | Part4
14(1) | 5 | Part5
14(2) | (3) | 14(3)
14(2) | (4) | 14(4)
14(5) | 2 | Part2
14(5)(a) | 2 | Part2
14(5)(b) | 2 | Part2
14(5)(c) | 2 | Part2
14(6) | 4 | Part4
14(6) | 5 | Part5
15(1) | 5 | Part5
15(1)(a) | 2 | Part2
15(1)(b) | 2 | Part2
15(2) | 5 | Part5
15(2)(a) | 2 | Part2
15(2)(b) | 13 | 13
15(2)(b) | 2 | Part2
15(3)(b) | (1) | 15(1)
15(3)(b) | (2) | 15(2)
15(4) | (1) | 15(1)
15(5) | 2 | Part2
15(5) | 13 | 13
15(6) | (1) | 15(1)
16(3)(d) | 18(1)(b) | 18(1)(b)
16(3)(d) | (f) | 18(1)(f)
17(4) | (3) | 17(3)
18(4) | 26 | 26
18(5) | 26 | 26
18(8) | 26 | 26
18(9) | 26 | 26
19(1) | (2) | 19(2)
19(2) | (1) | 19(1)
20(3) | 16(4) | 16(4)
21(1) | 5 | Part5
21(1)(a) | 2 | Part2
21(1)(b) | 2 | Part2
21(2) | 5 | Part5
21(2)(a) | 2 | Part2
21(2)(b) | 13 | 13
21(2)(b) | 2 | Part2
21(3) | (1) | 21(1)
21(4) | 2 | Part2
21(4) | 13 | 13
21(5) | (1) | 21(1)
22(2) | 21(1) | 21(1)
22(2) | (1)(b) | 22(1)(b)
22(3) | 21(2) | 21(2)
22(3) | (1)(b) | 22(1)(b)
22(3) | 21(2) | 21(2)
25(2) | (4) | 25(4)
25(3)(b) | (4) | 25(4)
25(4) | (2) | 25(2)
25(4) | (3) | 25(3)
26(3) | (1) | 26(1)
28(5) | 15(1) | 15(1)
28(5) | 21(1) | 21(1)
29(6) | (2) | 29(2)
29(6) | (5) | 29(5)
29(8) | (7) | 29(7)
30 | 26(2) | 26(2)
31(b) | 26 | 26
32(2) | 2 | Part2
32(3) | (1) | 32(1)
32(5) | (1)(c) | 32(1)(c)
32(5)(b) | (6) | 32(6)
32(5)(b) | (7) | 32(7)
32(6)(a) | (1)(c) | 32(1)(c)
32(6)(a)(i) | 28 | 28
32(7)(a) | (1)(c) | 32(1)(c)
32(8) | 17 | 17
32(8) | 22 | 22
32(9) | 15(1) | 15(1)
32(9) | 21(1) | 21(1)
33(2) | (1) | 33(1)
33(4) | (1)(c) | 33(1)(c)
33(4)(b) | (5) | 33(5)
33(4)(b) | (6) | 33(6)
33(5)(a)(i) | 28 | 28
33(7) | 15(1) | 15(1)
33(7) | 21(1) | 21(1)
34(1)(d) | 28(1) | 28(1)
34(1)(d) | (2) | 28(2)
34(1)(d) | (3) | 28(3)
34(2) | (1) | 34(1)
34(3) | (1) | 34(1)
34(3) | 15(1) | 15(1)
34(3) | 21(1) | 21(1)
34(4) | (1) | 34(1)
34(4) | 15(2) | 15(2)
34(4) | 21(2) | 21(2)
35(1) | 15(1) | 15(1)
35(1) | 21(1) | 21(1)
35(1)(a) | 2 | Part2
35(1)(a) | 13 | 13
35(1)(b) | 2 | Part2
35(1)(b) | 13 | 13
35(2) | 15(2) | 15(2)
35(2) | 21(2) | 21(2)
36(1)(a) | 2 | Part2
36(1)(a) | 13 | 13
36(2) | (1) | 36(1)
36(2) | 15(2) | 15(2)
36(2) | 21(2) | 21(2)
39(1)(a) | 2 | Part2
39(1)(a) | 13 | 13
39(2) | (1) | 39(1)
39(3) | (2) | 39(2)
39(4) | (2) | 39(2)
39(5) | (1) | 39(1)
39(7) | (6) | 39(6)
40(2) | 26 | 26
40(2) | 39 | 39
40(2) | 73(12) | 73(12)
40(2) | 72 | 72
40(3)(a) | (1) | 40(1)
40(3)(b) | (a) | 40(3)(a)
40(4) | (1) | 40(1)
40(4) | (2) | 40(2)
40(4) | (3) | 40(3)
41(2) | (1) | 41(1)
42(1) | (3) | 42(3)
44(2) | (1) | 44(1)
44(3) | (1) | 44(1)
44(4) | (3) | 44(3)
44(5) | (3) | 44(3)
44(6) | (2) | 44(2)
44(6) | (3) | 44(3)
44(7) | (1) | 44(1)
44(7) | (1) | 44(1)
44(9) | 73 | 73
44(9) | 72 | 72
46(1) | 58(1) | 58(1)
46(1) | 61(2) | 61(2)
46(1) | 47 | 47
46(1) | 48 | 48
46(1)(b) | 70 | 70
46(1)(b) | 57(1) | 57(1)
46(1)(a) | 70 | 70
46(1)(a) | 72 | 72
48(1)(c) | 2 | Part2
48(2) | (1) | 48(1)
48(3) | (1)(a) | 48(1)(a)
48(3) | (b) | 48(1)(b)
49(1)(a) | 48(1)(a) | 48(1)(a)
49(1)(a) | (b) | 48(1)(b)
49(1)(b) | 48(1)(c) | 48(1)(c)
50 | 72 | 72
52 | 48(1) | 48(1)
53(1) | (2) | 53(2)
59(2) | (1) | 59(1)
59(2)(a) | (4) | 59(4)
59(2)(c) | (a) | 59(2)(a)
59(2)(c) | 60 | 60
59(4) | (2)(a) | 59(2)(a)
59(4)(b) | (a) | 59(4)(a)
60(6) | 59(1) | 59(1)
61(3) | (2) | 61(2)
61(4) | (3) | 61(3)
62(2)(b) | (a) | 62(2)(a)
62(3) | (2)(b) | 62(2)(b)
63(2) | (1) | 63(1)
64(3)(b) | 2 | Part9Div2
64(3)(b) | 3 | Part9Div3
65(2) | 61(3) | 61(3)
65(2) | (4) | 61(4)
65(2) | 62(2) | 62(2)
65(2) | (3) | 62(3)
65(3)(b) | (a) | 65(3)(a)
66(2) | (1) | 66(1)
66(3) | (1) | 66(1)
66(3)(a) | 62(4) | 62(4)
66(3)(b) | (1) | 66(1)
67(2) | (1) | 67(1)
67(4) | (3) | 67(3)
67(5) | (4) | 67(4)
68(1)(a) | 3 | Part9Div3
68(2) | (1) | 68(1)
68(2)(b) | 70 | 70
70(1) | (3) | 70(3)
70(2) | (1) | 70(1)
70(2) | (3) | 70(3)
70(3) | (1) | 70(1)
70(3) | (2) | 70(2)
70(3)(c) | 46(1) | 46(1)
70(3)(f) | 47(3) | 47(3)
70(3)(h) | 59(5) | 59(5)
70(3)(j) | (k) | 70(3)(k)
71(2) | (1) | 71(1)
72(1) | (2) | 72(2)
73(1) | 3 | Part3
73(1) | 4 | Part4
73(1) | 5 | Part5
73(1) | 9 | Part9
73(1) | (2) | 73(2)
73(2) | (3) | 73(3)
73(3) | (2) | 73(2)
73(3)(a)(i) | 3 | Part3
73(3)(a)(i) | 4 | Part4
73(3)(a)(i) | 5 | Part5
73(3)(a)(i) | 2 | Part2
73(3)(a)(i) | 14(5) | 14(5)
73(3)(a)(i) | 14(2) | 14(2)
73(3)(a)(ii) | 9 | Part9
73(3)(a)(ii) | 48 | 48
73(4) | (3)(a)(i) | 73(3)(a)(i)
73(4) | (3)(a)(ii) | 73(3)(a)(ii)
73(5) | (2) | 73(2)
73(7) | (2) | 73(2)
73(7) | (6) | 73(6)
73(8) | (2) | 73(2)
73(8) | (6) | 73(6)
73(9) | (2) | 73(2)
73(9) | (6) | 73(6)
73(9) | (12) | 73(12)
73(10) | (2) | 73(2)
73(10) | (6) | 73(6)
73(11) | (2) | 73(2)
73(11) | (6) | 73(6)
73(12)(a) | (2) | 73(2)
73(12)(a) | (6) | 73(6)
73(13) | (12) | 73(12)
73(15) | (2) | 73(2)
73(16)(a) | (15) | 73(15)
74(2) | (1) | 74(1)
74(3) | (1) | 74(1)
76(2) | (1) | 76(1)
80(1) | the Schedule | Sch
80(2) | (1) | 80(1)
81(2) | (1) | 81(1)
81(2)(b) | 15 | 15
81(2)(b) | 21 | 21
81(2)(b) | 28 | 28
81(2)(b) | 32 | 32
81(2)(b) | 33 | 33
81(2)(b) | 34 | 34
81(3) | (1) | 81(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Arms Offences Act 1973. -/
noncomputable def toArmsOffencesAct : Tree Ref := refs% "
Sch:1 | 4 | 4
Sch:2 | 6 | 6"

theorem toArmsOffencesAct_checked : Checked provisions ArmsOffencesAct.provisions toArmsOffencesAct .nil :=
  checked ArmsOffencesAct.sorted (by decide +kernel)

/-- To Betting Act 1960. -/
noncomputable def toBettingAct : Tree Ref := refs% "
Sch:3 | 3(1)(a) | 3(1)(a)
Sch:4 | 3(1)(c) | 3(1)(c)
Sch:5 | 4 | 4
Sch:6 | 5(3)(a) | 5(3)(a)"

theorem toBettingAct_checked : Checked provisions BettingAct.provisions toBettingAct .nil :=
  checked BettingAct.sorted (by decide +kernel)

/-- To Casino Control Act 2006. -/
noncomputable def toCasinoControlAct : Tree Ref := refs% "
Sch:7 | 110A | 110A
Sch:8 | 171 | 171
Sch:9 | 172 | 172
Sch:10 | 172A | 172A
Sch:11 | 174 | 174"

theorem toCasinoControlAct_checked : Checked provisions CasinoControlAct.provisions toCasinoControlAct .nil :=
  checked CasinoControlAct.sorted (by decide +kernel)

/-- To Common Gaming Houses Act 1961. -/
noncomputable def toCommonGamingHousesAct : Tree Ref := refs% "
Sch:15 | 4(1)(a) | 4(1)(a)
Sch:16 | 4(1)(c) | 4(1)(c)
Sch:17 | 5 | 5
Sch:18 | 6 | 6"

theorem toCommonGamingHousesAct_checked : Checked provisions CommonGamingHousesAct.provisions toCommonGamingHousesAct .nil :=
  checked CommonGamingHousesAct.sorted (by decide +kernel)

/-- To Computer Misuse Act 1993. -/
noncomputable def toComputerMisuseAct : Tree Ref := refs% "
Sch:19 | 3 | 3
Sch:20 | 4 | 4
Sch:21 | 5 | 5
Sch:22 | 6 | 6
Sch:23 | 7 | 7
Sch:24 | 8 | 8"

theorem toComputerMisuseAct_checked : Checked provisions ComputerMisuseAct.provisions toComputerMisuseAct .nil :=
  checked ComputerMisuseAct.sorted (by decide +kernel)

/-- To Copyright Act 2021. -/
noncomputable def toCopyrightAct : Tree Ref := refs% "
Sch:28A | 444(1) | 444(1)"

theorem toCopyrightAct_checked : Checked provisions CopyrightAct.provisions toCopyrightAct .nil :=
  checked CopyrightAct.sorted (by decide +kernel)

/-- To Customs Act 1960. -/
noncomputable def toCustomsAct : Tree Ref := refs% "
Sch:33 | 132 | 132"

theorem toCustomsAct_checked : Checked provisions CustomsAct.provisions toCustomsAct .nil :=
  checked CustomsAct.sorted (by decide +kernel)

/-- To Explosive Substances Act 1924. -/
noncomputable def toExplosiveSubstancesAct : Tree Ref := refs% "
Sch:34 | 5 | 5"

theorem toExplosiveSubstancesAct_checked : Checked provisions ExplosiveSubstancesAct.provisions toExplosiveSubstancesAct .nil :=
  checked ExplosiveSubstancesAct.sorted (by decide +kernel)

/-- To Goods and Services Tax Act 1993. -/
noncomputable def toGoodsAndServicesTaxAct : Tree Ref := refs% "
Sch:35 | 62 | 62
41(3)(b) | 4 | 4"

theorem toGoodsAndServicesTaxAct_checked : Checked provisions GoodsAndServicesTaxAct.provisions toGoodsAndServicesTaxAct .nil :=
  checked GoodsAndServicesTaxAct.sorted (by decide +kernel)

/-- To Immigration Act 1959. -/
noncomputable def toImmigrationAct : Tree Ref := refs% "
Sch:41 | 57(1)(c) | 57(1)(c)
2(1)(c) | 3 | 3"

theorem toImmigrationAct_checked : Checked provisions ImmigrationAct.provisions toImmigrationAct .nil :=
  checked ImmigrationAct.sorted (by decide +kernel)

/-- To Income Tax Act 1947. -/
noncomputable def toIncomeTaxAct : Tree Ref := refs% "
Sch:42 | 37M(4) | 37M(4)
Sch:43 | 96A | 96A
41(3)(a) | 3(1) | 3(1)"

theorem toIncomeTaxAct_checked : Checked provisions IncomeTaxAct.provisions toIncomeTaxAct .nil :=
  checked IncomeTaxAct.sorted (by decide +kernel)

/-- To Kidnapping Act 1961. -/
noncomputable def toKidnappingAct : Tree Ref := refs% "
Sch:44 | 3 | 3
Sch:45 | 4 | 4
Sch:46 | 5 | 5"

theorem toKidnappingAct_checked : Checked provisions KidnappingAct.provisions toKidnappingAct .nil :=
  checked KidnappingAct.sorted (by decide +kernel)

/-- To Misuse of Drugs Act 1973. -/
noncomputable def toMisuseOfDrugsAct : Tree Ref := refs% "
Sch:47 | 5 | 5
Sch:48 | 6 | 6
Sch:49 | 7 | 7
Sch:50 | 10 | 10
Sch:51 | 10A | 10A
Sch:52 | 11 | 11
Sch:53 | 11A | 11A
Sch:54 | 11C | 11C
Sch:55 | 11D(1) | 11D(1)
Sch:56 | 11D(2) | 11D(2)
Sch:57 | 11E | 11E"

theorem toMisuseOfDrugsAct_checked : Checked provisions MisuseOfDrugsAct.provisions toMisuseOfDrugsAct .nil :=
  checked MisuseOfDrugsAct.sorted (by decide +kernel)

/-- To Passports Act 2007. -/
noncomputable def toPassportsAct : Tree Ref := refs% "
Sch:60 | 36 | 36
Sch:61 | 38 | 38
Sch:62 | 41 | 41
Sch:63 | 42 | 42
Sch:64 | 44 | 44
Sch:65 | 47 | 47"

theorem toPassportsAct_checked : Checked provisions PassportsAct.provisions toPassportsAct .nil :=
  checked PassportsAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
Sch:66 | 130B | 130B
Sch:67 | 130C | 130C
Sch:68 | 143 | 143
Sch:69 | 144 | 144
Sch:70 | 145 | 145
Sch:71 | 146 | 146
Sch:72 | 147 | 147
Sch:73 | 148 | 148
Sch:74 | 204A | 204A
Sch:75 | 204B | 204B
Sch:76 | 268A | 268A
Sch:77 | 268B | 268B
Sch:78 | 268C | 268C
Sch:79 | 284 | 284
Sch:80 | 285 | 285
Sch:81 | 302 | 302
Sch:82 | 304 | 304
Sch:83 | 307(1) | 307(1)
Sch:84 | 308 | 308
Sch:85 | 308A | 308A
Sch:86 | 308B | 308B
Sch:87 | 323A | 323A
Sch:88 | 325 | 325
Sch:89 | 326 | 326
Sch:90 | 335A | 335A
Sch:91 | 342 | 342
Sch:92 | 347 | 347
Sch:93 | 348 | 348
Sch:94 | 363 | 363
Sch:95 | 363A | 363A
Sch:96 | 364 | 364
Sch:97 | 365 | 365
Sch:98 | 366 | 366
Sch:99 | 367 | 367
Sch:100 | 370 | 370
Sch:101 | 371 | 371
Sch:102 | 372 | 372
Sch:103 | 373 | 373
Sch:104 | 373A | 373A
Sch:105 | 376B(1) | 376B(1)
Sch:106 | 376C | 376C
Sch:107 | 376D | 376D
Sch:108 | 376E | 376E
Sch:109 | 376EA | 376EA
Sch:110 | 376EB | 376EB
Sch:111 | 376EC | 376EC
Sch:112 | 376ED | 376ED
Sch:113 | 376EE | 376EE
Sch:114 | 377BB | 377BB
Sch:115 | 377BC | 377BC
Sch:116 | 377BD | 377BD
Sch:117 | 377BE | 377BE
Sch:118 | 377BG | 377BG
Sch:119 | 377BH | 377BH
Sch:120 | 377BI | 377BI
Sch:121 | 377BJ | 377BJ
Sch:122 | 377BK | 377BK
Sch:123 | 377BL | 377BL
Sch:124 | 379A | 379A
Sch:125 | 382 | 382
Sch:126 | 384 | 384
Sch:127 | 385 | 385
Sch:128 | 386 | 386
Sch:129 | 387 | 387
Sch:130 | 388 | 388
Sch:131 | 389 | 389
Sch:132 | 392 | 392
Sch:133 | 395 | 395
Sch:134 | 396 | 396
Sch:135 | 406 | 406
Sch:136 | 407 | 407
Sch:137 | 408 | 408
Sch:138 | 409 | 409
Sch:139 | 411 | 411
Sch:140 | 412 | 412
Sch:141 | 413 | 413
Sch:142 | 414 | 414
Sch:143 | 416A | 416A
Sch:144 | 419 | 419
Sch:145 | 420 | 420
Sch:146 | 420A | 420A
Sch:147 | 424A | 424A
Sch:148 | 427 | 427
Sch:149 | 448 | 448
Sch:150 | 449 | 449
Sch:151 | 450 | 450
Sch:152 | 451 | 451
Sch:153 | 452 | 452
Sch:154 | 453 | 453
Sch:155 | 459 | 459
Sch:156 | 460 | 460
Sch:157 | 465 | 465
Sch:158 | 467 | 467
Sch:159 | 468 | 468
Sch:160 | 472 | 472
Sch:160 | 467 | 467
Sch:161 | 473 | 473
Sch:162 | 473A | 473A
Sch:163 | 473B | 473B
Sch:164 | 474 | 474
Sch:165 | 475 | 475
Sch:165 | 467 | 467
Sch:166 | 476 | 476
Sch:166 | 467 | 467
Sch:167 | 477 | 477
Sch:168 | 477A | 477A
Sch:169 | 489A | 489A
Sch:170 | 489B | 489B
Sch:171 | 489C | 489C
Sch:172 | 489D | 489D
Sch:173 | 489E | 489E
Sch:174 | 489F | 489F
Sch:175 | 489G | 489G
Sch:176 | 489H | 489H
Sch:177 | 489I | 489I
Sch:178 | 506 | 506
Sch:179 | 507 | 507"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Prevention of Corruption Act 1960. -/
noncomputable def toPreventionOfCorruptionAct : Tree Ref := refs% "
Sch:180 | 5 | 5
Sch:181 | 6 | 6
Sch:182 | 10 | 10
Sch:183 | 11 | 11
Sch:184 | 12 | 12"

theorem toPreventionOfCorruptionAct_checked : Checked provisions PreventionOfCorruptionAct.provisions toPreventionOfCorruptionAct .nil :=
  checked PreventionOfCorruptionAct.sorted (by decide +kernel)

/-- To Prevention of Human Trafficking Act 2014. -/
noncomputable def toPreventionOfHumanTraffickingAct : Tree Ref := refs% "
Sch:185 | 3 | 3
Sch:186 | 6 | 6"

theorem toPreventionOfHumanTraffickingAct_checked : Checked provisions PreventionOfHumanTraffickingAct.provisions toPreventionOfHumanTraffickingAct .nil :=
  checked PreventionOfHumanTraffickingAct.sorted (by decide +kernel)

/-- To Remote Gambling Act 2014. -/
noncomputable def toRemoteGamblingAct : Tree Ref := refs% "
Sch:187 | 9 | 9
Sch:188 | 10 | 10
Sch:189 | 11 | 11"

theorem toRemoteGamblingAct_checked : Checked provisions RemoteGamblingAct.provisions toRemoteGamblingAct .nil :=
  checked RemoteGamblingAct.sorted (by decide +kernel)

/-- To Trade Marks Act 1998. -/
noncomputable def toTradeMarksAct : Tree Ref := refs% "
Sch:190 | 46 | 46
Sch:191 | 47 | 47
Sch:192 | 48 | 48
Sch:193 | 49 | 49"

theorem toTradeMarksAct_checked : Checked provisions TradeMarksAct.provisions toTradeMarksAct .nil :=
  checked TradeMarksAct.sorted (by decide +kernel)

/-- To Women’s Charter 1961. -/
noncomputable def toWomensCharter : Tree Ref := refs% "
Sch:194 | 140(1)(a) | 140(1)(a)
Sch:195 | 141 | 141
Sch:196 | 142 | 142
Sch:197 | 146 | 146
Sch:198 | 147 | 147
Sch:199 | 148 | 148"

theorem toWomensCharter_checked : Checked provisions WomensCharter.provisions toWomensCharter .nil :=
  checked WomensCharter.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2(1)(b) | 4(1) | 4(1)
3(2)(a) | 6 | 6
39(1) | 154 | 154
39(2) | 2 | Part11Div2
39(2) | 11 | Part11
39(6) | 5 | Part5
39(6)(a) | 2 | Part11Div2
39(6)(a) | 11 | Part11
44(4) | 6 | 6"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Police Force Act 2004. -/
noncomputable def toPoliceForceAct : Tree Ref := refs% "
2(1)(d) | 64 | 64"

theorem toPoliceForceAct_checked : Checked provisions PoliceForceAct.provisions toPoliceForceAct .nil :=
  checked PoliceForceAct.sorted (by decide +kernel)

/-- To Evidence Act 1893. -/
noncomputable def toEvidenceAct : Tree Ref := refs% "
3(2)(b) | 128A(6) | 128A(6)
3(2)(c) | 3(7) | 3(7)
31(a) | 157 | 157
44(9) | 3(7) | 3(7)
44(9) | 128A(6) | 128A(6)"

theorem toEvidenceAct_checked : Checked provisions EvidenceAct.provisions toEvidenceAct .nil :=
  checked EvidenceAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
34(4) | 1 | Part20Div1
34(4) | 20 | Part20"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Corruption, Drug Trafficking and Other Serious Crimes (Confiscation of Benefits) Act 1992. -/
noncomputable def toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct : Tree Ref := refs% "
40(2) | 39 | 39
40(2) | 40(6) | 40(6)
44(9) | 36 | 36
44(9) | 37 | 37
44(9) | 40 | 40
44(9) | 49 | 49
46(1)(b) | 22 | 22
46(1)(a) | 22 | 22
46(1)(a) | 36 | 36
46(1)(a) | 37 | 37
46(1)(a) | 40 | 40
46(1)(a) | 49 | 49
68(2)(b) | 19 | 19
68(2)(b) | 20 | 20
68(2)(b) | 22 | 22
70(1) | 13(2) | 13(2)
70(1) | (6)(a) | 13(6)(a)
70(1) | 14 | 14
70(1) | 15(1) | 15(1)
70(1) | (6) | 15(6)
70(1) | (9)(b) | 15(9)(b)
70(1) | 18(3) | 18(3)
70(1) | 19(2) | 19(2)
70(1) | (3) | 19(3)
70(1) | (6) | 19(6)
70(1) | (8) | 19(8)
70(1) | (9) | 19(9)
70(1) | 20(4) | 20(4)
70(1) | (7) | 20(7)
70(1) | 21 | 21
70(1) | 22(3) | 22(3)
70(1) | (9) | 22(9)
70(1) | 23 | 23
70(1) | 24 | 24
70(1) | 25 | 25
70(1) | 26 | 26
70(1) | 27 | 27
70(1) | 28 | 28
70(1) | (4)(b) | 25(4)(b)
70(3)(b) | 15(5) | 15(5)
70(3)(f) | 15(9)(b) | 15(9)(b)
70(3)(f) | 15(9)(a) | 15(9)(a)
70(3)(g) | 19 | 19
70(3)(g) | 22 | 22
70(3)(h) | 21(4) | 21(4)
70(3)(h) | 20(8) | 20(8)
70(3)(i) | 22(3) | 22(3)
70(3)(i) | (7) | 22(7)
72(1) | 36 | 36
72(1) | 41 | 41
72(1) | 49 | 49
72(1) | 77 | 77
72(1) | (2) | 49(2)
72(1) | (3) | 49(3)
72(1) | (11)(b) | 49(11)(b)
72(1) | (12) | 49(12)
72(1) | (2) | 77(2)
72(2)(e) | 49 | 49"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsActMissing : Tree Ref := refs% "
70(1) | (6)(a) | 13(6)(a) | misread by the checker"

theorem toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct_checked : Checked provisions CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.provisions toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsActMissing :=
  checked CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
76(5) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch:12 | 8 | earlierVersion
Sch:12 | 7 | earlierVersion
Sch:13 | 16 | earlierVersion
Sch:13 | 12 | earlierVersion
Sch:14 | 17 | earlierVersion
Sch:14 | 13 | earlierVersion
Sch:25 | 9 | earlierVersion
Sch:25 | 8A | earlierVersion
Sch:26 | 10 | earlierVersion
Sch:26 | 8B | earlierVersion
Sch:27 | 136(1) | earlierVersion
Sch:28 | 136(2) | earlierVersion
Sch:29 | 50 | earlierVersion
Sch:29 | 43 | earlierVersion
Sch:30 | 51 | earlierVersion
Sch:30 | 44 | earlierVersion
Sch:31 | 53 | earlierVersion
Sch:31 | 46 | earlierVersion
Sch:32 | 54 | earlierVersion
Sch:32 | 47 | earlierVersion
Sch:36 | 13(3)(a) | earlierVersion
Sch:36 | 14(2A)(a) | earlierVersion
Sch:37 | 13(3)(b) | earlierVersion
Sch:37 | 14(2A)(b) | earlierVersion
Sch:38 | 13(3)(c) | earlierVersion
Sch:38 | 14(2A)(c) | earlierVersion
Sch:39 | 13(3)(d) | earlierVersion
Sch:39 | 14(2A)(d) | earlierVersion
Sch:40 | 13(3)(e) | earlierVersion
Sch:40 | 14(2A)(e) | earlierVersion
Sch:42 | 37J(4) | earlierVersion
Sch:58 | 19 | earlierVersion
Sch:58 | 14 | earlierVersion
Sch:59 | 47 | earlierVersion
Sch:59 | 28 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨1006, 576, 1, 35, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toArmsOffencesAct.size + toBettingAct.size + toCasinoControlAct.size + toCommonGamingHousesAct.size + toComputerMisuseAct.size + toCopyrightAct.size + toCustomsAct.size + toExplosiveSubstancesAct.size + toGoodsAndServicesTaxAct.size + toImmigrationAct.size + toIncomeTaxAct.size + toKidnappingAct.size + toMisuseOfDrugsAct.size + toPassportsAct.size + toPenalCode.size + toPreventionOfCorruptionAct.size + toPreventionOfHumanTraffickingAct.size + toRemoteGamblingAct.size + toTradeMarksAct.size + toWomensCharter.size + toCompaniesAct.size + toPoliceForceAct.size + toEvidenceAct.size + toCriminalProcedureCode.size + toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.size + toLimitedLiabilityPartnershipsAct.size, toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsActMissing.size, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toArmsOffencesAct_checked
#print axioms toBettingAct_checked
#print axioms toCasinoControlAct_checked
#print axioms toCommonGamingHousesAct_checked
#print axioms toComputerMisuseAct_checked
#print axioms toCopyrightAct_checked
#print axioms toCustomsAct_checked
#print axioms toExplosiveSubstancesAct_checked
#print axioms toGoodsAndServicesTaxAct_checked
#print axioms toImmigrationAct_checked
#print axioms toIncomeTaxAct_checked
#print axioms toKidnappingAct_checked
#print axioms toMisuseOfDrugsAct_checked
#print axioms toPassportsAct_checked
#print axioms toPenalCode_checked
#print axioms toPreventionOfCorruptionAct_checked
#print axioms toPreventionOfHumanTraffickingAct_checked
#print axioms toRemoteGamblingAct_checked
#print axioms toTradeMarksAct_checked
#print axioms toWomensCharter_checked
#print axioms toCompaniesAct_checked
#print axioms toPoliceForceAct_checked
#print axioms toEvidenceAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.OrganisedCrimeAct
