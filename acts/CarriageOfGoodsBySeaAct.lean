import Law
import Tables.CarriageOfGoodsBySeaAct
import Tables.MerchantShippingAct
/-! Carriage of Goods by Sea Act 1972. 2020 Revised Edition. 36 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CarriageOfGoodsBySeaAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
Sch | 3(1) | 3(1)
Sch:ArtII | VI | Sch:ArtVI
Sch:ArtIII(2) | IV | Sch:ArtIV
Sch:ArtIII(4) | 3 | Sch:ArtIII(3)
Sch:ArtIII(7) | 3 | Sch:ArtIII(3)
Sch:ArtIII(7) | III | Sch:ArtIII
Sch:ArtIV(1) | 1 | Sch:ArtIII(1)
Sch:ArtIV(1) | III | Sch:ArtIII
Sch:ArtIV(5)(f) | (a) | Sch:ArtIV(5)(a)
Sch:ArtIV(5)(g) | (a) | Sch:ArtIV(5)(a)
2 | the Schedule | Sch
3(1) | the Schedule | Sch
3(2) | (1) | 3(1)
3(3) | (4) | 3(4)
3(5) | (4)(b) | 3(4)(b)
3(5)(a) | (4)(b) | 3(4)(b)
3(6) | (a) | 3(4)(a)
3(6) | (b) | 3(4)(b)
3(6) | (4) | 3(4)
3(6) | I(c) | Sch:ArtI(c)
3(7) | (6) | 3(6)
3(8) | 5 | Sch:ArtIV(5)
3(8) | IV | Sch:ArtIV
3(8) | IV | Sch:ArtIV
3(8) | 5(a) | Sch:ArtIV(5)(a)
3(8) | IV | Sch:ArtIV"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Merchant Shipping Act 1995. -/
noncomputable def toMerchantShippingAct : Tree Ref := refs% "
6 | 135 | 135
6 | 136 | 136"

theorem toMerchantShippingAct_checked : Checked provisions MerchantShippingAct.provisions toMerchantShippingAct .nil :=
  checked MerchantShippingAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
3(2) | X | subsidiary
3(4) | (c) | subsidiary
3(4) | X | subsidiary
3(5)(b)(i) | 4 | subsidiary
3(5)(b)(i) | III | subsidiary
3(5)(b)(ii) | 7 | subsidiary
3(5)(b)(ii) | III | subsidiary"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨84, 29, 0, 7, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toMerchantShippingAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toMerchantShippingAct_checked

end Law.CarriageOfGoodsBySeaAct
