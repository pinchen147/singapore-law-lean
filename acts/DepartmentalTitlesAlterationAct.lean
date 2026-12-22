import Law
import Tables.DepartmentalTitlesAlterationAct
/-! Departmental Titles (Alteration) Act 1950. 2020 Revised Edition. 5 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.DepartmentalTitlesAlterationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
Sch | 3(1) | 3(1)
2 | the Schedule | Sch
2 | the Schedule | Sch
3(1) | the Schedule | Sch"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨115, 5, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.DepartmentalTitlesAlterationAct
