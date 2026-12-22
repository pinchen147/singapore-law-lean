import Law
import Tables.TradeDisputesAct
/-! Trade Disputes Act 1941. 2020 Revised Edition. 8 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.TradeDisputesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
8(2) | (1) | 8(1)
10(e) | 9(d) | 9(d)
13 | 5 | 5
13 | 6 | 6
13 | 7 | 7
14 | 5 | 5
14 | 6 | 6
14 | 7 | 7"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨44, 8, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.TradeDisputesAct
