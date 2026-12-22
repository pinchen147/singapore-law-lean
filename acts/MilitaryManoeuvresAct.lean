import Law
import Tables.MilitaryManoeuvresAct
/-! Military Manoeuvres Act 1905. 2020 Revised Edition. 9 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MilitaryManoeuvresAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(3) | (1) | 2(1)
3(1)(b) | (b) | 3(1)(b)
9(1)(a) | 2 | 2
9(1)(b) | 3 | 3
11(3) | 13 | 13
12 | 4 | 4
14(1) | 11(3) | 11(3)
14(1) | 12 | 12
14(2) | 11(2) | 11(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨66, 9, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.MilitaryManoeuvresAct
