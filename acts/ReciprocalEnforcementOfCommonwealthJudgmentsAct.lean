import Law
import Tables.ReciprocalEnforcementOfCommonwealthJudgmentsAct
import Tables.SupremeCourtOfJudicatureAct
import Tables.FamilyJusticeAct
/-! Reciprocal Enforcement of Commonwealth Judgments Act 1921. 2020 Revised Edition. 6 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ReciprocalEnforcementOfCommonwealthJudgmentsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(2) | 6 | 6
2(2) | 7 | 7
3(4) | 6 | 6
3(4) | 7 | 7"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
6(1) | 80(3) | 80(3)"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

/-- To Family Justice Act 2014. -/
noncomputable def toFamilyJusticeAct : Tree Ref := refs% "
7(1) | 46(1) | 46(1)"

theorem toFamilyJusticeAct_checked : Checked provisions FamilyJusticeAct.provisions toFamilyJusticeAct .nil :=
  checked FamilyJusticeAct.sorted (by decide +kernel)

def counts : Counts := ⟨33, 6, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toSupremeCourtOfJudicatureAct.size + toFamilyJusticeAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toSupremeCourtOfJudicatureAct_checked
#print axioms toFamilyJusticeAct_checked

end Law.ReciprocalEnforcementOfCommonwealthJudgmentsAct
