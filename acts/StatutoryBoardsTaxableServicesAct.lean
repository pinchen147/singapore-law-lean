import Law
import Tables.StatutoryBoardsTaxableServicesAct
/-! Statutory Boards (Taxable Services) Act 1968. 2020 Revised Edition. 4 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.StatutoryBoardsTaxableServicesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 3 | 3
3(2) | (1) | 3(1)
3(3) | (2) | 3(2)
4(1) | 3 | 3"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨16, 4, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.StatutoryBoardsTaxableServicesAct
