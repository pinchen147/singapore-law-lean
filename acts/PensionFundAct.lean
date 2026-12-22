import Law
import Tables.PensionFundAct
import Tables.SingaporeArmedForcesAct
import Tables.FinancialProcedureAct
import Tables.HomeAffairsUniformedServicesSuperannuationAct
/-! Pension Fund Act 1995. 2020 Revised Edition. 25 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PensionFundAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 6 | 6
Sch | 13(2) | 13(2)
3(1) | 4 | 4
4(2) | (1)(c) | 4(1)(c)
6(1)(a) | the Schedule | Sch
6(1)(b) | the Schedule | Sch
6(1)(e) | (a) | 6(1)(a)
6(1)(e) | (b) | 6(1)(b)
6(2) | the Schedule | Sch
8(2) | (1) | 8(1)
13(2) | (1) | 13(1)
13(2)(a) | the Schedule | Sch
13(2)(a) | the Schedule | Sch
13(2)(b) | 4(1)(a) | 4(1)(a)
13(3) | (1) | 13(1)
13(3) | (2) | 13(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Singapore Armed Forces Act 1972. -/
noncomputable def toSingaporeArmedForcesAct : Tree Ref := refs% "
Sch:1 | 206(1) | 206(1)
9(2) | 205B | 205B
9(2) | 205A | 205A"

theorem toSingaporeArmedForcesAct_checked : Checked provisions SingaporeArmedForcesAct.provisions toSingaporeArmedForcesAct .nil :=
  checked SingaporeArmedForcesAct.sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
5 | 7 | 7"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

/-- To Home Affairs Uniformed Services Superannuation Act 2001. -/
noncomputable def toHomeAffairsUniformedServicesSuperannuationAct : Tree Ref := refs% "
9(3) | 12 | 12"

theorem toHomeAffairsUniformedServicesSuperannuationAct_checked : Checked provisions HomeAffairsUniformedServicesSuperannuationAct.provisions toHomeAffairsUniformedServicesSuperannuationAct .nil :=
  checked HomeAffairsUniformedServicesSuperannuationAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch:1 | Regulations 4 | subsidiary
Sch:1 | Regulations 9 | subsidiary
Sch:1 | Regulations 10 | subsidiary
Sch:1 | Rules 1954 | subsidiary"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨57, 21, 0, 4, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toSingaporeArmedForcesAct.size + toFinancialProcedureAct.size + toHomeAffairsUniformedServicesSuperannuationAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toSingaporeArmedForcesAct_checked
#print axioms toFinancialProcedureAct_checked
#print axioms toHomeAffairsUniformedServicesSuperannuationAct_checked

end Law.PensionFundAct
