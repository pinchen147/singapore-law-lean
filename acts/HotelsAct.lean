import Law
import Tables.HotelsAct
import Tables.WomensCharter
/-! Hotels Act 1954. 2020 Revised Edition. 16 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.HotelsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 3(1) | 3(1)
2 | 7 | 7
3(4) | (1) | 3(1)
3(5) | (4) | 3(4)
5(3) | (2) | 5(2)
6 | 5(3) | 5(3)
7(4) | (3)(b) | 7(3)(b)
8(4) | (1) | 8(1)
8(4) | (3) | 8(3)
8(5) | 11 | 11
9(a) | 7 | 7
11(c) | 8 | 8
11(d) | 8 | 8
16(4) | 7 | 7
17(2) | (1) | 17(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Women’s Charter 1961. -/
noncomputable def toWomensCharter : Tree Ref := refs% "
9 | 11 | Part11"

theorem toWomensCharter_checked : Checked provisions WomensCharter.provisions toWomensCharter .nil :=
  checked WomensCharter.sorted (by decide +kernel)

def counts : Counts := ⟨90, 16, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toWomensCharter.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toWomensCharter_checked

end Law.HotelsAct
