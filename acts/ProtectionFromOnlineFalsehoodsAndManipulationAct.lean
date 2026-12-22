import Law
import Tables.ProtectionFromOnlineFalsehoodsAndManipulationAct
import Tables.CriminalProcedureCode
import Tables.SupremeCourtOfJudicatureAct
import Tables.InfoCommunicationsMediaDevelopmentAuthorityAct
import Tables.TelecommunicationsAct
import Tables.NewspaperAndPrintingPressesAct
import Tables.BroadcastingAct
import Tables.ParliamentaryElectionsAct
import Tables.PenalCode
import Tables.LimitedLiabilityPartnershipsAct
/-! Protection from Online Falsehoods and Manipulation Act 2019. 2020 Revised Edition. 318 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ProtectionFromOnlineFalsehoodsAndManipulationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 56 | 56
2(1) | 40 | 40
2(1) | 55 | 55
2(1) | 6 | 6
2(1)(b) | 11 | 11
2(1)(b) | 32 | 32
2(1)(c) | 22 | 22
2(1)(c) | 23 | 23
2(1)(e) | 3 | Part3
2(1)(e) | 4 | Part4
2(1)(e) | 62 | 62
2(1)(e) | 62 | 62
2(1)(e) | 24(4) | 24(4)
2(1)(e) | 12 | 12
2(1)(e) | 21 | 21
3(1) | 2 | Part2
3(2) | 2 | Part2
3(3) | (1) | 3(1)
3(3) | (2) | 3(2)
7(2) | (3) | 7(3)
7(2) | (1) | 7(1)
7(3)(a) | (1) | 7(1)
7(4) | (1) | 7(1)
8(2) | (1) | 8(1)
8(3) | (1) | 8(1)
9(2) | (1) | 9(1)
9(3) | (1) | 9(1)
9(4) | (1) | 9(1)
9(5) | (1) | 9(1)
9(5) | (2) | 9(2)
9(5) | (3) | 9(3)
9(6) | (5) | 9(5)
9(7)(a) | (1) | 9(1)
9(7)(b) | (5) | 9(5)
10(1) | 3 | Part3
10(2) | 3 | Part3
13(1) | 3 | Part3
13(2) | 3 | Part3
13(3) | 3 | Part3
13(4) | 3 | Part3
13(5) | 3 | Part3
13(5) | 17 | 17
13(5) | 19 | 19
13(6) | 3 | Part3
14 | 3 | Part3
15(1) | 3 | Part3
15(2) | (1) | 15(1)
15(2)(a) | 3 | Part3
15(2)(b) | 19 | 19
15(2)(b) | 3 | Part3
15(3) | 3 | Part3
16(1)(a) | 3 | Part3
17(1) | 3 | Part3
17(2) | 19 | 19
17(2) | 3 | Part3
17(4) | 3 | Part3
17(5) | 3 | Part3
17(6) | 3 | Part3
17(6) | (1) | 17(1)
17(6) | 19 | 19
17(7) | (6) | 17(6)
17(7) | 3 | Part3
17(9) | (1) | 17(1)
17(9) | 3 | Part3
18 | 3 | Part3
19(1) | 3 | Part3
19(1) | 3 | Part3
19(2) | 3 | Part3
19(2) | 3 | Part3
19(2) | (1) | 19(1)
19(3) | 3 | Part3
19(4) | 14 | 14
19(4) | 17 | 17
19(4) | 3 | Part3
19(4) | 3 | Part3
19(5) | 14 | 14
19(5) | 3 | Part3
19(5) | 3 | Part3
20(1) | 4 | Part4
20(2) | 4 | Part4
21(2) | (1) | 21(1)
21(2)(b) | (1) | 21(1)
22(2) | (1) | 22(1)
23(1) | (2) | 23(2)
23(2) | (1) | 23(1)
23(2)(a) | (1)(a) | 23(1)(a)
23(2)(b) | (1)(b) | 23(1)(b)
23(2)(c) | (1)(c) | 23(1)(c)
23(2)(d) | (1)(d) | 23(1)(d)
23(2)(e) | (1)(e) | 23(1)(e)
24(2) | (1) | 24(1)
24(2) | (3) | 24(3)
24(3) | (1) | 24(1)
24(4) | (1) | 24(1)
24(4) | (1) | 24(1)
25(1) | 4 | Part4
25(2) | 4 | Part4
25(3) | 4 | Part4
25(4) | 4 | Part4
25(4) | 29 | 29
25(4) | 31 | 31
25(5) | 4 | Part4
25(7) | 7 | 7
26 | 4 | Part4
26(b) | 4 | Part4
27(1) | 4 | Part4
27(2) | 24(1) | 24(1)
27(3) | (1) | 27(1)
27(3)(a) | 4 | Part4
27(3)(b) | 31 | 31
27(4) | 4 | Part4
27(5) | (1) | 27(1)
27(5) | 4 | Part4
28(1)(a) | 4 | Part4
29(1) | 4 | Part4
29(2) | 31 | 31
29(2) | 4 | Part4
29(4) | 4 | Part4
29(5) | 4 | Part4
29(6) | 4 | Part4
29(7) | 4 | Part4
29(7) | (1) | 29(1)
29(7) | 31 | 31
29(8) | (7) | 29(7)
29(8) | 4 | Part4
29(8) | 4 | Part4
29(10) | (1) | 29(1)
29(10) | 4 | Part4
30 | 4 | Part4
31(1) | 4 | Part4
31(1) | 4 | Part4
31(2) | 4 | Part4
31(2) | (1) | 31(1)
31(3) | 4 | Part4
31(4) | 26 | 26
31(4) | 27 | 27
31(4) | 28 | 28
31(4) | 4 | Part4
31(4) | 4 | Part4
31(5) | 29 | 29
31(5) | 4 | Part4
31(5) | 4 | Part4
31(6) | 26 | 26
31(6) | 4 | Part4
31(6) | 4 | Part4
32(1)(a) | 3 | Part3
32(1)(a) | 4 | Part4
32(2) | (1)(a) | 32(1)(a)
32(3)(d) | (c) | 32(3)(c)
32(6) | (3)(f) | 32(3)(f)
32(7) | (6) | 32(6)
32(11) | 62 | 62
32(11) | (5)(b) | 32(5)(b)
32(11) | (10)(b) | 32(10)(b)
32(12) | (1) | 32(1)
32(12)(a) | 3 | Part3
32(12)(a) | 4 | Part4
32(12)(a) | 3 | Part3
32(12)(a) | 4 | Part4
32(12)(a) | (1) | 32(1)
32(12)(c) | (1) | 32(1)
33(2)(a) | 32(3)(f) | 32(3)(f)
34(2)(a) | 32(3)(f) | 32(3)(f)
34(4) | (3) | 34(3)
34(5) | (3) | 34(3)
34(6) | (3) | 34(3)
35(2) | 32(9) | 32(9)
35(5) | 32(1)(a) | 32(1)(a)
35(5) | (b) | 32(1)(b)
35(6) | (1) | 35(1)
35(6) | 32(8) | 32(8)
35(8) | (1) | 35(1)
36(3) | (1) | 36(1)
36(4) | (1) | 36(1)
36(5) | (4) | 36(4)
36(6)(a) | (1) | 36(1)
36(6)(b) | (4) | 36(4)
37(4) | (1) | 37(1)
37(4) | 62 | 62
37(5) | (3) | 37(3)
37(5) | 62 | 62
37(6) | (1) | 37(1)
37(6) | (2) | 37(2)
37(6) | (3) | 37(3)
37(7) | (1) | 37(1)
37(7) | (2) | 37(2)
37(7) | (3) | 37(3)
37(8) | (1) | 37(1)
37(8) | (2) | 37(2)
37(8) | (3) | 37(3)
38(2) | (1) | 38(1)
38(3) | (1) | 38(1)
39(1) | 36 | 36
39(1) | 37 | 37
39(1) | 38 | 38
39(2) | 36 | 36
39(2) | 37 | 37
39(2) | 38 | 38
40(1) | (2) | 40(2)
40(2) | (1) | 40(1)
40(2)(c) | (1) | 40(1)
40(2)(d) | (1) | 40(1)
42(2) | (1) | 42(1)
42(2)(b) | 46 | 46
42(4) | (1) | 42(1)
43(3) | (2) | 43(2)
44(2) | 46 | 46
44(7) | (1) | 44(1)
44(7) | 46 | 46
44(8) | (7) | 44(7)
44(10) | (1) | 44(1)
46(2) | (1) | 46(1)
46(3) | 41 | 41
46(3) | 44 | 44
46(4) | 41 | 41
47(1) | 3 | Part3
47(1) | 4 | Part4
47(2) | 3 | Part3
47(2) | 4 | Part4
47(3) | (1) | 47(1)
47(3) | 62 | 62
47(4) | (1) | 47(1)
48(2)(c)(i) | 3 | Part3
48(2)(c)(ii) | 4 | Part4
48(3) | (1) | 48(1)
48(3) | (2) | 48(2)
48(3)(g) | 3 | Part3
48(3)(g) | 4 | Part4
48(4)(a) | (1) | 48(1)
48(4)(a) | (2) | 48(2)
48(6) | (5) | 48(5)
48(9) | (1) | 48(1)
49(4) | (2) | 49(2)
49(4) | (3) | 49(3)
49(7) | 62 | 62
50(2) | (1) | 50(1)
51(1) | 50 | 50
51(2) | 50 | 50
52(1) | 16 | 16
52(1) | 28 | 28
52(1) | 32(1) | 32(1)
52(1) | (8) | 32(8)
52(1) | 33 | 33
52(1) | 34 | 34
52(1) | 43 | 43
52(1) | 47(2) | 47(2)
52(1) | 54 | 54
52(2) | 10 | 10
52(2) | 19 | 19
52(2) | 20 | 20
52(2) | 24(4) | 24(4)
52(2) | 31 | 31
52(2) | 40 | 40
52(2) | 46 | 46
52(6) | (1) | 52(1)
52(6) | (2) | 52(2)
52(7) | 53 | 53
53(2) | 52(1) | 52(1)
53(2) | (4) | 52(4)
53(2) | (6) | 52(6)
53(2)(a) | (1) | 53(1)
53(2)(b) | (1) | 53(1)
54(1)(a) | 3 | Part3
54(1)(a) | 4 | Part4
54(1)(a) | 50 | 50
54(2)(a) | (1) | 54(1)
54(3)(a) | (1) | 54(1)
54(4) | (2) | 54(2)
54(4) | (3) | 54(3)
55(3) | 56 | 56
55(4) | (1)(b) | 55(1)(b)
55(4) | (c) | 55(1)(c)
56 | the Schedule | Sch
58(2) | 2 | Part2
58(3) | (2) | 58(2)
58(5) | (2) | 58(2)
59(2) | 2 | Part2
59(3) | (2) | 59(2)
59(5) | (2) | 59(2)
60(1) | 7 | 7
60(1) | 8 | 8
60(1) | 9 | 9
60(1) | 15 | 15
60(1) | 27 | 27
60(1) | 32(6) | 32(6)
60(1) | 34(5) | 34(5)
60(1) | 36 | 36
60(1) | 37 | 37
60(1) | 38 | 38
60(1) | 42 | 42
60(1) | 47 | 47
60(1) | 50(3) | 50(3)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
Sch | 6 | 6
Sch | 4 | Part4
Sch | 14 | 14
Sch | 17 | 17
Sch:3 | 78(2) | 78(2)
Sch:4 | 81 | 81
Sch:4 | 83 | 83
Sch:4 | 111 | 111
Sch:4 | 112 | 112
Sch:4 | 113 | 113
Sch:4 | 19 | Part19
9(7)(b) | 148 | 148
36(6)(b) | 148 | 148"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
2(1) | 29C | 29C"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

/-- To Info-Communications Media Development Authority Act 2016. -/
noncomputable def toInfoCommunicationsMediaDevelopmentAuthorityAct : Tree Ref := refs% "
2(1)(c) | 3 | 3"

theorem toInfoCommunicationsMediaDevelopmentAuthorityAct_checked : Checked provisions InfoCommunicationsMediaDevelopmentAuthorityAct.provisions toInfoCommunicationsMediaDevelopmentAuthorityAct .nil :=
  checked InfoCommunicationsMediaDevelopmentAuthorityAct.sorted (by decide +kernel)

/-- To Telecommunications Act 1999. -/
noncomputable def toTelecommunicationsAct : Tree Ref := refs% "
2(1)(c) | 5 | 5
2(1)(e) | 2 | 2
23(1)(d) | 5 | 5"

theorem toTelecommunicationsAct_checked : Checked provisions TelecommunicationsAct.provisions toTelecommunicationsAct .nil :=
  checked TelecommunicationsAct.sorted (by decide +kernel)

/-- To Newspaper and Printing Presses Act 1974. -/
noncomputable def toNewspaperAndPrintingPressesAct : Tree Ref := refs% "
23(1)(b) | 21 | 21"

theorem toNewspaperAndPrintingPressesAct_checked : Checked provisions NewspaperAndPrintingPressesAct.provisions toNewspaperAndPrintingPressesAct .nil :=
  checked NewspaperAndPrintingPressesAct.sorted (by decide +kernel)

/-- To Broadcasting Act 1994. -/
noncomputable def toBroadcastingAct : Tree Ref := refs% "
23(1)(c) | 2(1) | 2(1)"

theorem toBroadcastingAct_checked : Checked provisions BroadcastingAct.provisions toBroadcastingAct .nil :=
  checked BroadcastingAct.sorted (by decide +kernel)

/-- To Parliamentary Elections Act 1954. -/
noncomputable def toParliamentaryElectionsAct : Tree Ref := refs% "
52(7) | 24 | 24"

theorem toParliamentaryElectionsAct_checked : Checked provisions ParliamentaryElectionsAct.provisions toParliamentaryElectionsAct .nil :=
  checked ParliamentaryElectionsAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
58(4)(a) | 5 | Chap5
58(4)(a) | 5A | Chap5A
59(4)(a) | 5 | Chap5
59(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
58(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

def counts : Counts := ⟨672, 318, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCriminalProcedureCode.size + toSupremeCourtOfJudicatureAct.size + toInfoCommunicationsMediaDevelopmentAuthorityAct.size + toTelecommunicationsAct.size + toNewspaperAndPrintingPressesAct.size + toBroadcastingAct.size + toParliamentaryElectionsAct.size + toPenalCode.size + toLimitedLiabilityPartnershipsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toSupremeCourtOfJudicatureAct_checked
#print axioms toInfoCommunicationsMediaDevelopmentAuthorityAct_checked
#print axioms toTelecommunicationsAct_checked
#print axioms toNewspaperAndPrintingPressesAct_checked
#print axioms toBroadcastingAct_checked
#print axioms toParliamentaryElectionsAct_checked
#print axioms toPenalCode_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.ProtectionFromOnlineFalsehoodsAndManipulationAct
