import Law
import Tables.StatisticsAct
/-! Statistics Act 1973. 2020 Revised Edition. 38 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.StatisticsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2 | 2
Sch1 | 13 | 13
Sch2 | 2 | 2
Sch2 | 13 | 13
Sch3 | 7(2) | 7(2)
Sch3 | 13 | 13
Sch3:2(1) | 5 | 5
Sch3:2(1) | 6 | 6
Sch3:2(2) | (1) | Sch3:2(1)
2 | 5 | 5
2 | Second | Sch2
2 | First | Sch1
4(1)(a) | 5 | 5
4(2) | (1)(c) | 4(1)(c)
4(2) | (d) | 4(1)(d)
4(4) | (3) | 4(3)
5(2)(b) | 11 | 11
6(1)(a) | 5 | 5
6(2) | (1) | 6(1)
6(2) | (1)(b) | 6(1)(b)
6(2)(a) | (1)(b) | 6(1)(b)
6(3) | (1) | 6(1)
6(4)(a) | (1) | 6(1)
6(4)(b) | (1) | 6(1)
6(5) | (1) | 6(1)
7(1) | 5 | 5
7(1) | 6 | 6
7(2) | (1) | 7(1)
7(2) | 5 | 5
7(2) | 6 | 6
7(2)(b)(ii) | Third | Sch3
7(3) | (2) | 7(2)
7(4) | (3) | 7(3)
10 | 9(1) | 9(1)
11(1) | 12 | 12
13 | First | Sch1
13 | Second | Sch2
13 | Third | Sch3"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨111, 38, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.StatisticsAct
