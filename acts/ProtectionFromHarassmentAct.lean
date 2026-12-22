import Law
import Tables.ProtectionFromHarassmentAct
import Tables.PenalCode
import Tables.EvidenceAct
import Tables.VulnerableAdultsAct
import Tables.CriminalProcedureCode
import Tables.NewspaperAndPrintingPressesAct
import Tables.TelecommunicationsAct
import Tables.FamilyJusticeAct
import Tables.StateCourtsAct
import Tables.SupremeCourtOfJudicatureAct
/-! Protection from Harassment Act 2014. 2020 Revised Edition. 415 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ProtectionFromHarassmentAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 12(2A)(a) | 12(2A)(a)
Sch | 13(1A)(a) | 13(1A)(a)
Sch | 18A | 18A
2(1) | 15B | 15B
2(1) | 12 | 12
2(1) | 13 | 13
2(1) | 2 | Part3Div2
2(1) | 3 | Part3
2(1) | 15C | 15C
2(1) | 15E | 15E
2(1)(c) | 16AA | 16AA
2(1)(c) | 16B | 16B
2(1)(c) | 16A | 16A
2(1)(e) | 3 | Part3
2(1)(e) | 3 | Part3
2(1)(e) | 16E(1)(a) | 16E(1)(a)
2(1)(e) | 16E(1)(b) | 16E(1)(b)
2(1)(e) | 15A | 15A
2(1)(e) | 15D | 15D
2(1)(e) | 16BA | 16BA
3(2) | (1) | 3(1)
3(2) | 8 | 8
3(3) | (2) | 3(2)
3(3)(c) | 3(2) | 3(2)
4(2) | (1) | 4(1)
4(2) | 8 | 8
4(3) | (2) | 4(2)
5(1) | (1A) | 5(1A)
5(1) | (1A) | 5(1A)
5(1)(b)(i) | (a)(i) | 5(1)(a)(i)
5(1)(b)(ii) | (a)(ii) | 5(1)(a)(ii)
5(2) | (1) | 5(1)
5(2) | (1A) | 5(1A)
5(2) | 8 | 8
5(3) | (2) | 5(2)
5(3)(a) | (1)(b) | 5(1)(b)
5(3)(b) | 5(1A)(a)(i) | 5(1A)(a)(i)
5(3)(b) | 5(1A)(b)(i) | 5(1A)(b)(i)
6(1)(b) | (1A) | 6(1A)
6(1A) | 3(1)(c) | 3(1)(c)
6(1A) | 3(1)(c) | 3(1)(c)
6(3) | 8 | 8
6(3) | (1) | 6(1)
6(3) | (1A) | 6(1A)
6(4)(a) | (1) | 6(1)
6(4)(b) | (1) | 6(1)
6(4)(b) | (1A) | 6(1A)
6(5) | (6) | 6(6)
6(6) | (5) | 6(5)
6(7) | (6) | 6(6)
7(2) | (7) | 7(7)
7(4) | (2)(c) | 7(2)(c)
7(6) | (1) | 7(1)
7(6) | 8 | 8
7(7) | (6) | 7(6)
7(8) | (d) | 7(7)(d)
7(8) | (7) | 7(7)
7(9) | (8) | 7(8)
8(1) | 3 | 3
8(1) | 4 | 4
8(1) | 5 | 5
8(1) | 6 | 6
8(1) | 7 | 7
8(1)(a) | 3 | 3
8(1)(b) | 4 | 4
8(1)(c) | 5 | 5
8(1)(d) | 6 | 6
8(1)(e) | 7 | 7
8(2) | 10 | 10
8(2) | 10 | 10
8A(1) | 8 | 8
8A(1)(a) | 3 | 3
8A(1)(a) | 4 | 4
8A(1)(a) | 5 | 5
8A(1)(a) | 7 | 7
8A(1)(b) | 10 | 10
8A(1)(b) | 3 | 3
8A(1)(b) | 4 | 4
8A(1)(b) | 5 | 5
8A(1)(b) | 7 | 7
8B(1)(a) | 3 | 3
8B(1)(a) | 4 | 4
8B(1)(a) | 5 | 5
8B(1)(a) | 7 | 7
8B(1)(b) | 10 | 10
8B(1)(b) | 3 | 3
8B(1)(b) | 4 | 4
8B(1)(b) | 5 | 5
8B(1)(b) | 8 | 8
8B(2) | 3 | 3
8B(2) | 4 | 4
8B(2) | 5 | 5
8B(2) | 7 | 7
8B(2) | 10 | 10
8B(4) | (2) | 8B(2)
8B(5) | (4) | 8B(4)
8C | 8A | 8A
8C | 8B | 8B
9 | 3 | 3
9 | 4 | 4
9 | 5 | 5
9 | 6 | 6
9 | 7 | 7
9 | 10 | 10
10(1)(a) | 12(2) | 12(2)
10(1)(a) | (2E) | 12(2E)
10(1)(b) | 13(1) | 13(1)
10(1)(b) | (1B) | 13(1B)
10(1)(b) | 12(2B)(c) | 12(2B)(c)
10(1)(b) | 12(3) | 12(3)
10(1A) | (1) | 10(1)
10(2) | (3) | 10(3)
10(2) | (1) | 10(1)
10(3) | (1) | 10(1)
10(4) | (1) | 10(1)
10(4) | 2 | Part2
11(1) | 3 | 3
11(1) | 4 | 4
11(1) | 5 | 5
11(1) | 7 | 7
12(1) | (9) | 12(9)
12(1) | 3 | 3
12(1) | 4 | 4
12(1) | 5 | 5
12(1) | 6 | 6
12(1) | 7 | 7
12(2) | 3 | 3
12(2) | 4 | 4
12(2) | 5 | 5
12(2) | 6 | 6
12(2) | 7 | 7
12(2)(a) | 3 | 3
12(2)(a) | 4 | 4
12(2)(a) | 5 | 5
12(2)(a) | 6 | 6
12(2)(a) | 7 | 7
12(2)(b) | 3 | 3
12(2)(b) | 4 | 4
12(2)(b) | 5 | 5
12(2)(b) | 6 | 6
12(2)(b) | 7 | 7
12(2A) | (2)(a) | 12(2)(a)
12(2A) | 3 | 3
12(2A) | 4 | 4
12(2A) | 5 | 5
12(2A) | 6 | 6
12(2A) | 7 | 7
12(2A)(a) | the Schedule | Sch
12(2B) | (2) | 12(2)
12(2B)(b) | 3 | 3
12(2B)(b) | 4 | 4
12(2B)(b) | 5 | 5
12(2B)(b) | 6 | 6
12(2B)(b) | (2)(b) | 12(2)(b)
12(2C) | (2B)(a) | 12(2B)(a)
12(2D) | (2C) | 12(2C)
12(3) | (2) | 12(2)
12(3) | (2E) | 12(2E)
12(3) | (2F) | 12(2F)
12(6) | (7) | 12(7)
12(9) | 13 | 13
12(9) | 3 | 3
12(10) | 13 | 13
12(10) | (2E) | 12(2E)
12(10)(d) | 4 | 4
13(1) | 12(2) | 12(2)
13(1)(a)(i) | 3 | 3
13(1)(a)(i) | 4 | 4
13(1)(a)(i) | 5 | 5
13(1)(a)(i) | 6 | 6
13(1)(a)(i) | 7 | 7
13(1)(a)(ii) | (i) | 13(1)(a)(i)
13(1)(a)(ii) | 3 | 3
13(1)(a)(ii) | 4 | 4
13(1)(a)(ii) | 5 | 5
13(1)(a)(ii) | 6 | 6
13(1)(a)(ii) | 7 | 7
13(1)(a)(iii) | (ii) | 13(1)(a)(ii)
13(1)(b) | 21(1) | 21(1)
13(1)(b) | 12(2) | 12(2)
13(1A) | (1)(a)(i) | 13(1)(a)(i)
13(1A) | 3 | 3
13(1A) | 4 | 4
13(1A) | 5 | 5
13(1A) | 6 | 6
13(1A) | 7 | 7
13(1A)(a) | 3 | 3
13(1A)(a) | 4 | 4
13(1A)(a) | 5 | 5
13(1A)(a) | 6 | 6
13(1A)(a) | 7 | 7
13(1A)(a) | the Schedule | Sch
13(1B) | 12(2E) | 12(2E)
13(1B) | 12(2E) | 12(2E)
13(1C) | 12(2F) | 12(2F)
13(1C) | 12(2F) | 12(2F)
13(1C)(a)(ii) | 12(2F) | 12(2F)
13(2) | (1) | 13(1)
13(2) | (1B) | 13(1B)
13(2) | (1C) | 13(1C)
13(3)(a) | (1) | 13(1)
13(3B) | (3A) | 13(3A)
13(3B) | (2A) | 13(2A)
13(4) | 12(4) | 12(4)
13A(1) | 13 | 13
13A(1)(a) | 3 | 3
13A(1)(a) | 4 | 4
13A(1)(a) | 5 | 5
13A(1)(a) | 6 | 6
13A(1)(a) | 7 | 7
13A(2) | (1) | 13A(1)
13A(2) | 3 | Part3
13A(2) | 13 | 13
13A(3)(a) | 3 | 3
13A(3)(a) | 4 | 4
13A(3)(a) | 5 | 5
13A(3)(a) | 6 | 6
13A(3)(a) | 7 | 7
13A(4) | (1)(a) | 13A(1)(a)
13B(1) | 12(2) | 12(2)
13B(4) | (3)(a) | 13B(3)(a)
13B(4)(b) | 20 | 20
13B(9) | (8)(a) | 13B(8)(a)
13B(9) | (b) | 13B(8)(b)
13B(9) | (c) | 13B(8)(c)
13B(12) | (11) | 13B(11)
13B(13) | (8)(a) | 13B(8)(a)
13B(13) | (b) | 13B(8)(b)
13B(13) | (c) | 13B(8)(c)
13B(15) | (2) | 13B(2)
13B(17)(a) | (21) | 13B(21)
13B(17)(c) | (18) | 13B(18)
13B(18) | (21) | 13B(21)
13B(19) | (18) | 13B(18)
13B(20) | (18)(a) | 13B(18)(a)
13B(23) | (21) | 13B(21)
13B(23) | (6) | 13B(6)
13B(23) | (7) | 13B(7)
13B(24) | (4)(a) | 13B(4)(a)
14(2) | (1) | 14(1)
15(2) | (1) | 15(1)
15(3) | (1) | 15(1)
15(4) | (1) | 15(1)
15(5) | (1) | 15(1)
15(6) | (1) | 15(1)
15(6)(a) | (5) | 15(5)
15(6)(b) | (5) | 15(5)
15C(2)(b) | (a) | 15C(2)(a)
15D(2)(b) | (a) | 15D(2)(a)
16(1) | 16A | 16A
16(1) | 16AA | 16AA
16(1) | 16B | 16B
16(1) | 16BA | 16BA
16(1) | (a) | 16(1)(a)
16(1) | (b) | 16(1)(b)
16(1) | (c) | 16(1)(c)
16(1) | (d) | 16(1)(d)
16(2) | 16A | 16A
16(2) | 16B | 16B
16(7) | (6) | 16(6)
16A(2) | 15A(2) | 15A(2)
16A(2) | (3) | 15A(3)
16A(2) | (4) | 15A(4)
16AA(2) | 15C(2) | 15C(2)
16AA(2) | (3) | 15C(3)
16B(4) | 15B(2) | 15B(2)
16B(4) | (5) | 15B(5)
16BA(2)(b) | (a) | 16BA(2)(a)
16BB(2) | (3) | 16BB(3)
16BB(3) | (1) | 16BB(1)
16BB(3) | 20 | 20
16CB | 19 | 19
16CB | 19A | 19A
16D(2)(b) | 1 | Part3Div1
16D(3) | (2) | 16D(2)
16D(3) | 12(2) | 12(2)
16D(3) | 13(1) | 13(1)
16D(3) | 12(2) | 12(2)
16D(4) | 10(3) | 10(3)
16E(2) | (1)(b) | 16E(1)(b)
16H | 20 | 20
16I(1) | (2) | 16I(2)
16I(1) | 3 | Part3
16I(2) | (1) | 16I(1)
16I(2)(a) | 11 | 11
16I(2)(b) | 3 | Part3
16I(2)(c) | 3 | Part3
16I(2)(c) | 3 | Part3
16I(2)(c) | 11 | 11
16I(3) | (2) | 16I(2)
16I(3) | 3 | Part3
16I(3) | 3 | Part3
16I(4) | 3 | Part3
16I(4)(a) | 3 | Part3
16I(4)(b) | 3 | Part3
16J(1) | 3 | Part3
16J(2) | 3 | Part3
16J(3) | 3 | Part3
16J(3)(a) | 11 | 11
16J(3)(b) | 3 | Part3
16J(3)(c) | 3 | Part3
16J(3)(c) | 11 | 11
16J(4) | 3 | Part3
16J(6)(b) | 3 | Part3
16J(7) | 3 | Part3
17(1) | (2) | 17(2)
17(1) | (6) | 17(6)
17(1)(a) | 3 | 3
17(1)(a) | 4 | 4
17(1)(a) | 5 | 5
17(1)(a) | 6 | 6
17(1)(a) | 7 | 7
17(1)(b) | 12 | 12
17(1)(b) | 13 | 13
17(1)(b) | 3 | 3
17(1)(b) | 4 | 4
17(1)(b) | 5 | 5
17(1)(b) | 6 | 6
17(1)(b) | 7 | 7
17(2) | 3 | 3
17(2) | 4 | 4
17(2) | 5 | 5
17(2) | 6 | 6
17(3) | 3 | 3
17(3)(b) | (a) | 17(3)(a)
17(4) | 4 | 4
17(4) | 5 | 5
17(4) | 6 | 6
17(4)(b) | (a) | 17(4)(a)
17(5) | 7 | 7
17(6) | 7 | 7
17(6)(b) | (a) | 17(6)(a)
17(7) | (8) | 17(8)
17(7) | (9) | 17(9)
17(7) | 10 | 10
17(9)(a)(ii) | (i) | 17(9)(a)(i)
17(9)(b)(ii) | (i) | 17(9)(b)(i)
17(10) | (8) | 17(8)
17(10) | (9) | 17(9)
17(10)(a) | 10 | 10
17(10)(a) | 3 | 3
17(10)(a) | 4 | 4
17(10)(a) | 5 | 5
17(10)(a) | 6 | 6
17(10)(a) | 7 | 7
17(10)(b) | 10 | 10
17(10)(b) | 10 | 10
18(2) | 10(1) | 10(1)
18(2) | 20 | 20
18A | the Schedule | Sch
19(2) | (1) | 19(1)
19(2)(d) | 12 | 12
19(2)(d) | 13 | 13
19(2)(d) | 2 | Part3Div2
19(2)(d) | 3 | Part3
19(2)(e)(i) | 3 | 3
19(2)(e)(i) | 4 | 4
19(2)(e)(i) | 5 | 5
19(2)(e)(i) | 6 | 6
19(2)(e)(i) | 7 | 7
19(2)(e)(ii) | 2 | Part3Div2
19(2)(e)(ii) | 3 | Part3
19(2A) | (1) | 19(1)
19(2A) | (2) | 19(2)
20(1)(a) | 19 | 19
20(1)(b) | (2) | 20(2)
20(2) | 13B | 13B
20A | 13A | 13A
20A | 18A | 18A
20A | 19 | 19
20A | 19A | 19A
20A | 20 | 20
21(1) | (2) | 21(2)
21(1)(a) | 12(2) | 12(2)
21(1)(a) | 12(2B)(b) | 12(2B)(b)
21(1)(a) | 13(1) | 13(1)
21(1)(b) | 12(2E) | 12(2E)
21(1)(b) | 13(1B) | 13(1B)
21(1)(ba) | 12(2F) | 12(2F)
21(1)(ba) | 13(1C) | 13(1C)
21(1)(c) | 2 | Part3Div2
21(1)(c) | 3 | Part3
21(2) | (1) | 21(1)
21(3) | (2) | 21(2)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
16CB | 19A | 19A | not started
20A | 19A | 19A | not started"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
Sch | 323 | 323
Sch | 324 | 324
Sch | 325 | 325
Sch | 326 | 326
Sch | 327 | 327
Sch | 329 | 329
Sch | 330 | 330
Sch | 331 | 331
Sch | 332 | 332
Sch | 333 | 333
12(2A)(b) | 321 | 321
13(1A)(b) | 321 | 321"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Evidence Act 1893. -/
noncomputable def toEvidenceAct : Tree Ref := refs% "
2(1)(e) | 128A(6) | 128A(6)"

theorem toEvidenceAct_checked : Checked provisions EvidenceAct.provisions toEvidenceAct .nil :=
  checked EvidenceAct.sorted (by decide +kernel)

/-- To Vulnerable Adults Act 2018. -/
noncomputable def toVulnerableAdultsAct : Tree Ref := refs% "
8A(3) | 2(1) | 2(1)
8A(3)(c) | 2(1) | 2(1)
8A(3)(c) | 2(1) | 2(1)"

theorem toVulnerableAdultsAct_checked : Checked provisions VulnerableAdultsAct.provisions toVulnerableAdultsAct .nil :=
  checked VulnerableAdultsAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
9 | 17 | Part17
9 | 337(1)(h) | 337(1)(h)
13B(25) | 339 | 339"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Newspaper and Printing Presses Act 1974. -/
noncomputable def toNewspaperAndPrintingPressesAct : Tree Ref := refs% "
15E(2)(a) | 21 | 21"

theorem toNewspaperAndPrintingPressesAct_checked : Checked provisions NewspaperAndPrintingPressesAct.provisions toNewspaperAndPrintingPressesAct .nil :=
  checked NewspaperAndPrintingPressesAct.sorted (by decide +kernel)

/-- To Telecommunications Act 1999. -/
noncomputable def toTelecommunicationsAct : Tree Ref := refs% "
15E(2)(c) | 5 | 5"

theorem toTelecommunicationsAct_checked : Checked provisions TelecommunicationsAct.provisions toTelecommunicationsAct .nil :=
  checked TelecommunicationsAct.sorted (by decide +kernel)

/-- To Family Justice Act 2014. -/
noncomputable def toFamilyJusticeAct : Tree Ref := refs% "
16J(6)(a) | 2(1) | 2(1)"

theorem toFamilyJusticeAct_checked : Checked provisions FamilyJusticeAct.provisions toFamilyJusticeAct .nil :=
  checked FamilyJusticeAct.sorted (by decide +kernel)

/-- To State Courts Act 1970. -/
noncomputable def toStateCourtsAct : Tree Ref := refs% "
16J(7) | 54A | 54A
16J(7) | 54D | 54D
16J(8) | 54B | 54B
16J(8) | 54C | 54C"

theorem toStateCourtsAct_checked : Checked provisions StateCourtsAct.provisions toStateCourtsAct .nil :=
  checked StateCourtsAct.sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
19(1) | 80(3) | 80(3)"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
8(1) | 13A | earlierVersion
8(1) | 13B | earlierVersion
8(1) | 13C | earlierVersion
8(1) | 13D | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨636, 411, 2, 4, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPenalCode.size + toEvidenceAct.size + toVulnerableAdultsAct.size + toCriminalProcedureCode.size + toNewspaperAndPrintingPressesAct.size + toTelecommunicationsAct.size + toFamilyJusticeAct.size + toStateCourtsAct.size + toSupremeCourtOfJudicatureAct.size, ownMissing.size, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPenalCode_checked
#print axioms toEvidenceAct_checked
#print axioms toVulnerableAdultsAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toNewspaperAndPrintingPressesAct_checked
#print axioms toTelecommunicationsAct_checked
#print axioms toFamilyJusticeAct_checked
#print axioms toStateCourtsAct_checked
#print axioms toSupremeCourtOfJudicatureAct_checked

end Law.ProtectionFromHarassmentAct
