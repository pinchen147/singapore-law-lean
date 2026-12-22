import Law
import Tables.FilmsAct
import Tables.BroadcastingAct
import Tables.TelecommunicationsAct
import Tables.CriminalProcedureCode
import Tables.PenalCode
import Tables.LimitedLiabilityPartnershipsAct
/-! Films Act 1981. 2020 Revised Edition. 347 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.FilmsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1)(a)(iii) | (i) | 2(1)(a)(i)
2(1)(a)(iii) | (ii) | 2(1)(a)(ii)
2(1)(c) | 10A(1) | 10A(1)
2(1)(c) | 10A(1) | 10A(1)
2(1)(c) | 18 | 18
2(1)(c) | 18 | 18
2(1)(c) | 4(1)(a) | 4(1)(a)
2(1)(c) | 13 | 13
2(1)(a) | 15 | 15
2(1)(a) | 15(9) | 15(9)
2(1)(b) | 20(1) | 20(1)
2(1)(c) | 26 | 26
2(1)(c) | 27 | 27
2(1)(d) | 15 | 15
2(1)(d) | 25 | 25
2(1)(d) | 16 | 16
2(1)(e) | (a) | 2(1)(a)
2(1)(e) | (b) | 2(1)(b)
2(1)(e) | (c) | 2(1)(c)
2(1)(e) | (d) | 2(1)(d)
2(1)(e) | 4(1)(c) | 4(1)(c)
2(1)(c) | 40 | 40
2(1)(b) | (5) | 2(5)
2(1)(c) | (5) | 2(5)
2(1)(c) | 19 | 19
2(1)(c) | 7 | 7
2(1)(b) | 4(1)(b) | 4(1)(b)
2(1)(c)(iii) | 35(1) | 35(1)
2(1)(b) | 20C | 20C
2(3) | (1) | 2(1)
2(3) | (2) | 2(2)
2(4)(a)(ii) | (b) | 2(4)(b)
2(5) | (1) | 2(1)
2(7) | 23 | 23
2(7) | 34 | 34
2(7) | 34A | 34A
5(1) | (4) | 5(4)
5(2) | (1) | 5(1)
5(3) | (1) | 5(1)
6(2) | (1) | 6(1)
7(2) | (1) | 7(1)
7(4) | (5) | 7(5)
7(5) | (4) | 7(4)
8(1)(b) | 11 | 11
8(2) | 11 | 11
8(3) | 11 | 11
10A(3) | (1) | 10A(1)
10A(5) | (4) | 10A(4)
10A(5) | (1) | 10A(1)
10A(5) | (6) | 10A(6)
10A(6) | (5) | 10A(5)
10A(7) | (4) | 10A(4)
10A(7) | (1) | 10A(1)
10A(7) | (5) | 10A(5)
10A(8) | (1) | 10A(1)
11(1) | (2) | 11(2)
11(1)(f) | (2)(b)(iv) | 11(2)(b)(iv)
11(1)(f) | 8 | 8
11(1)(g) | (2)(b)(ii) | 11(2)(b)(ii)
11(1)(g) | (iii) | 11(2)(b)(iii)
11(2)(a) | 8 | 8
11(2)(a)(ii) | 10A(1) | 10A(1)
11(2)(b) | (a) | 11(2)(a)
11(2)(b)(iv) | 8 | 8
11(2)(b)(v) | 8 | 8
11(2)(b)(v) | (vi) | 11(2)(b)(vi)
11(3)(a) | (1) | 11(1)
11(3)(b) | (2) | 11(2)
11(4) | (2) | 11(2)
11(4)(a) | (3) | 11(3)
11(4)(b) | (3)(c) | 11(3)(c)
11(5) | (3) | 11(3)
11(6) | (1) | 11(1)
11(7) | (1) | 11(1)
11(7) | (6) | 11(6)
11(8) | 28 | 28
11(8) | (1) | 11(1)
11(8) | (7) | 11(7)
11(9) | (1) | 11(1)
11(12) | 8 | 8
12(2) | (1) | 12(1)
12(3) | (1) | 12(1)
13(2) | (1) | 13(1)
14(2) | (1) | 14(1)
14(2)(a)(iv) | (1)(b) | 14(1)(b)
15(1) | (10) | 15(10)
15(1) | 14 | 14
15(1) | 24A(1)(b) | 24A(1)(b)
15(2)(a) | 20(1) | 20(1)
15(2)(b) | (3) | 15(3)
15(2)(b) | 14 | 14
15(3) | (10) | 15(10)
15(4) | 16 | 16
15(6) | (1) | 15(1)
15(6) | (2) | 15(2)
15(6) | (3) | 15(3)
15(6) | (4) | 15(4)
15(8) | (1) | 15(1)
15(8) | (2) | 15(2)
15(8) | (3) | 15(3)
15(9)(b) | (a) | 15(9)(a)
15A(1) | 15(3) | 15(3)
15A(2) | (1) | 15A(1)
15A(3) | (1) | 15A(1)
15B(1) | 15(1) | 15(1)
15B(1) | (2) | 15(2)
15B(1) | (3) | 15(3)
15B(1) | (4) | 15(4)
15B(1)(b) | 5(1) | 5(1)
15B(2) | 15(1) | 15(1)
15B(2) | (2) | 15(2)
15B(2) | (3) | 15(3)
15B(2) | (4) | 15(4)
15B(2)(a) | 15 | 15
17(2) | (1) | 17(1)
17(3) | (1) | 17(1)
17(4) | (1) | 17(1)
17(4) | (2) | 17(2)
17(4)(a) | 14 | 14
17(5) | (4)(b) | 17(4)(b)
17(5) | (4)(a) | 17(4)(a)
18(1)(a) | 15 | 15
18(1)(a) | 26 | 26
18(1)(a) | 27 | 27
18(1)(a) | 15 | 15
18(1)(a) | 26 | 26
18(1)(a) | 27 | 27
18(6) | (5) | 18(5)
18(7) | 14 | 14
18(8) | (7) | 18(7)
19(3) | (2) | 19(2)
19(4)(a) | (1)(a) | 19(1)(a)
19(4)(a) | (b) | 19(1)(b)
19(4)(a) | (c) | 19(1)(c)
19(5) | (4)(a) | 19(4)(a)
19(5) | (b) | 19(4)(b)
20A(2) | (1) | 20A(1)
20A(3)(a) | 20B | 20B
20B(1) | (3) | 20B(3)
20B(1) | (2) | 20B(2)
20B(1)(b) | 19(2)(b) | 19(2)(b)
20B(1)(b) | (c) | 19(2)(c)
20B(1)(e) | 20(2) | 20(2)
20B(1)(g) | (2)(a) | 20B(2)(a)
20B(3) | (1) | 20B(1)
20B(3) | (2) | 20B(2)
20B(4) | (1) | 20B(1)
20B(4) | (2) | 20B(2)
20B(5) | (6) | 20B(6)
20B(5) | (1) | 20B(1)
20B(5) | (2) | 20B(2)
20B(5) | (4) | 20B(4)
20B(6) | 28 | 28
20B(6) | (1) | 20B(1)
20B(6) | (2) | 20B(2)
20B(6) | (5) | 20B(5)
20B(7) | (3) | 20B(3)
20B(7) | (6) | 20B(6)
20B(8) | (1) | 20B(1)
20B(12) | (1)(h) | 20B(1)(h)
20B(12)(a) | 15 | 15
20B(12)(b) | 15(2) | 15(2)
21(4) | (2) | 21(2)
21(4) | (3) | 21(3)
21(4) | 17(3) | 17(3)
21(5)(a)(i) | 18 | 18
21(5)(a)(iii) | 18 | 18
21(5)(b)(i) | 18 | 18
21(5)(b)(iii) | 18 | 18
21(7) | 18(2) | 18(2)
21(8) | (1) | 21(1)
21(8) | (2) | 21(2)
21(8) | (3) | 21(3)
21(8) | (5) | 21(5)
21(8) | (6) | 21(6)
21(8) | (7) | 21(7)
21(8)(a) | (1) | 21(1)
21(8)(a) | (2) | 21(2)
21(8)(a) | (3) | 21(3)
21(8)(b) | (5) | 21(5)
21(8)(b) | (6) | 21(6)
21(8)(b) | (7) | 21(7)
21(9) | (7) | 21(7)
22(1)(a)(i) | 22A | 22A
22(1)(a)(ii) | 22A | 22A
22(1)(b)(i) | 22A | 22A
22(1)(b)(ii) | 22A | 22A
22(2) | 22A | 22A
22(3) | 22A | 22A
22(4) | (1) | 22(1)
22(4) | (2) | 22(2)
22(4) | (3) | 22(3)
22A(2) | (1) | 22A(1)
22A(3) | (2) | 22A(2)
22A(4) | 16 | 16
23(2) | (1) | 23(1)
23(2)(b) | (a) | 23(2)(a)
23(3) | (1) | 23(1)
23(5) | (4)(f) | 23(4)(f)
23(6) | (4)(g) | 23(4)(g)
23(7)(a) | (1) | 23(1)
23(7)(a) | (4)(h) | 23(4)(h)
23(7)(b) | (1) | 23(1)
23(7)(b) | (4)(h) | 23(4)(h)
23(8) | (1) | 23(1)
23(8) | (4)(h) | 23(4)(h)
23(9) | (4)(h) | 23(4)(h)
23(9) | (8) | 23(8)
23(10) | (8) | 23(8)
24(1) | 24A | 24A
24(1)(a) | 15 | 15
24(1)(a)(ii) | 16 | 16
24(1)(b) | 15 | 15
24(1)(c) | 15 | 15
24(1)(d) | 18 | 18
24(1)(e) | 17(2) | 17(2)
24(1)(f) | 22A | 22A
24(2)(b) | 14 | 14
24(2)(c) | 14 | 14
24(2)(d) | 15(2) | 15(2)
24(3) | (1)(f) | 24(1)(f)
24(3) | 22A | 22A
24(4) | (1)(a)(i) | 24(1)(a)(i)
24(5) | (1) | 24(1)
24(5)(b)(ii) | 15B(2)(b) | 15B(2)(b)
24A(1) | 24(1)(a)(i) | 24(1)(a)(i)
24A(2) | (1) | 24A(1)
24A(3) | (1) | 24A(1)
24A(4) | (1) | 24A(1)
24A(4) | 15 | 15
24A(4) | 14 | 14
25(2) | (3) | 25(3)
25(2) | (4) | 25(4)
26(1) | 24 | 24
26(1) | 15(5) | 15(5)
26(1)(b)(iii) | 18(2) | 18(2)
26(1)(b)(iii) | (3) | 18(3)
26(2) | 24 | 24
26(2) | 15 | 15
26(2) | 16 | 16
26(2) | 17 | 17
27(2) | (1) | 27(1)
27(2)(b) | 14 | 14
27(3) | (2) | 27(2)
27(4) | 26(1) | 26(1)
27(4) | 26(4) | 26(4)
27(5) | (2) | 27(2)
27(6) | 15 | 15
28(1)(a) | 7 | 7
28(1)(b) | 11 | 11
28(1)(c) | 19 | 19
28(1)(d) | 20B | 20B
28(2)(a) | (1)(a) | 28(1)(a)
28(2)(b) | (1)(b) | 28(1)(b)
28(2)(c) | (1)(b) | 28(1)(b)
28(2)(d) | (1)(c) | 28(1)(c)
28(2)(e) | (1)(d) | 28(1)(d)
28(4) | (1) | 28(1)
28A | 14(3) | 14(3)
28A | 18(7) | 18(7)
28A(a) | 15 | 15
28A(b) | 24 | 24
32(1) | 29 | 29
32(1) | 30 | 30
32(1) | 31 | 31
32(2) | 30(1) | 30(1)
32(2) | 31(1) | 31(1)
34(2)(a) | (1) | 34(1)
34(2)(b) | (1) | 34(1)
34(2)(c) | (1) | 34(1)
34(3) | (2) | 34(2)
34(3) | (1) | 34(1)
34(4) | (1) | 34(1)
34(5) | (3)(h) | 34(3)(h)
34(6) | (3)(i) | 34(3)(i)
34(7) | (3)(j) | 34(3)(j)
34(8) | (3)(j) | 34(3)(j)
34(9) | (3)(k) | 34(3)(k)
34(9) | (4) | 34(4)
34(10) | (3)(k) | 34(3)(k)
34(10) | (4) | 34(4)
34(11) | 34A | 34A
34A(1) | 34 | 34
34A(1)(a)(i) | 6(2) | 6(2)
34A(1)(a)(i) | 6(1)(c) | 6(1)(c)
34A(1)(a)(ii) | 21(1) | 21(1)
34A(1)(a)(ii) | 29(1) | 29(1)
34A(1)(a)(ii) | (2) | 29(2)
34A(1)(a)(ii) | (3) | 29(3)
34A(1)(a)(ii) | (4) | 29(4)
34A(1)(a)(ii) | 30(1) | 30(1)
34A(1)(a)(ii) | (2) | 30(2)
34A(1)(a)(ii) | 31(1) | 31(1)
34A(1)(a)(ii) | (2) | 31(2)
34A(1)(a)(ii) | 32(1) | 32(1)
34A(1)(a)(ii) | 33 | 33
34A(1)(a)(ii) | 35(2) | 35(2)
34A(1)(b)(i) | (a)(i) | 34A(1)(a)(i)
34A(2) | (1) | 34A(1)
34A(2)(c) | (1)(a) | 34A(1)(a)
34A(3) | 34 | 34
34A(4) | (3) | 34A(3)
34A(4) | 34 | 34
34B(1)(b)(i) | 12 | 12
34B(1)(b)(ii) | 22A | 22A
34B(1)(b)(iii) | 19 | 19
34B(1)(b)(iv) | 7(5) | 7(5)
34B(1)(b)(iv) | 20B(3) | 20B(3)
34B(1)(b)(iv) | 10A(5) | 10A(5)
34B(1)(b)(iv) | 11(3) | 11(3)
34B(1)(b)(v) | 24 | 24
34B(1)(b)(v) | 28 | 28
34B(1)(d) | (c) | 34B(1)(c)
34B(2) | (1) | 34B(1)
34B(3)(b) | 23 | 23
34B(3)(b) | 34 | 34
34B(3)(b) | 34A | 34A
34B(3)(c) | 34A | 34A
34B(4)(a) | 34(3)(k) | 34(3)(k)
34B(4)(a) | (4) | 34(4)
34B(4)(b) | 34(3)(k) | 34(3)(k)
34B(4)(b) | (4) | 34(4)
34B(5) | 34(3)(k) | 34(3)(k)
34B(5) | (4) | 34(4)
34B(6) | (5) | 34B(5)
35(2) | (1) | 35(1)
38(3) | (2) | 38(2)
38(5) | (2) | 38(2)
38A(3) | (2) | 38A(2)
38A(5) | (2) | 38A(2)
41(2) | (1) | 41(1)
41(2)(g) | 19 | 19
41(2)(j) | 24 | 24
41(2)(j) | 28 | 28"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Broadcasting Act 1994. -/
noncomputable def toBroadcastingAct : Tree Ref := refs% "
2(1)(c) | 2(1) | 2(1)"

theorem toBroadcastingAct_checked : Checked provisions BroadcastingAct.provisions toBroadcastingAct .nil :=
  checked BroadcastingAct.sorted (by decide +kernel)

/-- To Telecommunications Act 1999. -/
noncomputable def toTelecommunicationsAct : Tree Ref := refs% "
2(1)(c) | 2 | 2"

theorem toTelecommunicationsAct_checked : Checked provisions TelecommunicationsAct.provisions toTelecommunicationsAct .nil :=
  checked TelecommunicationsAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
34(8) | 370 | 370
34(8) | 371 | 371
34(8) | 372 | 372
34A(4) | 370 | 370
34A(4) | 371 | 371
34A(4) | 372 | 372"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
38(4)(a) | 5 | Chap5
38(4)(a) | 5A | Chap5A
38A(4)(a) | 5 | Chap5
38A(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
38(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

def counts : Counts := ⟨787, 347, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toBroadcastingAct.size + toTelecommunicationsAct.size + toCriminalProcedureCode.size + toPenalCode.size + toLimitedLiabilityPartnershipsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toBroadcastingAct_checked
#print axioms toTelecommunicationsAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toPenalCode_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.FilmsAct
