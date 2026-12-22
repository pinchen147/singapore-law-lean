import Law
import Tables.MarineInsuranceAct
/-! Marine Insurance Act 1906. 2020 Revised Edition. 6 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MarineInsuranceAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 30 | 30
19 | 18 | 18
30(1) | the Schedule | Sch
30(2) | the Schedule | Sch
30(2) | the Schedule | Sch
79(2) | (1) | 79(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨317, 6, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.MarineInsuranceAct
