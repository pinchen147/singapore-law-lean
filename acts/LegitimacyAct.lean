import Law
import Tables.LegitimacyAct
import Tables.FamilyJusticeAct
/-! Legitimacy Act 1934. 2020 Revised Edition. 4 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.LegitimacyAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 3(4) | 3(4)
Sch:1(b) | 4 | 4
3(4) | the Schedule | Sch"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Family Justice Act 2014. -/
noncomputable def toFamilyJusticeAct : Tree Ref := refs% "
4(8) | 46(1) | 46(1)"

theorem toFamilyJusticeAct_checked : Checked provisions FamilyJusticeAct.provisions toFamilyJusticeAct .nil :=
  checked FamilyJusticeAct.sorted (by decide +kernel)

def counts : Counts := ⟨45, 4, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toFamilyJusticeAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toFamilyJusticeAct_checked

end Law.LegitimacyAct
