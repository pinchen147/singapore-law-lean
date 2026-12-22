import Law
import Tables.HouseToHouseAndStreetCollectionsAct
/-! House to House and Street Collections Act 1947. 2020 Revised Edition. 10 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.HouseToHouseAndStreetCollectionsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1) | 4 | 4
4(4)(b) | (a) | 4(4)(a)
4(4)(g) | (a) | 4(4)(a)
4(4)(g) | (f) | 4(4)(f)
4(5) | (6) | 4(6)
4(5) | (4) | 4(4)
4(6) | (5) | 4(5)
4(6) | (4)(f) | 4(4)(f)
4(7) | (5) | 4(5)
5(2) | (1) | 5(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨50, 10, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.HouseToHouseAndStreetCollectionsAct
