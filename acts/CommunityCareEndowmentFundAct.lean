import Law
import Tables.CommunityCareEndowmentFundAct
/-! Community Care Endowment Fund Act 2005. 2020 Revised Edition. 11 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CommunityCareEndowmentFundAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 7(3) | 7(3)
2 | 3(1) | 3(1)
2 | 7 | 7
3(3) | (1)(c) | 3(1)(c)
6(1)(d) | (a) | 6(1)(a)
6(1)(d) | (b) | 6(1)(b)
6(1)(d) | (c) | 6(1)(c)
7(3) | The Schedule | Sch
12(2) | (1) | 12(1)
13(2) | (1) | 13(1)
16(2) | (1) | 16(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨96, 11, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.CommunityCareEndowmentFundAct
