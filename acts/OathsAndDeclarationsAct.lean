import Law
import Tables.OathsAndDeclarationsAct
/-! Oaths and Declarations Act 2000. 2020 Revised Edition. 31 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.OathsAndDeclarationsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 11(1) | 11(1)
Sch1 | 18 | 18
Sch2 | 15(1) | 15(1)
Sch2 | (2) | 15(2)
Sch2 | 18 | 18
2 | 5 | 5
2 | 6 | 6
3(2) | (1) | 3(1)
4(1)(b) | (a) | 4(1)(a)
4(2) | (1) | 4(1)
5 | 4 | 4
6 | 4 | 4
7 | 4 | 4
7 | 5 | 5
9 | 11 | 11
9 | 12 | 12
10 | 11 | 11
10 | 12 | 12
11(1)(a) | First | Sch1
11(2) | (1) | 11(1)
13 | 11 | 11
13 | 12 | 12
14(2) | (1)(c) | 14(1)(c)
14(3) | (1)(a) | 14(1)(a)
15(1) | 1 | Sch2:Part1
15(1) | Second | Sch2
15(1) | 2 | Part2
15(2) | 1 | Sch2:Part1
15(2) | Second | Sch2
15(2) | 3 | Part3
16(b) | 15(1) | 15(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨72, 31, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.OathsAndDeclarationsAct
