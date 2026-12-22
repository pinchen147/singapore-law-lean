import Law
import Tables.InterpretationAct
import Tables.CriminalProcedureCode
import Tables.ConstitutionOfTheRepublicOfSingapore
import Tables.FamilyJusticeAct
import Tables.SupremeCourtOfJudicatureAct
import Tables.EvidenceAct
import Tables.WomensCharter
/-! Interpretation Act 1965. 2020 Revised Edition. 34 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.InterpretationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1)(b) | (a) | 2(1)(a)
2A(2) | (5) | 2A(5)
2A(3) | (4) | 2A(4)
2A(3) | (6) | 2A(6)
2A(4) | (6) | 2A(6)
2A(7)(a) | (1)(b) | 2A(1)(b)
2A(7)(a) | (3) | 2A(3)
2A(7)(b) | (4) | 2A(4)
2A(7)(b) | (5) | 2A(5)
2A(7)(b) | (6) | 2A(6)
8(2) | (1) | 8(1)
8(3) | (1) | 8(1)
9A(2) | (4) | 9A(4)
9A(3) | (2) | 9A(2)
9A(4) | (2) | 9A(2)
29(2) | (1) | 29(1)
30(2) | (1) | 30(1)
34(2) | (1) | 34(1)
36(3) | (1) | 36(1)
41A(2) | (1) | 41A(1)
41A(3) | (1) | 41A(1)
41A(3) | (2) | 41A(2)
41A(3)(b) | (7) | 41A(7)
41A(5)(a) | (1) | 41A(1)
48A(2) | (1) | 48A(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
2(1)(a) | 428A | 428A
2(1)(b) | 428A(15) | 428A(15)"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
2(1)(b) | 35A | 35A"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

/-- To Family Justice Act 2014. -/
noncomputable def toFamilyJusticeAct : Tree Ref := refs% "
2(1)(b) | 5 | 5
2(1)(b) | 46(1) | 46(1)
2(1)(c) | 5 | 5"

theorem toFamilyJusticeAct_checked : Checked provisions FamilyJusticeAct.provisions toFamilyJusticeAct .nil :=
  checked FamilyJusticeAct.sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
2(1)(b) | 80(3) | 80(3)"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

/-- To Evidence Act 1893. -/
noncomputable def toEvidenceAct : Tree Ref := refs% "
2A(8)(a) | 110 | 110"

theorem toEvidenceAct_checked : Checked provisions EvidenceAct.provisions toEvidenceAct .nil :=
  checked EvidenceAct.sorted (by decide +kernel)

/-- To Women’s Charter 1961. -/
noncomputable def toWomensCharter : Tree Ref := refs% "
2A(8)(a) | 100 | 100"

theorem toWomensCharter_checked : Checked provisions WomensCharter.provisions toWomensCharter .nil :=
  checked WomensCharter.sorted (by decide +kernel)

def counts : Counts := ⟨291, 34, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCriminalProcedureCode.size + toConstitutionOfTheRepublicOfSingapore.size + toFamilyJusticeAct.size + toSupremeCourtOfJudicatureAct.size + toEvidenceAct.size + toWomensCharter.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked
#print axioms toFamilyJusticeAct_checked
#print axioms toSupremeCourtOfJudicatureAct_checked
#print axioms toEvidenceAct_checked
#print axioms toWomensCharter_checked

end Law.InterpretationAct
