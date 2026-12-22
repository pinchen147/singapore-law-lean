import Law
import Tables.GuardianshipOfInfantsAct
/-! Guardianship of Infants Act 1934. 2020 Revised Edition. 2 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.GuardianshipOfInfantsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
16(3) | (1) | 16(1)
19(3) | (1) | 19(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨50, 2, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.GuardianshipOfInfantsAct
