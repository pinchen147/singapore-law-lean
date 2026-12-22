import Law
import Tables.VisitingForcesAct
import Tables.SingaporeArmedForcesAct
/-! Visiting Forces Act 1960. 2020 Revised Edition. 51 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.VisitingForcesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
3(1) | (2) | 3(2)
3(3) | (2) | 3(2)
4(1) | 2 | Part2
4(2) | (1)(c) | 4(1)(c)
5 | 2 | Part2
6(4) | (1) | 6(1)
6(4) | (2) | 6(2)
6(4) | (3) | 6(3)
6(5)(a) | (3) | 6(3)
6(6) | (1) | 6(1)
7(2) | 6(1) | 6(1)
7(3) | (1) | 7(1)
7(4) | 9 | 9
7(4) | (1) | 7(1)
8 | 6(1) | 6(1)
9(1) | 7 | 7
9(1) | 8 | 8
9(2) | (1) | 9(1)
9(2)(b) | 6 | 6
9(3) | 7(1) | 7(1)
9(4) | (1) | 9(1)
9(4) | (2) | 9(2)
9(4) | (3) | 9(3)
11(2) | (1) | 11(1)
11(2)(a) | 6 | 6
11(4) | (5) | 11(5)
11(5) | (4) | 11(4)
11(5) | (1) | 11(1)
11(5) | (3) | 11(3)
11(6) | (4) | 11(4)
12(6) | (1) | 12(1)
12(6) | (3) | 12(3)
14(3) | 4 | 4
14(3)(b) | 4(1)(b) | 4(1)(b)
14(6) | 7(1) | 7(1)
15(2) | (1) | 15(1)
15(3) | (1) | 15(1)
16 | 15 | 15
16(a) | 15(2) | 15(2)
17(1)(b) | (b) | 17(1)(b)
17(2) | (3) | 17(3)
18(1)(b) | (a) | 18(1)(a)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Singapore Armed Forces Act 1972. -/
noncomputable def toSingaporeArmedForcesAct : Tree Ref := refs% "
15(1) | 123 | 123
15(1) | 167 | 167
15(1) | 168 | 168
15(2) | 123 | 123
15(2) | 167 | 167
15(2) | 168 | 168
15(3) | 123 | 123
15(3) | 167 | 167
15(3) | 168 | 168"

theorem toSingaporeArmedForcesAct_checked : Checked provisions SingaporeArmedForcesAct.provisions toSingaporeArmedForcesAct .nil :=
  checked SingaporeArmedForcesAct.sorted (by decide +kernel)

def counts : Counts := ⟨129, 51, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toSingaporeArmedForcesAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toSingaporeArmedForcesAct_checked

end Law.VisitingForcesAct
