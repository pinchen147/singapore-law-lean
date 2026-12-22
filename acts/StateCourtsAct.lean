import Law
import Tables.StateCourtsAct
import Tables.SupremeCourtOfJudicatureAct
import Tables.CoronersAct
import Tables.BroadcastingAct
import Tables.NewspaperAndPrintingPressesAct
import Tables.EvidenceAct
import Tables.CriminalProcedureCode
import Tables.LegalProfessionAct
import Tables.PropertyTaxAct
import Tables.CivilLawAct
import Tables.FamilyJusticeAct
/-! State Courts Act 1970. 2020 Revised Edition. 92 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.StateCourtsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 17(1) | 17(1)
2 | 30 | 30
2 | 52(3) | 52(3)
6A(1) | (2) | 6A(2)
6A(2) | (1) | 6A(1)
6A(2) | 61 | 61
7(4) | (2A) | 7(2A)
7(4) | (3) | 7(3)
7(6) | (2) | 7(2)
8(1) | 7 | 7
8(2) | (1) | 8(1)
9(1) | 8A | 8A
9(3A) | (3) | 9(3)
10(3) | (2) | 10(2)
15A(2) | 68(2) | 68(2)
15A(2) | (1) | 15A(1)
17(1) | the Schedule | Sch
17(2) | (1) | 17(1)
19(2) | (3) | 19(3)
19(2) | (4) | 19(4)
19(3) | (2) | 19(2)
19(4) | 22 | 22
19(4) | 23 | 23
19(4) | (2) | 19(2)
19(6) | (2) | 19(2)
22(1)(b) | 19(2) | 19(2)
22(1)(b) | 19(2) | 19(2)
23 | 19(2) | 19(2)
25 | 19 | 19
25 | 19(2) | 19(2)
26 | 19 | 19
26 | 19(2) | 19(2)
29(1) | 19 | 19
29(1) | 19(2) | 19(2)
31(2) | (1) | 31(1)
33(2) | (3) | 33(3)
39(1) | (3) | 39(3)
39(1) | (4) | 39(4)
39(2) | (1)(a) | 39(1)(a)
39(2) | (b) | 39(1)(b)
41(2) | (1) | 41(1)
44 | 43(3) | 43(3)
50(1) | (2) | 50(2)
50(1)(b) | (a) | 50(1)(a)
51(1) | (2) | 51(2)
51(1)(b) | (a) | 51(1)(a)
52(1) | (1A) | 52(1A)
52(1A) | (1) | 52(1)
52(1B) | (1) | 52(1)
52(1B)(b) | (a) | 52(1B)(a)
52(1B)(d)(i) | 43 | 43
52(2) | (1) | 52(1)
52(2) | (1B) | 52(1B)
54A(2) | (1) | 54A(1)
54B(2) | (1) | 54B(1)
54C(2) | (3) | 54C(3)
54C(3) | (2) | 54C(2)
54D(2) | (3) | 54D(3)
54D(3) | (2) | 54D(2)
54E(2) | (1) | 54E(1)
54E(3) | (2)(c) | 54E(2)(c)
54E(4) | (1) | 54E(1)
54F(2) | (1) | 54F(1)
54F(3) | (2)(c) | 54F(2)(c)
54F(4) | (1) | 54F(1)
54G(2)(a) | 39 | 39
54G(2)(b) | 39(4) | 39(4)
57(2) | (1) | 57(1)
64(2) | (1) | 64(1)
67(4) | (3) | 67(3)
69(3) | (1) | 69(1)
69(3) | (2) | 69(2)
70(3) | (1) | 70(1)
70(3) | (2) | 70(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
2 | 68 | 68
19(3) | 28A | 28A
19(3) | (1) | 28A(1)
62(7) | 73 | 73
69(1) | 80(3) | 80(3)"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

/-- To Coroners Act 2010. -/
noncomputable def toCoronersAct : Tree Ref := refs% "
2 | 2(1) | 2(1)"

theorem toCoronersAct_checked : Checked provisions CoronersAct.provisions toCoronersAct .nil :=
  checked CoronersAct.sorted (by decide +kernel)

/-- To Broadcasting Act 1994. -/
noncomputable def toBroadcastingAct : Tree Ref := refs% "
7(7) | 2(1) | 2(1)"

theorem toBroadcastingAct_checked : Checked provisions BroadcastingAct.provisions toBroadcastingAct .nil :=
  checked BroadcastingAct.sorted (by decide +kernel)

/-- To Newspaper and Printing Presses Act 1974. -/
noncomputable def toNewspaperAndPrintingPressesAct : Tree Ref := refs% "
7(7) | 2(1) | 2(1)"

theorem toNewspaperAndPrintingPressesAct_checked : Checked provisions NewspaperAndPrintingPressesAct.provisions toNewspaperAndPrintingPressesAct .nil :=
  checked NewspaperAndPrintingPressesAct.sorted (by decide +kernel)

/-- To Evidence Act 1893. -/
noncomputable def toEvidenceAct : Tree Ref := refs% "
8(2) | 62A | 62A"

theorem toEvidenceAct_checked : Checked provisions EvidenceAct.provisions toEvidenceAct .nil :=
  checked EvidenceAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
8(2) | 281 | 281"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Legal Profession Act 1966. -/
noncomputable def toLegalProfessionAct : Tree Ref := refs% "
9(3) | 2 | 2
9(3A)(a) | 2 | 2
10(2) | 2 | 2
10(3)(a) | 2 | 2
12(2) | 2 | 2"

theorem toLegalProfessionAct_checked : Checked provisions LegalProfessionAct.provisions toLegalProfessionAct .nil :=
  checked LegalProfessionAct.sorted (by decide +kernel)

/-- To Property Tax Act 1960. -/
noncomputable def toPropertyTaxAct : Tree Ref := refs% "
25(a) | 10 | 10"

theorem toPropertyTaxAct_checked : Checked provisions PropertyTaxAct.provisions toPropertyTaxAct .nil :=
  checked PropertyTaxAct.sorted (by decide +kernel)

/-- To Civil Law Act 1909. -/
noncomputable def toCivilLawAct : Tree Ref := refs% "
52(1B)(d)(ii) | 12 | 12"

theorem toCivilLawAct_checked : Checked provisions CivilLawAct.provisions toCivilLawAct .nil :=
  checked CivilLawAct.sorted (by decide +kernel)

/-- To Family Justice Act 2014. -/
noncomputable def toFamilyJusticeAct : Tree Ref := refs% "
62(7) | 39 | 39"

theorem toFamilyJusticeAct_checked : Checked provisions FamilyJusticeAct.provisions toFamilyJusticeAct .nil :=
  checked FamilyJusticeAct.sorted (by decide +kernel)

def counts : Counts := ⟨376, 92, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toSupremeCourtOfJudicatureAct.size + toCoronersAct.size + toBroadcastingAct.size + toNewspaperAndPrintingPressesAct.size + toEvidenceAct.size + toCriminalProcedureCode.size + toLegalProfessionAct.size + toPropertyTaxAct.size + toCivilLawAct.size + toFamilyJusticeAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toSupremeCourtOfJudicatureAct_checked
#print axioms toCoronersAct_checked
#print axioms toBroadcastingAct_checked
#print axioms toNewspaperAndPrintingPressesAct_checked
#print axioms toEvidenceAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toLegalProfessionAct_checked
#print axioms toPropertyTaxAct_checked
#print axioms toCivilLawAct_checked
#print axioms toFamilyJusticeAct_checked

end Law.StateCourtsAct
