import Law
import Tables.HolidaysAct
/-! Holidays Act 1998. 2020 Revised Edition. 8 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.HolidaysAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
Sch | 4 | 4
2(a) | the Schedule | Sch
2(b) | 4(2) | 4(2)
2(b) | 5 | 5
4(1) | the Schedule | Sch
4(2) | the Schedule | Sch
5(1) | the Schedule | Sch"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨16, 8, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.HolidaysAct
