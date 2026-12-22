import Law
import Tables.DebtorsAct
/-! Debtors Act 1934. 2020 Revised Edition. 17 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.DebtorsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
4(1) | 3 | 3
4(1) | 25 | 25
6(3) | (1) | 6(1)
13(2) | (1) | 13(1)
15(1) | 13 | 13
15(1) | 14 | 14
17(2) | (1) | 17(1)
21(2) | (1) | 21(1)
22 | 1 | Part1
22 | 10 | 10
23(1) | 2 | Part2
23(1) | 3 | Part3
23(2) | 4 | Part4
24(6) | (5) | 24(5)
24(11) | 2 | 2
24(11) | (5) | 24(5)
24(11) | (6) | 24(6)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨88, 17, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.DebtorsAct
