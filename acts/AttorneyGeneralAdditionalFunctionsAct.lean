import Law
import Tables.AttorneyGeneralAdditionalFunctionsAct
/-! Attorney-General (Additional Functions) Act 2014. 2020 Revised Edition. 9 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.AttorneyGeneralAdditionalFunctionsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
Sch | 6 | 6
2(b) | the Schedule | Sch
3(2) | (1) | 3(1)
4(1) | 3(1) | 3(1)
4(2) | (1) | 4(1)
5 | 3 | 3
5 | 4 | 4
6 | the Schedule | Sch"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨24, 9, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.AttorneyGeneralAdditionalFunctionsAct
