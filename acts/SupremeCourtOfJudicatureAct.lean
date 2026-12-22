import Law
import Tables.SupremeCourtOfJudicatureAct
import Tables.FamilyJusticeAct
import Tables.ProtectionFromOnlineFalsehoodsAndManipulationAct
import Tables.PresidentialElectionsAct
import Tables.AdministrationOfJusticeProtectionAct
import Tables.ArbitrationAct
import Tables.CompetitionAct
import Tables.InternationalArbitrationAct
import Tables.MaintenanceOfParentsAct
import Tables.PatentsAct
import Tables.PersonalDataProtectionAct
import Tables.LegalProfessionAct
import Tables.BroadcastingAct
import Tables.NewspaperAndPrintingPressesAct
import Tables.EvidenceAct
import Tables.CriminalProcedureCode
import Tables.AdministrationOfMuslimLawAct
import Tables.WomensCharter
import Tables.LandAcquisitionAct
import Tables.StateCourtsAct
/-! Supreme Court of Judicature Act 1969. 2020 Revised Edition. 371 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SupremeCourtOfJudicatureAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 18(2) | 18(2)
Sch1 | 18I(1)(a) | 18I(1)(a)
Sch2 | 69 | 69
Sch3 | 21(1) | 21(1)
Sch3 | 83(1) | 83(1)
Sch4 | 29(b) | 29(b)
Sch4 | 80(2A)(i) | 80(2A)(i)
Sch4 | 83(1) | 83(1)
Sch4:1 | 2 | Sch4:2
Sch4:2 | 1 | Sch4:1
Sch5 | 29A(1)(b) | 29A(1)(b)
Sch5 | (c) | 29A(1)(c)
Sch5 | (2)(b) | 29A(2)(b)
Sch5 | 83(1) | 83(1)
Sch5:1 | 29C | 29C
Sch5:2(1) | (2) | Sch5:2(2)
Sch5:2(1) | 4(2) | Sch5:4(2)
Sch5:2(1) | 29A(1)(b) | 29A(1)(b)
Sch5:2(2) | 29A(1)(b) | 29A(1)(b)
Sch5:3 | 4(2) | Sch5:4(2)
Sch5:3(m) | 3 | Part3
Sch5:3(m) | 4 | Part4
Sch5:4(2) | 29A(1)(b) | 29A(1)(b)
Sch5:4(2) | 29A(1)(c) | 29A(1)(c)
Sch5:4(2) | 3 | Sch5:3
Sch6 | 29C(2) | 29C(2)
Sch6 | 83(1) | 83(1)
Sch6:1 | 29C(2) | 29C(2)
Sch7 | 36(1) | 36(1)
Sch7 | 54(1) | 54(1)
Sch7 | 83(1) | 83(1)
Sch7 | (1A) | 83(1A)
Sch7 | 1(a) | Sch8:1(a)
Sch7 | (b) | Sch8:1(b)
Sch7 | 2(a) | Sch8:2(a)
Sch7 | Eighth | Sch8
Sch7:1(1) | 32(1) | 32(1)
Sch7:1(1)(d) | 40(1) | 40(1)
Sch7:1(2) | 32(1) | 32(1)
Sch7:1(2)(a) | 29D(2)(b) | 29D(2)(b)
Sch7:1(2)(b) | 2(k)(ii) | Sch7:2(k)(ii)
Sch7:1(3) | 32(1) | 32(1)
Sch7:2 | 32(1) | 32(1)
Sch7:2(b) | 40(1) | 40(1)
Sch7:3(1) | 50(1) | 50(1)
Sch7:3(1)(d) | 58(1) | 58(1)
Sch7:3(2) | 50(1) | 50(1)
Sch7:3(2)(a) | 29D(1) | 29D(1)
Sch7:3(2)(b) | 29E(1) | 29E(1)
Sch7:3(3) | 50(1) | 50(1)
Sch7:4 | 50(1) | 50(1)
Sch7:4(b) | 58(1) | 58(1)
Sch8 | 37(1)(b) | 37(1)(b)
Sch8 | 55(1)(b) | 55(1)(b)
Sch8 | 83(1) | 83(1)
Sch8 | (1A) | 83(1A)
Sch8:1(a) | 2(e) | Sch7:2(e)
Sch8:1(a) | (f) | Sch7:2(f)
Sch8:1(a) | (g) | Sch7:2(g)
Sch8:1(a) | (h) | Sch7:2(h)
Sch8:1(a) | (i) | Sch7:2(i)
Sch8:1(a) | (j) | Sch7:2(j)
Sch8:1(a) | Seventh | Sch7
Sch8:1(b) | 2(k) | Sch7:2(k)
Sch8:1(b) | Seventh | Sch7
Sch8:2(a) | 4(e) | Sch7:4(e)
Sch8:2(a) | (f) | Sch7:4(f)
Sch8:2(a) | (g) | Sch7:4(g)
Sch8:2(a) | (h) | Sch7:4(h)
Sch8:2(a) | (i) | Sch7:4(i)
Sch8:2(a) | (j) | Sch7:4(j)
Sch8:2(a) | Seventh | Sch7
Sch9 | 46 | 46
Sch9 | 83(1) | 83(1)
Sch9:1(a) | 40(1) | 40(1)
8(4) | (2A) | 8(2A)
8(4) | (3) | 8(3)
8(6) | (2) | 8(2)
8A(1) | 8 | 8
8A(2) | (1) | 8A(1)
10A(2) | (3) | 10A(3)
10B(1) | (2) | 10B(2)
10B(2) | (1) | 10B(1)
10B(2) | 7 | 7
16(2) | (1) | 16(1)
17(1) | 16 | 16
17A(1) | 16 | 16
17A(1) | 17 | 17
17A(3) | (2)(b) | 17A(2)(b)
17A(3) | (c) | 17A(2)(c)
17A(3)(a) | (2)(b) | 17A(2)(b)
17A(3)(a) | (c) | 17A(2)(c)
17A(3)(b) | (2)(b) | 17A(2)(b)
17A(3A) | (3) | 17A(3)
17A(4) | (3) | 17A(3)
17A(5) | (3)(a) | 17A(3)(a)
17A(6) | (3)(b) | 17A(3)(b)
17A(7) | (2) | 17A(2)
17A(8) | (2)(c) | 17A(2)(c)
18(2) | (1) | 18(1)
18(2) | First | Sch1
18(3) | (2) | 18(2)
18B(2) | (1) | 18B(1)
18C | 18D | 18D
18C | 18M | 18M
18C | 80(2A) | 80(2A)
18D(2) | (1) | 18D(1)
18F(1) | (2) | 18F(2)
18F(2) | (1)(a) | 18F(1)(a)
18F(2) | (b) | 18F(1)(b)
18F(2) | (c) | 18F(1)(c)
18H(4) | (5) | 18H(5)
18H(6) | (5) | 18H(5)
18I(1)(a) | 1 | Sch1:1
18I(1)(a) | First | Sch1
18J(3) | (1) | 18J(1)
18K(2) | (1) | 18K(1)
21(1)(a) | (3) | 21(3)
21(1)(b) | Third | Sch3
21(2A) | (1) | 21(1)
21(3) | (1) | 21(1)
27(2) | (1) | 27(1)
27(3) | (2) | 27(2)
27(4) | (1) | 27(1)
27(4) | (2) | 27(2)
28A(2) | (1) | 28A(1)
28A(2)(a)(ii) | 17(1)(b) | 17(1)(b)
28A(2)(a)(ii) | (c) | 17(1)(c)
29(b) | Fourth | Sch4
29A(1)(b) | Fifth | Sch5
29A(1)(b) | (3) | 29A(3)
29A(1)(c) | Fifth | Sch5
29A(1)(c) | 3 | Sch5:3
29A(1)(c) | 4(1) | Sch5:4(1)
29A(2) | (1) | 29A(1)
29A(2)(b) | Fifth | Sch5
29A(3) | (1)(b) | 29A(1)(b)
29B(4) | (2) | 29B(2)
29C(1) | (2) | 29C(2)
29C(2) | Sixth | Sch6
29D(2) | (1) | 29D(1)
29D(2)(c)(i) | 29C | 29C
29D(3) | (1) | 29D(1)
29D(4) | (3) | 29D(3)
29D(4) | (2)(a) | 29D(2)(a)
29D(4) | (b) | 29D(2)(b)
29D(4) | (c) | 29D(2)(c)
29D(5) | (1) | 29D(1)
29D(5) | 29C(1) | 29C(1)
29E(2) | (1) | 29E(1)
29E(2)(b) | 29C | 29C
29E(3) | (1) | 29E(1)
29E(4) | (3) | 29E(3)
29E(4) | (2)(a) | 29E(2)(a)
29E(4) | (b) | 29E(2)(b)
29E(5) | (1) | 29E(1)
29E(5) | 29C(2) | 29C(2)
30(2) | (1) | 30(1)
30(3)(a) | 4 | 4
31(1) | 35 | 35
32(3) | 10A | 10A
34(2) | (1) | 34(1)
36(1) | 32(1) | 32(1)
36(1) | Seventh | Sch7
36(2) | 40(1) | 40(1)
36(3)(b) | (a) | 36(3)(a)
37(1)(b) | 1 | Sch8:1
37(1)(b) | Eighth | Sch8
37(2) | (1) | 37(1)
38(2) | (1) | 38(1)
40(2) | (1) | 40(1)
40(3) | (1) | 40(1)
40(4) | (1) | 40(1)
40(5) | (3) | 40(3)
40(5) | (4) | 40(4)
40(5) | 32(1) | 32(1)
41(4) | (5) | 41(5)
43(3) | (2) | 43(2)
46 | Ninth | Sch9
47(2) | (1) | 47(1)
47(3) | (1) | 47(1)
47(3) | (2) | 47(2)
47(4)(a) | (1) | 47(1)
47(4)(b) | (1) | 47(1)
47(4)(b)(i) | 29E(1) | 29E(1)
47(4)(b)(ii) | 29D(1) | 29D(1)
48(2)(a) | 4 | 4
49(1) | 53 | 53
49(1) | 60D | 60D
50(3) | 10A | 10A
52(2) | (1) | 52(1)
54(1) | 50(1) | 50(1)
54(1) | Seventh | Sch7
54(2) | 58(1) | 58(1)
54(3)(b) | (a) | 54(3)(a)
55(1)(b) | 2 | Sch8:2
55(1)(b) | Eighth | Sch8
55(2) | (1) | 55(1)
56(2) | (1) | 56(1)
58(2) | (1) | 58(1)
58(3) | (1) | 58(1)
58(4) | (1) | 58(1)
58(5) | (3) | 58(3)
58(5) | (4) | 58(4)
58(5) | 50(1) | 50(1)
59(4) | (5) | 59(5)
60A(3) | (2) | 60A(2)
60E(1) | 50(1) | 50(1)
65A(2) | 79(2) | 79(2)
65A(2) | (1) | 65A(1)
68(3) | (2) | 68(2)
69 | Second | Sch2
72(2) | (1) | 72(1)
73A(1)(a) | 73B | 73B
73A(1)(b) | 73C | 73C
73A(1)(c) | 73D | 73D
73A(4)(a) | 73B | 73B
73A(4)(b) | 73C | 73C
73A(4)(c) | 73D | 73D
73A(7)(b) | (1)(a) | 73A(1)(a)
73A(7)(b) | (b) | 73A(1)(b)
73A(7)(b) | (c) | 73A(1)(c)
73A(7)(b) | (2) | 73A(2)
73A(7)(b) | (3) | 73A(3)
73A(8)(b) | (4)(a) | 73A(4)(a)
73A(8)(b) | (b) | 73A(4)(b)
73A(8)(b) | (c) | 73A(4)(c)
73A(8)(b) | (5) | 73A(5)
73A(8)(b) | (6) | 73A(6)
73A(9) | (1)(a) | 73A(1)(a)
73A(9) | (b) | 73A(1)(b)
73A(9) | (c) | 73A(1)(c)
73A(9) | (2) | 73A(2)
73A(9) | (3) | 73A(3)
73A(9) | (4)(a) | 73A(4)(a)
73A(9) | (b) | 73A(4)(b)
73A(9) | (c) | 73A(4)(c)
73A(9) | (5) | 73A(5)
73A(9) | (6) | 73A(6)
73A(9) | 29C | 29C
73A(9A) | (1)(a) | 73A(1)(a)
73A(9A) | (b) | 73A(1)(b)
73A(9A) | (c) | 73A(1)(c)
73A(9A) | (2) | 73A(2)
73A(9A) | (3) | 73A(3)
73A(10) | 73B | 73B
73A(10) | 73C | 73C
73B(3) | (2) | 73B(2)
73B(3) | (2) | 73B(2)
73B(5) | (2) | 73B(2)
73B(5) | 29C | 29C
73B(6) | (2) | 73B(2)
73C(3) | (2) | 73C(2)
73C(3) | (2) | 73C(2)
73C(6) | (2) | 73C(2)
73C(6) | 29C | 29C
73C(7) | (2) | 73C(2)
73D(3) | (2) | 73D(2)
73D(3) | (2) | 73D(2)
73D(6) | (2) | 73D(2)
73D(6) | 29C | 29C
73D(7) | (2) | 73D(2)
74(2) | (1) | 74(1)
74(2A) | (1) | 74(1)
74(2A) | 29C | 29C
74(3) | (1) | 74(1)
74(4) | (1) | 74(1)
75(2) | (1) | 75(1)
78(4) | (3) | 78(3)
80(1) | (3) | 80(3)
80(2) | (1) | 80(1)
80(2)(ea) | 40(1) | 40(1)
80(2)(ea) | 58(1) | 58(1)
80(2A) | (1) | 80(1)
80(2A)(b) | 18D(1) | 18D(1)
80(2A)(c) | 18D(2) | 18D(2)
80(2A)(d) | 18J | 18J
80(2A)(d) | 18J(3)(b) | 18J(3)(b)
80(2A)(e) | 18K | 18K
80(2A)(f) | 18L | 18L
80(2A)(f) | 18L(1) | 18L(1)
80(2A)(g) | 18M | 18M
80(2A)(i) | 1 | Sch4:1
80(2A)(i) | Fourth | Sch4
80(2A)(k) | (j) | 80(2A)(j)
82(3) | (1) | 82(1)
82(3) | (2) | 82(2)
83(1) | Third | Sch3
83(1) | Fourth | Sch4
83(1) | Fifth | Sch5
83(1) | Sixth | Sch6
83(1) | Seventh | Sch7
83(1) | Eighth | Sch8
83(1) | Ninth | Sch9
83(1A) | (1) | 83(1)
83(1A) | Seventh | Sch7
83(1A) | Eighth | Sch8
83(2) | (1) | 83(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Family Justice Act 2014. -/
noncomputable def toFamilyJusticeAct : Tree Ref := refs% "
Sch4:2 | 23 | 23
Sch5:4(1) | 23 | 23
Sch5:4(2) | 23 | 23
2 | 4 | 4
2 | 46(1) | 46(1)
73(7) | 39 | 39"

theorem toFamilyJusticeAct_checked : Checked provisions FamilyJusticeAct.provisions toFamilyJusticeAct .nil :=
  checked FamilyJusticeAct.sorted (by decide +kernel)

/-- To Protection from Online Falsehoods and Manipulation Act 2019. -/
noncomputable def toProtectionFromOnlineFalsehoodsAndManipulationAct : Tree Ref := refs% "
Sch5:3(m) | 17 | 17
Sch5:3(m) | 29 | 29
Sch5:3(m) | 35 | 35
Sch5:3(m) | 44 | 44
Sch6:1(i)(viii) | 17(8) | 17(8)
Sch6:1(i)(viii) | 29(9) | 29(9)
Sch6:1(i)(viii) | 35(7) | 35(7)
Sch6:1(i)(viii) | 44(9) | 44(9)"

theorem toProtectionFromOnlineFalsehoodsAndManipulationAct_checked : Checked provisions ProtectionFromOnlineFalsehoodsAndManipulationAct.provisions toProtectionFromOnlineFalsehoodsAndManipulationAct .nil :=
  checked ProtectionFromOnlineFalsehoodsAndManipulationAct.sorted (by decide +kernel)

/-- To Presidential Elections Act 1991. -/
noncomputable def toPresidentialElectionsAct : Tree Ref := refs% "
Sch6:1(h) | 47(8) | 47(8)"

theorem toPresidentialElectionsAct_checked : Checked provisions PresidentialElectionsAct.provisions toPresidentialElectionsAct .nil :=
  checked PresidentialElectionsAct.sorted (by decide +kernel)

/-- To Administration of Justice (Protection) Act 2016. -/
noncomputable def toAdministrationOfJusticeProtectionAct : Tree Ref := refs% "
Sch6:1(i)(i) | 32(1) | 32(1)"

theorem toAdministrationOfJusticeProtectionAct_checked : Checked provisions AdministrationOfJusticeProtectionAct.provisions toAdministrationOfJusticeProtectionAct .nil :=
  checked AdministrationOfJusticeProtectionAct.sorted (by decide +kernel)

/-- To Arbitration Act 2001. -/
noncomputable def toArbitrationAct : Tree Ref := refs% "
Sch6:1(i)(ii) | 21A(1) | 21A(1)
Sch6:1(i)(ii) | 45(7) | 45(7)
Sch6:1(i)(ii) | 49(11) | 49(11)"

theorem toArbitrationAct_checked : Checked provisions ArbitrationAct.provisions toArbitrationAct .nil :=
  checked ArbitrationAct.sorted (by decide +kernel)

/-- To Competition Act 2004. -/
noncomputable def toCompetitionAct : Tree Ref := refs% "
Sch6:1(i)(iii) | 74(4) | 74(4)"

theorem toCompetitionAct_checked : Checked provisions CompetitionAct.provisions toCompetitionAct .nil :=
  checked CompetitionAct.sorted (by decide +kernel)

/-- To International Arbitration Act 1994. -/
noncomputable def toInternationalArbitrationAct : Tree Ref := refs% "
Sch6:1(i)(iv) | 10(4) | 10(4)"

theorem toInternationalArbitrationAct_checked : Checked provisions InternationalArbitrationAct.provisions toInternationalArbitrationAct .nil :=
  checked InternationalArbitrationAct.sorted (by decide +kernel)

/-- To Maintenance of Parents Act 1995. -/
noncomputable def toMaintenanceOfParentsAct : Tree Ref := refs% "
Sch6:1(i)(v) | 18(5) | 18(5)"

theorem toMaintenanceOfParentsAct_checked : Checked provisions MaintenanceOfParentsAct.provisions toMaintenanceOfParentsAct .nil :=
  checked MaintenanceOfParentsAct.sorted (by decide +kernel)

/-- To Patents Act 1994. -/
noncomputable def toPatentsAct : Tree Ref := refs% "
Sch6:1(i)(vi) | 90(3) | 90(3)"

theorem toPatentsAct_checked : Checked provisions PatentsAct.provisions toPatentsAct .nil :=
  checked PatentsAct.sorted (by decide +kernel)

/-- To Personal Data Protection Act 2012. -/
noncomputable def toPersonalDataProtectionAct : Tree Ref := refs% "
Sch6:1(i)(vii) | 48R(4) | 48R(4)"

theorem toPersonalDataProtectionAct_checked : Checked provisions PersonalDataProtectionAct.provisions toPersonalDataProtectionAct .nil :=
  checked PersonalDataProtectionAct.sorted (by decide +kernel)

/-- To Legal Profession Act 1966. -/
noncomputable def toLegalProfessionAct : Tree Ref := refs% "
Sch7:2(f) | 15 | 15
Sch7:4(f) | 15 | 15
18M | 4B | Part4B
61(2) | 2 | 2"

theorem toLegalProfessionAct_checked : Checked provisions LegalProfessionAct.provisions toLegalProfessionAct .nil :=
  checked LegalProfessionAct.sorted (by decide +kernel)

/-- To Broadcasting Act 1994. -/
noncomputable def toBroadcastingAct : Tree Ref := refs% "
8(7) | 2(1) | 2(1)"

theorem toBroadcastingAct_checked : Checked provisions BroadcastingAct.provisions toBroadcastingAct .nil :=
  checked BroadcastingAct.sorted (by decide +kernel)

/-- To Newspaper and Printing Presses Act 1974. -/
noncomputable def toNewspaperAndPrintingPressesAct : Tree Ref := refs% "
8(7) | 2(1) | 2(1)"

theorem toNewspaperAndPrintingPressesAct_checked : Checked provisions NewspaperAndPrintingPressesAct.provisions toNewspaperAndPrintingPressesAct .nil :=
  checked NewspaperAndPrintingPressesAct.sorted (by decide +kernel)

/-- To Evidence Act 1893. -/
noncomputable def toEvidenceAct : Tree Ref := refs% "
8A(2) | 62A | 62A"

theorem toEvidenceAct_checked : Checked provisions EvidenceAct.provisions toEvidenceAct .nil :=
  checked EvidenceAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
8A(2) | 281 | 281
10(5)(c) | 395 | 395
10(5)(d) | 400 | 400
60D(b) | 1A | Part20Div1A
60D(b) | 20 | Part20
60D(c) | 1B | Part20Div1B
60D(c) | 20 | Part20
60D(d) | 395 | 395
60D(d) | 396 | 396
60D(e) | 397 | 397
60D(f) | 5 | Part20Div5
60D(f) | 20 | Part20
60E(1) | 394H | 394H
60E(2)(b) | 1A | Part20Div1A
60E(2)(b) | 20 | Part20
60E(2)(c) | 395 | 395
60E(2)(d) | 397 | 397"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Administration of Muslim Law Act 1966. -/
noncomputable def toAdministrationOfMuslimLawAct : Tree Ref := refs% "
17A(1) | 35(2)(a) | 35(2)(a)
17A(1) | (b) | 35(2)(b)
17A(1) | (c) | 35(2)(c)
17A(2) | 35(2)(d) | 35(2)(d)
17A(2) | (e) | 35(2)(e)
17A(2) | 51 | 51
17A(2) | 52(3)(c) | 52(3)(c)
17A(2) | (d) | 52(3)(d)
17A(3)(a) | 102 | 102
17A(3)(b) | 102 | 102
17A(3A) | 102 | 102
17A(5) | 35A(7) | 35A(7)
17A(6) | 35A(7) | 35A(7)
17A(9) | 35A(4) | 35A(4)
17A(9) | 35A(4) | 35A(4)"

theorem toAdministrationOfMuslimLawAct_checked : Checked provisions AdministrationOfMuslimLawAct.provisions toAdministrationOfMuslimLawAct .nil :=
  checked AdministrationOfMuslimLawAct.sorted (by decide +kernel)

/-- To Women’s Charter 1961. -/
noncomputable def toWomensCharter : Tree Ref := refs% "
17A(8) | 3(2) | 3(2)
17A(8) | 112 | 112"

theorem toWomensCharter_checked : Checked provisions WomensCharter.provisions toWomensCharter .nil :=
  checked WomensCharter.sorted (by decide +kernel)

/-- To Land Acquisition Act 1966. -/
noncomputable def toLandAcquisitionAct : Tree Ref := refs% "
29D(1)(b) | 39A | 39A
29D(1)(b) | 29(2) | 29(2)
29D(1)(b) | 38(2) | 38(2)
29E(1)(b) | 29(2) | 29(2)
29E(1)(b) | 38(2) | 38(2)"

theorem toLandAcquisitionAct_checked : Checked provisions LandAcquisitionAct.provisions toLandAcquisitionAct .nil :=
  checked LandAcquisitionAct.sorted (by decide +kernel)

/-- To State Courts Act 1970. -/
noncomputable def toStateCourtsAct : Tree Ref := refs% "
73(7) | 62 | 62"

theorem toStateCourtsAct_checked : Checked provisions StateCourtsAct.provisions toStateCourtsAct .nil :=
  checked StateCourtsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch6:1(i)(vii) | 35(4) | earlierVersion
17(2) | 2(1) | treaty"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨903, 369, 0, 2, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toFamilyJusticeAct.size + toProtectionFromOnlineFalsehoodsAndManipulationAct.size + toPresidentialElectionsAct.size + toAdministrationOfJusticeProtectionAct.size + toArbitrationAct.size + toCompetitionAct.size + toInternationalArbitrationAct.size + toMaintenanceOfParentsAct.size + toPatentsAct.size + toPersonalDataProtectionAct.size + toLegalProfessionAct.size + toBroadcastingAct.size + toNewspaperAndPrintingPressesAct.size + toEvidenceAct.size + toCriminalProcedureCode.size + toAdministrationOfMuslimLawAct.size + toWomensCharter.size + toLandAcquisitionAct.size + toStateCourtsAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toFamilyJusticeAct_checked
#print axioms toProtectionFromOnlineFalsehoodsAndManipulationAct_checked
#print axioms toPresidentialElectionsAct_checked
#print axioms toAdministrationOfJusticeProtectionAct_checked
#print axioms toArbitrationAct_checked
#print axioms toCompetitionAct_checked
#print axioms toInternationalArbitrationAct_checked
#print axioms toMaintenanceOfParentsAct_checked
#print axioms toPatentsAct_checked
#print axioms toPersonalDataProtectionAct_checked
#print axioms toLegalProfessionAct_checked
#print axioms toBroadcastingAct_checked
#print axioms toNewspaperAndPrintingPressesAct_checked
#print axioms toEvidenceAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toAdministrationOfMuslimLawAct_checked
#print axioms toWomensCharter_checked
#print axioms toLandAcquisitionAct_checked
#print axioms toStateCourtsAct_checked

end Law.SupremeCourtOfJudicatureAct
