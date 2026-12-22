import Law
import Tables.DistressAct
/-! Distress Act 1934. 2020 Revised Edition. 14 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.DistressAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
10(4) | 11 | 11
10(4) | 14 | 14
11(1) | 10 | 10
11(1) | 14 | 14
12 | 10 | 10
13 | 10 | 10
15 | 10 | 10
15 | 14 | 14
19(1) | 9 | 9
20(2) | (1) | 20(1)
20(4) | 17 | 17
20(4) | 18 | 18
20(4) | 16 | 16
22(2) | 21 | 21"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨67, 14, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.DistressAct
