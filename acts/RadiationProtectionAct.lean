import Law
import Tables.RadiationProtectionAct
import Tables.PenalCode
import Tables.EnvironmentalProtectionAndManagementAct
import Tables.PropertyTaxAct
import Tables.EvidenceAct
import Tables.MutualAssistanceInCriminalMattersAct
import Tables.ExtraditionAct
import Tables.LimitedLiabilityPartnershipsAct
/-! Radiation Protection Act 2007. 2020 Revised Edition. 192 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.RadiationProtectionAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2(1) | 2(1)
Sch1 | 56 | 56
Sch1:2 | 1 | Sch1:1
Sch2 | 2(1) | 2(1)
Sch2 | 30(1) | 30(1)
Sch2 | 36(2)(b) | 36(2)(b)
Sch2 | 56 | 56
2(1) | 4(2) | 4(2)
2(1)(c) | (a) | 2(1)(a)
2(1)(c) | (b) | 2(1)(b)
2(1)(c) | 8 | 8
2(1)(c) | 20 | 20
2(1)(c) | First | Sch1
2(1)(a) | 29 | 29
2(1)(a) | 31 | 31
2(1)(a) | 32 | 32
2(1)(a) | 33 | 33
2(1)(a) | 34 | 34
2(1)(b) | Second | Sch2
2(1)(c) | (a) | 2(1)(a)
2(1)(c) | (b) | 2(1)(b)
2(1)(d) | 29 | 29
2(1)(d) | 32 | 32
2(1)(d) | 33 | 33
2(1)(d) | (b) | 2(1)(b)
2(1)(e) | (a) | 2(1)(a)
2(1)(e) | (b) | 2(1)(b)
2(1)(e) | (d) | 2(1)(d)
2(1)(a) | 35 | 35
2(1)(b) | 35 | 35
2(1)(c) | 35 | 35
2(1)(b) | (a) | 2(1)(a)
3(1) | (2) | 3(2)
3(1) | 3 | Part3
3(1) | 8 | Part8
3(1) | 10 | Part10
6(2) | (1) | 6(1)
7(5) | (1) | 7(1)
7(6) | (2) | 7(2)
7(6) | (3) | 7(3)
7(6) | (4) | 7(4)
10(2) | (1) | 10(1)
10(3) | (2)(e) | 10(2)(e)
12(2) | (1) | 12(1)
13(1) | (2) | 13(2)
13(2) | 12 | 12
13(2) | (1) | 13(1)
13(4) | (1) | 13(1)
14(2) | 46 | 46
14(3) | (1)(a) | 14(1)(a)
15(2) | (1) | 15(1)
16(2) | (1) | 16(1)
17(2) | 58 | 58
17(2) | (1) | 17(1)
17(3) | (1) | 17(1)
18(1) | (2) | 18(2)
18(2) | (1) | 18(1)
18(3) | (1) | 18(1)
19(2)(k) | (a) | 19(2)(a)
19(2)(k) | (j) | 19(2)(j)
19(3) | (2)(a) | 19(2)(a)
19(3) | (b) | 19(2)(b)
19(3) | (c) | 19(2)(c)
19(3) | (d) | 19(2)(d)
19(3) | (g) | 19(2)(g)
19(3) | (h) | 19(2)(h)
19(3) | (i) | 19(2)(i)
19(3) | (j) | 19(2)(j)
19(3) | (k) | 19(2)(k)
20(3)(b) | 25 | 25
20(3)(b) | 26 | 26
21(b) | 26 | 26
22(1) | 21 | 21
22(2) | 21 | 21
23(2) | (1) | 23(1)
25(2) | (3) | 25(3)
26(1) | 21 | 21
26(2) | (3) | 26(3)
26(2)(a) | 21 | 21
26(2)(b) | 21 | 21
27(1)(a) | 24 | 24
28(2) | (1) | 28(1)
30(1) | Second | Sch2
30(2) | (1) | 30(1)
33(2) | (1) | 33(1)
33(2)(a) | (b) | 33(2)(b)
33(2)(a) | (c) | 33(2)(c)
34(b) | 33 | 33
35(3) | (1) | 35(1)
35(4) | (3) | 35(3)
36(2)(a) | 29 | 29
36(2)(a) | 32 | 32
36(2)(a) | 33 | 33
36(2)(b) | Second | Sch2
39(3) | (4) | 39(4)
39(4) | (3) | 39(3)
39(5) | (4) | 39(4)
39(6)(b) | (b) | 39(6)(b)
39(7) | (6) | 39(6)
39(9)(b)(i) | 32 | 32
39(9)(b)(i) | 33 | 33
39(9)(b)(i) | 34 | 34
39(9)(b)(i) | (c) | 2(1)(c)
39(9)(b)(i) | (d) | 2(1)(d)
39(9)(b)(i) | (e) | 2(1)(e)
39(9)(b)(i) | 2(1) | 2(1)
40(1)(a) | 6 | 6
40(1)(a) | 7 | 7
40(1)(a) | 12 | 12
40(1)(a) | 15 | 15
42 | 25 | 25
42 | 26 | 26
42 | 41 | 41
45(2) | (1) | 45(1)
45(2)(a) | 25 | 25
45(2)(a) | 26 | 26
45(2)(b) | 26 | 26
45(2)(c) | 41 | 41
46(1) | 8 | 8
46(1) | 14 | 14
46(1) | 15 | 15
49 | 53 | 53
50(2) | (1) | 50(1)
54 | 6 | 6
54 | 7 | 7
54 | 8A | Part8A
56(1) | First | Sch1
56(1) | Second | Sch2
56(2) | (1) | 56(1)
56(3) | (1) | 56(1)
57(2) | (1) | 57(1)
57(3) | (1) | 57(1)
57(3) | (1) | 57(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
Sch2:1 | 379 | 379
Sch2:2 | 380 | 380
Sch2:3 | 381 | 381
Sch2:4 | 382 | 382
Sch2:5 | 384 | 384
Sch2:6 | 385 | 385
Sch2:7 | 386 | 386
Sch2:8 | 387 | 387
Sch2:9 | 388 | 388
Sch2:10 | 389 | 389
Sch2:11 | 392 | 392
Sch2:12 | 392 | 392
Sch2:13 | 393 | 393
Sch2:14 | 394 | 394
Sch2:15 | 395 | 395
Sch2:16 | 399 | 399
Sch2:17 | 402 | 402
Sch2:18 | 403 | 403
Sch2:19 | 406 | 406
Sch2:20 | 407 | 407
Sch2:21 | 408 | 408
Sch2:22 | 409 | 409
Sch2:23 | 417 | 417
Sch2:24 | 418 | 418
Sch2:25 | 419 | 419
Sch2:26 | 420 | 420
Sch2:27 | 468 | 468
2(1)(d) | 384 | 384
2(1)(d) | 385 | 385
2(1)(d) | 386 | 386
2(1)(d) | 387 | 387
2(1)(d) | 388 | 388
2(1)(d) | 389 | 389
2(1)(e) | 34 | 34
2(1)(e) | 35 | 35
2(1)(e) | 37 | 37
2(1)(c) | 34 | 34
2(1)(c) | 35 | 35
2(1)(c) | 37 | 37
31(2)(a) | 378 | 378
31(2)(b) | 390 | 390
33(2)(b) | 300(b) | 300(b)
33(2)(c) | 300(a) | 300(a)"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Environmental Protection and Management Act 1999. -/
noncomputable def toEnvironmentalProtectionAndManagementAct : Tree Ref := refs% "
2(1) | 3(1) | 3(1)"

theorem toEnvironmentalProtectionAndManagementAct_checked : Checked provisions EnvironmentalProtectionAndManagementAct.provisions toEnvironmentalProtectionAndManagementAct .nil :=
  checked EnvironmentalProtectionAndManagementAct.sorted (by decide +kernel)

/-- To Property Tax Act 1960. -/
noncomputable def toPropertyTaxAct : Tree Ref := refs% "
2(1)(b) | 10 | 10"

theorem toPropertyTaxAct_checked : Checked provisions PropertyTaxAct.provisions toPropertyTaxAct .nil :=
  checked PropertyTaxAct.sorted (by decide +kernel)

/-- To Evidence Act 1893. -/
noncomputable def toEvidenceAct : Tree Ref := refs% "
36(5) | 128 | 128
36(5) | 128A | 128A
36(5) | 129 | 129"

theorem toEvidenceAct_checked : Checked provisions EvidenceAct.provisions toEvidenceAct .nil :=
  checked EvidenceAct.sorted (by decide +kernel)

/-- To Mutual Assistance in Criminal Matters Act 2000. -/
noncomputable def toMutualAssistanceInCriminalMattersAct : Tree Ref := refs% "
38(1) | 3 | Part3
38(2) | 2(1) | 2(1)"

theorem toMutualAssistanceInCriminalMattersAct_checked : Checked provisions MutualAssistanceInCriminalMattersAct.provisions toMutualAssistanceInCriminalMattersAct .nil :=
  checked MutualAssistanceInCriminalMattersAct.sorted (by decide +kernel)

/-- To Extradition Act 1968. -/
noncomputable def toExtraditionAct : Tree Ref := refs% "
39(1) | 3 | Part3
39(1) | 4 | Part4
39(3) | 4 | 4
39(5) | 4 | 4
39(6)(b) | 4 | 4
39(7) | 4 | 4
39(7) | 3 | 3
39(8)(a)(ii) | 4 | 4"

theorem toExtraditionAct_checked : Checked provisions ExtraditionAct.provisions toExtraditionAct .nil :=
  checked ExtraditionAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
50(5) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

def counts : Counts := ⟨441, 192, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPenalCode.size + toEnvironmentalProtectionAndManagementAct.size + toPropertyTaxAct.size + toEvidenceAct.size + toMutualAssistanceInCriminalMattersAct.size + toExtraditionAct.size + toLimitedLiabilityPartnershipsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPenalCode_checked
#print axioms toEnvironmentalProtectionAndManagementAct_checked
#print axioms toPropertyTaxAct_checked
#print axioms toEvidenceAct_checked
#print axioms toMutualAssistanceInCriminalMattersAct_checked
#print axioms toExtraditionAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.RadiationProtectionAct
