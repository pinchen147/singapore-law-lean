import Law
import Tables.NotariesPublicAct
/-! Notaries Public Act 1959. 2020 Revised Edition. 9 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.NotariesPublicAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 3 | 3
2 | 5 | 5
3(7) | (1) | 3(1)
3(7) | (5) | 3(5)
3(7) | (6) | 3(6)
4(2) | (3) | 4(3)
4(2) | (1) | 4(1)
4(3) | (1) | 4(1)
4(3)(b) | (a) | 4(3)(a)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨33, 9, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.NotariesPublicAct
