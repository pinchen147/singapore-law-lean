import Law
import Tables.HighCourtAdmiraltyJurisdictionAct
import Tables.MerchantShippingAct
import Tables.AirNavigationAct
import Tables.MaritimeAndPortAuthorityOfSingaporeAct
/-! High Court (Admiralty Jurisdiction) Act 1961. 2020 Revised Edition. 44 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.HighCourtAdmiraltyJurisdictionAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
3(1)(i)(iii) | (i) | 3(1)(i)(i)
3(1)(i)(iii) | (ii) | 3(1)(i)(ii)
3(1)(i)(iii) | (3A) | 3(3A)
3(2) | (1)(b) | 3(1)(b)
3(3) | (1)(i)(ii) | 3(1)(i)(ii)
3(3A) | (1)(i) | 3(1)(i)
3(3A) | (i) | 3(1)(i)(i)
3(3A) | (ii) | 3(1)(i)(ii)
3(4) | (1) | 3(1)
3(4) | (3A) | 3(3A)
3(5) | (4) | 3(4)
4(1) | 5 | 5
4(2) | 3(1)(a) | 3(1)(a)
4(2) | (b) | 3(1)(b)
4(2) | (c) | 3(1)(c)
4(2) | (r) | 3(1)(r)
4(4) | 3(1)(d) | 3(1)(d)
4(4) | (q) | 3(1)(q)
4(6) | (1) | 4(1)
4(6) | (5) | 4(5)
4(6) | 3(1)(n) | 3(1)(n)
4(8) | (4) | 4(4)
4(8) | (5) | 4(5)
5(3) | (1) | 5(1)
5(3) | (2) | 5(2)
5(4) | (1) | 5(1)
5(4) | (3) | 5(3)
5(5) | (2) | 5(2)
5(5) | (1)(a) | 5(1)(a)
5(5) | (c) | 5(1)(c)
5(6) | (5) | 5(5)
7(2) | (1) | 7(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Merchant Shipping Act 1995. -/
noncomputable def toMerchantShippingAct : Tree Ref := refs% "
3(1)(i) | 168 | 168
3(3)(a) | 167 | 167
3(6) | Second | Sch2
5(8) | 100(2)(h) | 100(2)(h)
8(1) | 172 | 172"

theorem toMerchantShippingAct_checked : Checked provisions MerchantShippingAct.provisions toMerchantShippingAct .nil :=
  checked MerchantShippingAct.sorted (by decide +kernel)

/-- To Air Navigation Act 1966. -/
noncomputable def toAirNavigationAct : Tree Ref := refs% "
3(3A) | 44 | 44"

theorem toAirNavigationAct_checked : Checked provisions AirNavigationAct.provisions toAirNavigationAct .nil :=
  checked AirNavigationAct.sorted (by decide +kernel)

/-- To Maritime and Port Authority of Singapore Act 1996. -/
noncomputable def toMaritimeAndPortAuthorityOfSingaporeAct : Tree Ref := refs% "
5(8) | (1) | 41(1)
5(8) | 41 | 41
5(8) | (d) | 41(1)(d)
5(8) | 3 | 3"

theorem toMaritimeAndPortAuthorityOfSingaporeAct_checked : Checked provisions MaritimeAndPortAuthorityOfSingaporeAct.provisions toMaritimeAndPortAuthorityOfSingaporeAct .nil :=
  checked MaritimeAndPortAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
3(3)(a) | 2 | treaty
3(3)(a) | 16 | treaty"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨73, 42, 0, 2, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toMerchantShippingAct.size + toAirNavigationAct.size + toMaritimeAndPortAuthorityOfSingaporeAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toMerchantShippingAct_checked
#print axioms toAirNavigationAct_checked
#print axioms toMaritimeAndPortAuthorityOfSingaporeAct_checked

end Law.HighCourtAdmiraltyJurisdictionAct
