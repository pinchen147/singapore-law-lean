import Law
import Tables.HomesForTheAgedAct
/-! Homes for the Aged Act 1988. 2020 Revised Edition. 20 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.HomesForTheAgedAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(d) | 4 | 4
4(3) | 5 | 5
4(3) | (2) | 4(2)
4(4) | (3) | 4(3)
6(1)(a) | 5 | 5
6(1)(b) | 15(1) | 15(1)
6(1)(b) | (2) | 15(2)
7 | 5 | 5
7 | 6 | 6
9(2) | (1) | 9(1)
11(2) | (4) | 11(4)
11(2) | (1) | 11(1)
11(2) | 6 | 6
11(3) | (1) | 11(1)
11(4) | (1) | 11(1)
12 | 10 | 10
12 | 11 | 11
14(2) | (1) | 14(1)
19(2) | (1) | 19(1)
20(2) | (1) | 20(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨94, 20, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.HomesForTheAgedAct
