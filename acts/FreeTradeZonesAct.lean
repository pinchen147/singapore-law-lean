import Law
import Tables.FreeTradeZonesAct
import Tables.CustomsAct
/-! Free Trade Zones Act 1966. 2020 Revised Edition. 22 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.FreeTradeZonesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 3(2) | 3(2)
2 | 3(1) | 3(1)
2 | 4 | 4
2 | 3(1) | 3(1)
3(2) | (1) | 3(1)
5(3) | (4) | 5(4)
5(4) | (2)(b) | 5(2)(b)
6(1) | 10(1) | 10(1)
6(2) | (1) | 6(1)
6(3) | (4) | 6(4)
9(1) | 5 | 5
9(1) | 6 | 6
9(1) | 8 | 8
9(1) | 10 | 10
9(2) | (3) | 9(3)
9(2) | (1) | 9(1)
9(2)(b) | (a) | 9(2)(a)
9(3) | (2)(a) | 9(2)(a)
12(1) | (2) | 12(2)
12(1) | (3) | 12(3)
19(a) | 9 | 9"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Customs Act 1960. -/
noncomputable def toCustomsAct : Tree Ref := refs% "
2 | 4(1) | 4(1)"

theorem toCustomsAct_checked : Checked provisions CustomsAct.provisions toCustomsAct .nil :=
  checked CustomsAct.sorted (by decide +kernel)

def counts : Counts := ⟨78, 22, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCustomsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCustomsAct_checked

end Law.FreeTradeZonesAct
