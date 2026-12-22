import Law
import Tables.DebtCollectionAct2022
import Tables.LegalProfessionAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.BankingAct
import Tables.MoneylendersAct
import Tables.FinanceCompaniesAct
import Tables.PenalCode
import Tables.CriminalLawTemporaryProvisionsAct
import Tables.InternalSecurityAct
import Tables.OrganisedCrimeAct
import Tables.ProtectionFromHarassmentAct
import Tables.SocietiesAct
import Tables.VandalismAct
import Tables.CompaniesAct
import Tables.PoliceForceAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.CriminalProcedureCode
/-! Debt Collection Act 2022. Act 27 of 2022. 452 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.DebtCollectionAct2022

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2(1) | 2(1)
Sch1 | 44(1) | 44(1)
Sch1:2 | 1 | Sch1:1
Sch1:2 | 1 | Sch1:1
Sch2 | 22(1)(d)(iii) | 22(1)(d)(iii)
Sch2 | 24(1)(a)(iii) | 24(1)(a)(iii)
Sch2 | 25(1)(d)(iii) | 25(1)(d)(iii)
Sch2 | 27(1)(a)(iii) | 27(1)(a)(iii)
Sch2 | 44(1) | 44(1)
Sch2:1(b) | 4 | Sch2:4
Sch2:1(b) | 5 | Sch2:5
Sch2:1(b) | 6 | Sch2:6
Sch2:1(b) | 7 | Sch2:7
Sch2:1(b) | 8 | Sch2:8
Sch2:2(b) | (a) | Sch2:2(a)
Sch2:2(c) | (a) | Sch2:2(a)
Sch2:2(c) | (b) | Sch2:2(b)
Sch2:3(b) | (a) | Sch2:3(a)
2(1) | 3(1)(b) | 3(1)(b)
2(1) | 3(3) | 3(3)
2(1) | 14(1) | 14(1)
2(1) | 14(1) | 14(1)
2(1) | 16 | 16
2(1) | 4(1) | 4(1)
2(1)(e) | 1 | Sch1:Part1
2(1)(e) | First | Sch1
2(1)(e) | (a) | 2(1)(a)
2(1)(e) | (b) | 2(1)(b)
2(1)(e) | (c) | 2(1)(c)
2(1)(e) | (d) | 2(1)(d)
2(1)(e) | 8 | 8
2(1)(e) | 3(1)(a) | 3(1)(a)
2(1)(e) | 20 | 20
2(1)(b) | 2 | Sch1:Part2
2(1)(b) | First | Sch1
2(4)(a) | 22(2)(b) | 22(2)(b)
2(4)(a) | 24(2) | 24(2)
2(4)(b) | 22(2)(b) | 22(2)(b)
2(4)(b) | 24(2) | 24(2)
2(4)(c) | 20 | 20
2(4)(c) | 25(2)(c) | 25(2)(c)
2(4)(c) | 27(2) | 27(2)
3(4) | (5) | 3(5)
3(5) | (4) | 3(4)
4(1)(d) | 3 | Part4Div3
4(1)(d) | 4 | Part4
4(4) | (3) | 4(3)
4(5) | 3 | Part4Div3
4(5) | 4 | Part4
4(6) | (5) | 4(5)
4(6)(a) | (1) | 4(1)
4(8)(a) | (3) | 4(3)
4(8)(b) | (5) | 4(5)
4(9) | (5) | 4(5)
4(11) | (1) | 4(1)
6(2) | 14(1) | 14(1)
6(4) | (1) | 6(1)
6(4) | (3) | 6(3)
6(5) | (1) | 6(1)
6(5) | (2) | 6(2)
6(5) | (3) | 6(3)
7(2) | (1) | 7(1)
7(3) | (2) | 7(2)
7(4)(a) | (1) | 7(1)
7(5) | (1) | 7(1)
7(5)(b) | (4)(b) | 7(4)(b)
7(6) | (1) | 7(1)
8(4) | (3) | 8(3)
9(2) | 22(1) | 22(1)
9(2) | 22(2)(b) | 22(2)(b)
9(2) | 24(2) | 24(2)
10(1) | 8 | 8
10(3) | (1) | 10(1)
10(3)(a)(i) | 20 | 20
10(3)(b)(ii) | 20 | 20
10(3)(b)(iv) | 11(4) | 11(4)
10(3)(b)(iv) | 21(6) | 21(6)
10(3)(b)(iv) | 22(2)(a) | 22(2)(a)
10(3)(b)(iv) | 25(2)(b) | 25(2)(b)
10(3)(b)(iv) | 26(5) | 26(5)
10(4) | (3)(b) | 10(3)(b)
10(5) | (1) | 10(1)
10(5) | 11 | 11
11(3) | (2)(b) | 11(2)(b)
11(4)(a) | (3)(a) | 11(3)(a)
11(4)(b) | (3)(b) | 11(3)(b)
11(4)(c) | (2)(b) | 11(2)(b)
11(4)(c) | (2) | 11(2)
12(1) | 22(1) | 22(1)
14(3) | (1)(b) | 14(1)(b)
14(3) | (1) | 14(1)
14(4) | (1) | 14(1)
14(5) | (1) | 14(1)
15(1) | 14(1) | 14(1)
15(2) | 14(1) | 14(1)
15(2) | (3) | 15(3)
15(3) | (2) | 15(2)
15(4) | (1) | 15(1)
15(4) | (2) | 15(2)
16(1) | (2) | 16(2)
16(1)(c) | (a) | 16(1)(a)
16(1)(c) | (b) | 16(1)(b)
16(2) | (1) | 16(1)
16(4) | (1) | 16(1)
16(4)(b) | (a) | 16(4)(a)
16(5) | (4) | 16(4)
16(7) | (8) | 16(8)
17(1)(a) | 20 | 20
17(3) | (1) | 17(1)
17(3) | (2) | 17(2)
18(1) | 20 | 20
18(2) | (1) | 18(1)
19(2)(b) | (a) | 19(2)(a)
19(2)(b) | (1) | 19(1)
19(3) | (1) | 19(1)
19(4)(a) | (1) | 19(1)
19(5) | (1) | 19(1)
19(5)(b) | (4)(b) | 19(4)(b)
20(4) | (3) | 20(3)
21(1) | 20 | 20
21(2) | (1) | 21(1)
21(2) | 20 | 20
21(2)(b) | (1) | 21(1)
21(3) | (4) | 21(4)
21(3) | (5) | 21(5)
21(3) | (6) | 21(6)
21(5) | (4)(b) | 21(4)(b)
21(6)(a) | (5)(a) | 21(5)(a)
21(6)(b) | (5)(b) | 21(5)(b)
21(6)(c) | (4)(b) | 21(4)(b)
21(6)(c) | (4) | 21(4)
22(1) | 23 | 23
22(1)(a)(iv) | (2)(a) | 22(2)(a)
22(1)(a)(iv) | 11(4) | 11(4)
22(1)(a)(iv) | 21(6) | 21(6)
22(1)(a)(iv) | 25(2)(b) | 25(2)(b)
22(1)(a)(iv) | 26(5) | 26(5)
22(1)(a)(v) | (2)(a) | 22(2)(a)
22(1)(d)(iii) | Second | Sch2
22(1)(f) | 8(3) | 8(3)
22(1)(f) | 8(4) | 8(4)
22(1)(g) | 8(3) | 8(3)
22(1)(g) | 8(4) | 8(4)
22(2) | (1) | 22(1)
22(2)(a) | (1)(a) | 22(1)(a)
22(4) | (1)(c) | 22(1)(c)
23(1) | 22 | 22
23(1)(b) | 22(1) | 22(1)
23(1)(b) | (2) | 22(2)
23(2) | 22(1) | 22(1)
23(2)(a) | (1) | 23(1)
23(2)(b) | (1)(c) | 23(1)(c)
23(3) | (2) | 23(2)
23(4) | 37 | 37
23(4) | 22(1) | 22(1)
23(4) | 22(2) | 22(2)
23(4) | (1) | 23(1)
23(5) | 22 | 22
24(1)(a)(iii) | Second | Sch2
24(1)(b) | 6(2) | 6(2)
24(1)(b) | 23 | 23
24(2)(b) | (5)(a) | 24(5)(a)
24(2)(b) | 37 | 37
24(2)(b) | (5)(b) | 24(5)(b)
24(3) | (2) | 24(2)
24(3) | (5) | 24(5)
24(3) | 6(2) | 6(2)
24(4) | (2) | 24(2)
24(4) | (5) | 24(5)
25(1) | 26 | 26
25(1) | 20 | 20
25(1)(b) | 20(3) | 20(3)
25(1)(b) | 20(4) | 20(4)
25(1)(d)(iii) | Second | Sch2
25(1)(e)(iii) | (2)(b) | 25(2)(b)
25(1)(e)(iii) | 26(5) | 26(5)
25(2)(b) | (1)(e) | 25(1)(e)
26(1) | 25 | 25
26(1)(a) | 25 | 25
26(1)(b) | 25(1) | 25(1)
26(1)(b) | (2) | 25(2)
26(2) | 25(1) | 25(1)
26(2)(a) | (1) | 26(1)
26(2)(b) | (1)(c) | 26(1)(c)
26(3) | (2) | 26(2)
26(4) | 37 | 37
26(4) | 25(1) | 25(1)
26(4) | 20 | 20
26(4) | 25(2) | 25(2)
26(4) | (1) | 26(1)
26(5) | 20 | 20
26(5) | (3) | 26(3)
26(6) | (5) | 26(5)
26(7) | 20 | 20
27(1)(a) | 20 | 20
27(1)(a)(iii) | Second | Sch2
27(1)(b) | 26 | 26
27(2) | 20 | 20
27(2) | (6)(a) | 27(6)(a)
27(2) | 37 | 37
27(2) | (6)(b) | 27(6)(b)
27(3) | (2) | 27(2)
27(3) | (6) | 27(6)
27(4) | (2) | 27(2)
27(4) | (6) | 27(6)
27(5) | (2) | 27(2)
27(5) | (6) | 27(6)
27(6)(a) | 20 | 20
28(2) | (1) | 28(1)
28(2) | 20 | 20
28(3) | (1) | 28(1)
29(1)(d) | 20 | 20
29(1)(f)(i) | 22 | 22
29(1)(f)(ii) | 25 | 25
29(1)(f)(ii) | 20 | 20
29(2) | 4 | 4
30(1) | (3) | 30(3)
30(1) | (4) | 30(4)
30(1)(f) | 29(1) | 29(1)
30(2) | (1) | 30(1)
30(2) | (4) | 30(4)
30(2)(b)(i) | 29(1) | 29(1)
30(2)(c) | (b)(i) | 30(2)(b)(i)
30(3) | (1) | 30(1)
30(4)(a) | (1) | 30(1)
30(4)(a) | (1) | 30(1)
30(4)(a) | (2)(a) | 30(2)(a)
30(4)(a) | (b) | 30(2)(b)
30(5) | (3) | 30(3)
30(5) | (1) | 30(1)
30(5) | 29(1) | 29(1)
30(6) | (4) | 30(4)
30(6) | (1) | 30(1)
30(6) | (2)(a) | 30(2)(a)
30(6) | (b) | 30(2)(b)
30(6) | 29(1) | 29(1)
30(7) | (1)(e) | 30(1)(e)
30(8) | (2)(b) | 30(2)(b)
30(9) | (1)(f) | 30(1)(f)
30(10)(c) | (a) | 30(10)(a)
30(10)(c) | (b) | 30(10)(b)
30(10)(d) | (a) | 30(10)(a)
30(10)(d) | (b) | 30(10)(b)
30(10)(e) | (a) | 30(10)(a)
30(10)(e) | (b) | 30(10)(b)
31(1)(b)(ii) | 29(1) | 29(1)
31(1)(c) | 29(1) | 29(1)
31(1)(d) | 29(1) | 29(1)
31(2) | (1)(b) | 31(1)(b)
31(5) | (1)(c) | 31(1)(c)
31(6) | (1)(b) | 31(1)(b)
31(7) | (1)(b) | 31(1)(b)
34(1) | 30(1) | 30(1)
34(1) | 31(1)(a) | 31(1)(a)
34(1) | (b) | 31(1)(b)
34(1) | 31(1)(c) | 31(1)(c)
34(2)(a) | 30(1)(f) | 30(1)(f)
34(2)(a) | 31(1)(b) | 31(1)(b)
34(2)(b) | 30(1)(f) | 30(1)(f)
34(2)(b) | 31(1)(b) | 31(1)(b)
34(3) | (2) | 34(2)
34(4) | (1) | 34(1)
34(5) | (1) | 34(1)
35(2) | (1) | 35(1)
36(a) | 8 | 8
36(b) | 10 | 10
36(c) | 11 | 11
36(d) | 16 | 16
36(e) | 20 | 20
36(f) | 21(1) | 21(1)
36(f) | 20 | 20
36(g) | 21(3) | 21(3)
36(g) | 20 | 20
36(h) | 22(1) | 22(1)
36(i) | 22(2) | 22(2)
36(j) | 24(5)(b) | 24(5)(b)
36(k) | 25(1) | 25(1)
36(k) | 20 | 20
36(l) | 25(2) | 25(2)
36(l) | 20 | 20
36(m) | 27(6)(b) | 27(6)(b)
36(m) | 20 | 20
36(a) | (a) | 36(a)
36(b) | (b) | 36(b)
36(b) | (c) | 36(c)
36(c) | (d) | 36(d)
36(d) | 20 | 20
36(d) | (e) | 36(e)
36(e) | 20 | 20
36(e) | (f) | 36(f)
36(e) | (g) | 36(g)
36(f) | (h) | 36(h)
36(f) | (i) | 36(i)
36(f) | (j) | 36(j)
36(g) | 20 | 20
36(g) | (k) | 36(k)
36(g) | (l) | 36(l)
36(g) | (m) | 36(m)
37(3) | (2) | 37(2)
37(6) | (4) | 37(4)
38 | 37 | 37
39(3) | (2) | 39(2)
39(5) | (2) | 39(2)
40(3) | (2) | 40(2)
40(5) | (2) | 40(2)
40(6)(b) | 39(6) | 39(6)
40(6)(b) | (2) | 40(2)
40(6)(b) | 39(6) | 39(6)
44(1) | 1 | Sch1:Part1
44(1) | First | Sch1
44(1) | Second | Sch2
44(2) | (1) | 44(1)
44(3) | (1) | 44(1)
45(2)(c) | 20 | 20
45(2)(o)(iii) | 20 | 20
46(1)(a) | 6 | 6
46(1)(b) | 6 | 6
46(1)(b) | 6(1) | 6(1)
46(1)(b) | 6 | 6
46(1)(b) | (2) | 46(2)
46(1)(b) | 6 | 6
46(2) | (1) | 46(1)
46(3) | 17 | 17
46(3) | (1) | 46(1)
46(3) | 17 | 17
46(3) | (4) | 46(4)
46(3) | 17 | 17
46(4) | (3) | 46(3)
46(4)(b)(ii) | (i) | 46(4)(b)(i)
46(4)(b)(ii) | 19 | 19
46(6) | 6 | 6
46(6) | 6(6) | 6(6)
46(6) | 17 | 17
46(6) | 17(4) | 17(4)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Legal Profession Act 1966. -/
noncomputable def toLegalProfessionAct : Tree Ref := refs% "
Sch1:2 | 2(1) | 2(1)"

theorem toLegalProfessionAct_checked : Checked provisions LegalProfessionAct.provisions toLegalProfessionAct .nil :=
  checked LegalProfessionAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
Sch1:2 | 2(1) | 2(1)
22(4)(a) | 125(2) | 125(2)"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Banking Act 1970. -/
noncomputable def toBankingAct : Tree Ref := refs% "
Sch1:2 | 2(1) | 2(1)
Sch1:2 | 56 | 56
Sch1:2 | 57B | 57B
Sch1:2 | 55Q | 55Q"

theorem toBankingAct_checked : Checked provisions BankingAct.provisions toBankingAct .nil :=
  checked BankingAct.sorted (by decide +kernel)

/-- To Moneylenders Act 2008. -/
noncomputable def toMoneylendersAct : Tree Ref := refs% "
Sch1:2 | 2 | 2
Sch2:4 | 19 | 19
Sch2:4 | 47 | 47
Sch2:4 | 49 | 49"

theorem toMoneylendersAct_checked : Checked provisions MoneylendersAct.provisions toMoneylendersAct .nil :=
  checked MoneylendersAct.sorted (by decide +kernel)

/-- To Finance Companies Act 1967. -/
noncomputable def toFinanceCompaniesAct : Tree Ref := refs% "
Sch1:2 | 2 | 2"

theorem toFinanceCompaniesAct_checked : Checked provisions FinanceCompaniesAct.provisions toFinanceCompaniesAct .nil :=
  checked FinanceCompaniesAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
Sch2:1(a) | 144 | 144
Sch2:1(a) | 145 | 145
Sch2:1(a) | 147 | 147
Sch2:1(a) | 148 | 148
Sch2:1(a) | 152 | 152
Sch2:1(a) | 158 | 158
Sch2:1(a) | 304 | 304
Sch2:1(a) | 304A | 304A
Sch2:1(a) | 307 | 307
Sch2:1(a) | 308 | 308
Sch2:1(a) | 308A | 308A
Sch2:1(a) | 323A | 323A
Sch2:1(a) | 324 | 324
Sch2:1(a) | 325 | 325
Sch2:1(a) | 326 | 326
Sch2:1(a) | 327 | 327
Sch2:1(a) | 328 | 328
Sch2:1(a) | 329 | 329
Sch2:1(a) | 332 | 332
Sch2:1(a) | 333 | 333
Sch2:1(a) | 335 | 335
Sch2:1(a) | 335B | 335B
Sch2:1(a) | 342 | 342
Sch2:1(a) | 347 | 347
Sch2:1(a) | 353 | 353
Sch2:1(a) | 356 | 356
Sch2:1(a) | 384 | 384
Sch2:1(a) | 385 | 385
Sch2:1(a) | 386 | 386
Sch2:1(a) | 387 | 387
Sch2:1(a) | 388 | 388
Sch2:1(a) | 389 | 389
Sch2:1(a) | 392 | 392
Sch2:1(a) | 393 | 393
Sch2:1(a) | 394 | 394
Sch2:1(a) | 395 | 395
Sch2:1(a) | 396 | 396
Sch2:1(a) | 397 | 397
Sch2:1(a) | 399 | 399
Sch2:1(a) | 402 | 402
Sch2:1(a) | 435 | 435
Sch2:1(a) | 436 | 436
Sch2:1(a) | 440 | 440
Sch2:1(a) | 459 | 459
Sch2:1(a) | 460 | 460
Sch2:1(a) | 506 | 506
Sch2:1(b) | 5 | Chap5
Sch2:1(c) | 300(a) | 300(a)
Sch2:1(c) | 302(1) | 302(1)
Sch2:1(d) | 300(b) | 300(b)
Sch2:1(d) | (c) | 300(c)
Sch2:1(d) | 302(2) | 302(2)
39(4)(a) | 5 | Chap5
39(4)(a) | 5A | Chap5A
40(4)(a) | 5 | Chap5
40(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Criminal Law (Temporary Provisions) Act 1955. -/
noncomputable def toCriminalLawTemporaryProvisionsAct : Tree Ref := refs% "
Sch2:2(a) | 3 | 3
Sch2:2(a) | 4 | 4
Sch2:2(a) | 9 | 9
Sch2:2(a) | 10 | 10
Sch2:2(a) | 13 | 13
Sch2:2(a) | 14 | 14
Sch2:2(a) | 27A | 27A
Sch2:2(a) | 33 | 33
Sch2:2(b) | 17 | 17
Sch2:2(c) | 20 | 20
25(1)(d)(iv) | 5 | Part5"

theorem toCriminalLawTemporaryProvisionsAct_checked : Checked provisions CriminalLawTemporaryProvisionsAct.provisions toCriminalLawTemporaryProvisionsAct .nil :=
  checked CriminalLawTemporaryProvisionsAct.sorted (by decide +kernel)

/-- To Internal Security Act 1960. -/
noncomputable def toInternalSecurityAct : Tree Ref := refs% "
Sch2:3(a) | 4 | 4
Sch2:3(a) | 5 | 5
Sch2:3(a) | 6 | 6
Sch2:3(a) | 7 | 7
Sch2:3(a) | 22 | 22
Sch2:3(a) | 23 | 23
Sch2:3(a) | 24 | 24
Sch2:3(a) | 25 | 25
Sch2:3(a) | 26 | 26
Sch2:3(a) | 27 | 27
Sch2:3(b) | 39 | 39
25(1)(d)(iv) | 2 | Part2Chap2
25(1)(d)(iv) | 2 | Part2"

theorem toInternalSecurityAct_checked : Checked provisions InternalSecurityAct.provisions toInternalSecurityAct .nil :=
  checked InternalSecurityAct.sorted (by decide +kernel)

/-- To Organised Crime Act 2015. -/
noncomputable def toOrganisedCrimeAct : Tree Ref := refs% "
Sch2:5 | 5 | 5
Sch2:5 | 6 | 6
Sch2:5 | 7 | 7
Sch2:5 | 12 | 12
Sch2:5 | 13 | 13"

theorem toOrganisedCrimeAct_checked : Checked provisions OrganisedCrimeAct.provisions toOrganisedCrimeAct .nil :=
  checked OrganisedCrimeAct.sorted (by decide +kernel)

/-- To Protection from Harassment Act 2014. -/
noncomputable def toProtectionFromHarassmentAct : Tree Ref := refs% "
Sch2:6 | 3 | 3
Sch2:6 | 4 | 4
Sch2:6 | 5 | 5
Sch2:6 | 6 | 6
Sch2:6 | 7 | 7"

theorem toProtectionFromHarassmentAct_checked : Checked provisions ProtectionFromHarassmentAct.provisions toProtectionFromHarassmentAct .nil :=
  checked ProtectionFromHarassmentAct.sorted (by decide +kernel)

/-- To Societies Act 1966. -/
noncomputable def toSocietiesAct : Tree Ref := refs% "
Sch2:7 | 14 | 14
Sch2:7 | 16 | 16
Sch2:7 | 18 | 18
Sch2:7 | 23 | 23"

theorem toSocietiesAct_checked : Checked provisions SocietiesAct.provisions toSocietiesAct .nil :=
  checked SocietiesAct.sorted (by decide +kernel)

/-- To Vandalism Act 1966. -/
noncomputable def toVandalismAct : Tree Ref := refs% "
Sch2:8 | 3 | 3"

theorem toVandalismAct_checked : Checked provisions VandalismAct.provisions toVandalismAct .nil :=
  checked VandalismAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2(1) | 4(1) | 4(1)
2(1)(a) | 19 | 19"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Police Force Act 2004. -/
noncomputable def toPoliceForceAct : Tree Ref := refs% "
2(1)(e) | 2(1) | 2(1)"

theorem toPoliceForceAct_checked : Checked provisions PoliceForceAct.provisions toPoliceForceAct .nil :=
  checked PoliceForceAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
22(4)(b) | 3(2) | Sch5:3(2)
22(4)(b) | Fifth | Sch5"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
32 | 370 | 370
32 | 371 | 371
32 | 372 | 372
33(a) | 6(5) | 6(5)
33(a) | 6(1) | 6(1)
33(b) | 17(3) | 17(3)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toCriminalProcedureCodeMissing : Tree Ref := refs% "
33(a) | 6(5) | 6(5) | added later
33(a) | 6(1) | 6(1) | added later"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode toCriminalProcedureCodeMissing :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

def counts : Counts := ⟨656, 452, 2, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toLegalProfessionAct.size + toInsolvencyRestructuringAndDissolutionAct.size + toBankingAct.size + toMoneylendersAct.size + toFinanceCompaniesAct.size + toPenalCode.size + toCriminalLawTemporaryProvisionsAct.size + toInternalSecurityAct.size + toOrganisedCrimeAct.size + toProtectionFromHarassmentAct.size + toSocietiesAct.size + toVandalismAct.size + toCompaniesAct.size + toPoliceForceAct.size + toLimitedLiabilityPartnershipsAct.size + toCriminalProcedureCode.size, toCriminalProcedureCodeMissing.size, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toLegalProfessionAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toBankingAct_checked
#print axioms toMoneylendersAct_checked
#print axioms toFinanceCompaniesAct_checked
#print axioms toPenalCode_checked
#print axioms toCriminalLawTemporaryProvisionsAct_checked
#print axioms toInternalSecurityAct_checked
#print axioms toOrganisedCrimeAct_checked
#print axioms toProtectionFromHarassmentAct_checked
#print axioms toSocietiesAct_checked
#print axioms toVandalismAct_checked
#print axioms toCompaniesAct_checked
#print axioms toPoliceForceAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toCriminalProcedureCode_checked

end Law.DebtCollectionAct2022
