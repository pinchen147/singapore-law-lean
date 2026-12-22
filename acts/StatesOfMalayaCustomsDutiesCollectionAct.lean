import Law
import Tables.StatesOfMalayaCustomsDutiesCollectionAct
/-! States of Malaya Customs Duties Collection Act 1958. 2020 Revised Edition. 19 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.StatesOfMalayaCustomsDutiesCollectionAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 8 | 8
2 | 3(1) | 3(1)
2 | 5 | 5
2(c) | 3(2) | 3(2)
11(2) | (1) | 11(1)
11(3) | (1) | 11(1)
15(3) | (1) | 15(1)
19(2) | (1) | 19(1)
22(3) | (1) | 22(1)
26(2)(b) | (1) | 26(1)
27(1) | 9 | 9
35(5) | (1) | 35(1)
40(2) | (1) | 40(1)
41(5) | (4) | 41(4)
41(5) | 33 | 33
48(2) | (1)(b) | 48(1)(b)
48(3) | (1)(b) | 48(1)(b)
56(h) | 23 | 23"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
35(3) | (2) | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨187, 18, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.StatesOfMalayaCustomsDutiesCollectionAct
