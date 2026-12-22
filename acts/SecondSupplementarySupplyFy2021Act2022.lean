import Law
import Tables.SecondSupplementarySupplyFy2021Act2022
/-! Second Supplementary Supply (FY 2021) Act 2022. Act 13 of 2022. 6 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SecondSupplementarySupplyFy2021Act2022

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 3(2) | 3(2)
Sch | 4(2) | 4(2)
3(2) | (1) | 3(1)
3(2) | the Schedule | Sch
4(2) | (1) | 4(1)
4(2) | the Schedule | Sch"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨11, 6, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.SecondSupplementarySupplyFy2021Act2022
