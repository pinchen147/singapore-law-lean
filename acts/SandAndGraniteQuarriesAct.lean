import Law
import Tables.SandAndGraniteQuarriesAct
/-! Sand and Granite Quarries Act 1970. 2020 Revised Edition. 10 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SandAndGraniteQuarriesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 5 | 5
2 | 5 | 5
2 | 3 | 3
7(2)(a) | 6 | 6
7(2)(b) | 22 | 22
9(3)(a) | 6 | 6
9(3)(b) | 22 | 22
10(2) | (1) | 10(1)
10(3) | (2) | 10(2)
10(3) | (1) | 10(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨71, 10, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.SandAndGraniteQuarriesAct
