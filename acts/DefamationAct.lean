import Law
import Tables.DefamationAct
/-! Defamation Act 1957. 2020 Revised Edition. 16 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.DefamationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 12 | 12
6(2) | 3 | 3
7(2) | (1)(b) | 7(1)(b)
7(4)(b) | (a) | 7(4)(a)
7(4)(b) | (b) | 7(4)(b)
7(4)(b) | (b) | 7(4)(b)
7(6) | (1)(b) | 7(1)(b)
12(1) | the Schedule | Sch
12(2) | 2 | Sch:Part2
12(2) | the Schedule | Sch
13(2) | 10(2) | 10(2)
13(2) | 12(2) | 12(2)
17(2) | (1) | 17(1)
20 | 17 | 17
20 | 18 | 18
20 | 19 | 19"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨72, 16, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.DefamationAct
