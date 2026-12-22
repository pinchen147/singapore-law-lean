import Law
import Tables.CentralSikhGurdwaraBoardAct
/-! Central Sikh Gurdwara Board Act 1981. 2020 Revised Edition. 7 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CentralSikhGurdwaraBoardAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
3(1) | 5 | 5
3(3) | 5 | 5
4(2) | (1) | 4(1)
7(2) | (1) | 7(1)
10(2) | (1) | 10(1)
13(2) | 8(2) | 8(2)
13(2) | 16 | 16"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨58, 7, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.CentralSikhGurdwaraBoardAct
