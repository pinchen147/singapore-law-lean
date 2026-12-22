import Law
import Tables.BillsOfLadingAct
import Tables.CarriageOfGoodsBySeaAct
/-! Bills of Lading Act 1992. 2020 Revised Edition. 14 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.BillsOfLadingAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(2) | (1) | 2(1)
2(3) | (1) | 2(1)
2(4)(b) | (1) | 2(1)
2(5) | (1) | 2(1)
3(1) | 2(1) | 2(1)
3(1)(c) | (c) | 3(1)(c)
5(1) | 1 | 1
5(1)(b) | (2) | 5(2)
5(2)(c) | (a) | 5(2)(a)
5(2)(c) | (b) | 5(2)(b)
5(3) | 1(3)(b) | 1(3)(b)
5(4) | 2(2) | 2(2)
5(4) | 4 | 4"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Carriage of Goods by Sea Act 1972. -/
noncomputable def toCarriageOfGoodsBySeaAct : Tree Ref := refs% "
5(5) | 3 | 3"

theorem toCarriageOfGoodsBySeaAct_checked : Checked provisions CarriageOfGoodsBySeaAct.provisions toCarriageOfGoodsBySeaAct .nil :=
  checked CarriageOfGoodsBySeaAct.sorted (by decide +kernel)

def counts : Counts := ⟨55, 14, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCarriageOfGoodsBySeaAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCarriageOfGoodsBySeaAct_checked

end Law.BillsOfLadingAct
