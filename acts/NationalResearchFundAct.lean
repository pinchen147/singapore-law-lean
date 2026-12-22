import Law
import Tables.NationalResearchFundAct
import Tables.FinancialProcedureAct
import Tables.LimitedLiabilityPartnershipsAct
/-! National Research Fund Act 2006. 2020 Revised Edition. 17 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.NationalResearchFundAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 9 | 9
2 | 10 | 10
2 | 4 | 4
3(1)(b) | (a) | 3(1)(a)
3(1)(b)(i) | (a) | 3(1)(a)
3(1)(b)(ii) | (a) | 3(1)(a)
3(1)(b)(iii) | (a) | 3(1)(a)
3(1)(b)(v) | (a) | 3(1)(a)
3(2)(i) | (1)(b)(v) | 3(1)(b)(v)
4(4) | (2)(e) | 4(2)(e)
5(2)(e) | 6 | 6
9(3) | (4) | 9(4)
14(2) | (1) | 14(1)
16(2) | (1) | 16(1)
17(2) | (1) | 17(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
5(3)(a) | 7 | 7"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
16(5) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

def counts : Counts := ⟨127, 17, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toFinancialProcedureAct.size + toLimitedLiabilityPartnershipsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toFinancialProcedureAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.NationalResearchFundAct
