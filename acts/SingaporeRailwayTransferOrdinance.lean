import Law
import Tables.SingaporeRailwayTransferOrdinance
/-! Singapore Railway Transfer Ordinance 1918. 2020 Revised Edition. 8 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SingaporeRailwayTransferOrdinance

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
4(1)(a) | 2 | 2
4(1)(b) | 3 | 3
4(3) | (1)(a) | 4(1)(a)
4(4) | (1)(b) | 4(1)(b)
5(1) | 2 | 2
5(1) | 3 | 3
7 | 6 | 6
8 | 9 | 9"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨39, 8, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.SingaporeRailwayTransferOrdinance
