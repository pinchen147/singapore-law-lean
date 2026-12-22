import Law
import Tables.HinduEndowmentsAct
/-! Hindu Endowments Act 1968. 2020 Revised Edition. 12 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.HinduEndowmentsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
5(2) | (1) | 5(1)
5(4) | (1) | 5(1)
8 | 5(2) | 5(2)
8 | 9 | 9
12(2) | (1) | 12(1)
16(1) | 20 | 20
17(2) | (1)(b) | 17(1)(b)
17(2) | (c) | 17(1)(c)
17(2) | 19 | 19
17A(c) | 18 | 18
29(3) | (1) | 29(1)
30 | 29(1) | 29(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨169, 12, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.HinduEndowmentsAct
