import Law
import Tables.HumanCloningAndOtherProhibitedPracticesAct
/-! Human Cloning and Other Prohibited Practices Act 2004. 2020 Revised Edition. 23 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.HumanCloningAndOtherProhibitedPracticesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1) | 4 | 4
2(1)(c) | 3 | Part3
2(3) | (1) | 2(1)
2(4) | (1) | 2(1)
4(5) | (2) | 4(2)
6 | 5 | 5
13(2) | (1) | 13(1)
13(3) | (2) | 13(2)
14(2) | (1) | 14(1)
14(3) | (4) | 14(4)
14(3) | (2) | 14(2)
14(4) | (3) | 14(3)
14(5) | (2) | 14(2)
17(2) | (1) | 17(1)
18 | 5 | 5
18 | 7 | 7
18 | 8 | 8
18 | 9 | 9
18 | 10 | 10
18 | 11 | 11
18 | 12 | 12
18 | 13(1) | 13(1)
21(2) | (1) | 21(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨99, 23, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.HumanCloningAndOtherProhibitedPracticesAct
