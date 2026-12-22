import Law
import Tables.KidnappingAct
import Tables.PenalCode
/-! Kidnapping Act 1961. 2020 Revised Edition. 11 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.KidnappingAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
4 | 3 | 3
6(2) | (1) | 6(1)
6(3) | (1) | 6(1)
7(2) | (1) | 7(1)
8(2) | (1) | 8(1)
8(3) | (2) | 8(2)
9(2) | (1) | 9(1)
13(2) | (1) | 13(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
2 | 362 | 362
2 | 339 | 339
2 | 340 | 340"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

def counts : Counts := ⟨44, 11, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPenalCode.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPenalCode_checked

end Law.KidnappingAct
