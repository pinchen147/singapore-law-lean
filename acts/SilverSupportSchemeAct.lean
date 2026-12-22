import Law
import Tables.SilverSupportSchemeAct
import Tables.CentralProvidentFundAct
import Tables.FinancialProcedureAct
import Tables.LimitedLiabilityPartnershipsAct
/-! Silver Support Scheme Act 2015. 2020 Revised Edition. 56 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SilverSupportSchemeAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 5(4) | 5(4)
2 | 4(1) | 4(1)
2 | 4(2) | 4(2)
2 | 5(7) | 5(7)
2 | 5(8) | 5(8)
2(b) | 5(1) | 5(1)
5(5) | (4) | 5(4)
5(6) | (4) | 5(4)
6(2) | (1)(b) | 6(1)(b)
7(2) | (1) | 7(1)
8(1)(b) | (a) | 8(1)(a)
8(2)(b) | (a) | 8(2)(a)
8(3) | (1) | 8(1)
8(3)(b) | 9 | 9
8(4) | (3) | 8(3)
8(4)(a) | (1)(a) | 8(1)(a)
8(4)(a) | (2)(a) | 8(2)(a)
8(4)(b) | (1) | 8(1)
8(4)(c) | (2) | 8(2)
8(5) | (1)(a) | 8(1)(a)
8(5) | (2)(a) | 8(2)(a)
8(6) | (3) | 8(3)
8(7)(b) | (1) | 8(1)
9(2) | 8(1) | 8(1)
9(2) | 8(2) | 8(2)
9(3) | (2) | 9(2)
9(3) | 8(1) | 8(1)
9(3) | 8(2) | 8(2)
9(4) | (3)(a) | 9(3)(a)
9(5) | (3)(b) | 9(3)(b)
9(7) | (2) | 9(2)
9(7) | (3) | 9(3)
9(7) | (5) | 9(5)
10(3) | (1) | 10(1)
10(3) | (2) | 10(2)
10(3)(a) | (1) | 10(1)
10(3)(a) | (2) | 10(2)
11(2) | (1) | 11(1)
11(2) | 10 | 10
14(2)(a) | (1)(b)(ii) | 14(1)(b)(ii)
14(2)(b) | (1)(c) | 14(1)(c)
14(3) | (1)(c) | 14(1)(c)
14(4) | (1)(b) | 14(1)(b)
16(2) | (1) | 16(1)
19(4) | 8(6) | 8(6)
19(4) | 9(7) | 9(7)
20(2) | (1) | 20(1)
20(2)(e) | (d) | 20(2)(d)
20(2)(f) | 5(4) | 5(4)
20(2)(f) | 5(4) | 5(4)
20(2)(g) | 5(8) | 5(8)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Central Provident Fund Act 1953. -/
noncomputable def toCentralProvidentFundAct : Tree Ref := refs% "
2 | 3 | 3"

theorem toCentralProvidentFundAct_checked : Checked provisions CentralProvidentFundAct.provisions toCentralProvidentFundAct .nil :=
  checked CentralProvidentFundAct.sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
5(3)(b) | 20 | 20
5(6)(c) | 20 | 20
19(4) | 20 | 20"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
16(5) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

def counts : Counts := ⟨163, 56, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCentralProvidentFundAct.size + toFinancialProcedureAct.size + toLimitedLiabilityPartnershipsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCentralProvidentFundAct_checked
#print axioms toFinancialProcedureAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.SilverSupportSchemeAct
