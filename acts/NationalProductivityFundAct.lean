import Law
import Tables.NationalProductivityFundAct
/-! National Productivity Fund Act 2010. 2020 Revised Edition. 27 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.NationalProductivityFundAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 9(2) | 9(2)
Sch1:6 | 7 | Sch1:7
Sch1:8(2) | (1) | Sch1:8(1)
Sch1:8(4) | (1) | Sch1:8(1)
Sch1:11(3) | (2) | Sch1:11(2)
Sch1:11(3) | 8 | Sch1:8
Sch1:13(1) | (2) | Sch1:13(2)
Sch2 | 11(1) | 11(1)
Sch3 | 21 | 21
Sch3:4 | 3 | Sch3:3
Sch3:7 | 8 | Sch3:8
Sch3:10 | 9 | Sch3:9
2 | 7 | 7
2 | 14(1) | 14(1)
2 | 3 | 3
3(1)(c) | 28 | 28
3(2) | (1)(b) | 3(1)(b)
9(2) | First | Sch1
10(1)(b) | 4 | 4
11(1) | Second | Sch2
11(2) | (1) | 11(1)
12(2) | (1) | 12(1)
12(3) | (2) | 12(2)
17(2) | (1) | 17(1)
21 | Third | Sch3
22(3) | (1) | 22(1)
27(2) | (1) | 27(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨235, 27, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.NationalProductivityFundAct
