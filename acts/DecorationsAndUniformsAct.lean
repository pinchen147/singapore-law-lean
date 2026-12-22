import Law
import Tables.DecorationsAndUniformsAct
/-! Decorations and Uniforms Act 1922. 2020 Revised Edition. 3 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.DecorationsAndUniformsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(2)(b) | (1) | 2(1)
3(1) | 2(1) | 2(1)
3(2)(b) | 2(2) | 2(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨20, 3, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.DecorationsAndUniformsAct
