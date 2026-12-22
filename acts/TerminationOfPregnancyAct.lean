import Law
import Tables.TerminationOfPregnancyAct
import Tables.PenalCode
/-! Termination of Pregnancy Act 1974. 2020 Revised Edition. 11 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.TerminationOfPregnancyAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
3(2) | 10 | 10
4(2) | (1) | 4(1)
6(1) | (3) | 6(3)
6(2) | (1) | 6(1)
6(3) | (1) | 6(1)
7(2) | (1) | 7(1)
11(2) | (1) | 11(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
2 | 312 | 312
2 | 313 | 313
2 | 314 | 314
2 | 315 | 315"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

def counts : Counts := ⟨39, 11, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPenalCode.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPenalCode_checked

end Law.TerminationOfPregnancyAct
