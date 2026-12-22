import Law
import Tables.SchoolBoardsIncorporationAct
/-! School Boards (Incorporation) Act 1990. 2020 Revised Edition. 18 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SchoolBoardsIncorporationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(b) | 3(1) | 3(1)
3(2) | (1) | 3(1)
3(2) | (1) | 3(1)
3(3) | (1) | 3(1)
3(4) | (1) | 3(1)
3(5) | (1) | 3(1)
3(7) | (4)(j) | 3(4)(j)
4 | 3(1) | 3(1)
5(1) | 3(1) | 3(1)
5(2) | 3(1) | 3(1)
5(3) | (2) | 5(2)
5(3) | 3(1) | 3(1)
7 | 3(1) | 3(1)
10(2) | (1) | 10(1)
10(3) | (1) | 10(1)
11(1)(a) | 9 | 9
11(1)(c) | 10 | 10
11(2) | (1) | 11(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨81, 18, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.SchoolBoardsIncorporationAct
