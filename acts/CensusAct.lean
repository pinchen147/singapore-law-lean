import Law
import Tables.CensusAct
/-! Census Act 1973. 2020 Revised Edition. 28 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CensusAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 13(1) | 13(1)
Sch1 | 25 | 25
Sch2 | 18(1) | 18(1)
Sch2 | 25(1) | 25(1)
2 | 4 | 4
2 | 5 | 5
2 | 6 | 6
2 | 4 | 4
7(2) | 6 | 6
10(3) | 9 | 9
13(1) | First | Sch1
13(1) | First | Sch1
13(2) | (1) | 13(1)
13(3) | (1) | 13(1)
14(2) | (1) | 14(1)
16(2) | (1) | 16(1)
17(2) | (1) | 17(1)
17(3) | (1) | 17(1)
17(3) | (2) | 17(2)
18(1) | 17 | 17
18(1) | Second | Sch2
18(1)(b) | 13 | 13
18(3) | (1) | 18(1)
18(4) | (1) | 18(1)
25(1) | (2) | 25(2)
25(1) | First | Sch1
25(1) | Second | Sch2
25(2) | First | Sch1"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨90, 28, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.CensusAct
