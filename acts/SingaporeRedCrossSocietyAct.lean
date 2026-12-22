import Law
import Tables.SingaporeRedCrossSocietyAct
/-! Singapore Red Cross Society Act 1973. 2020 Revised Edition. 3 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SingaporeRedCrossSocietyAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
7(1) | 9 | 9
9(2)(e) | (d) | 9(2)(d)
10(2) | (1) | 10(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨44, 3, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.SingaporeRedCrossSocietyAct
