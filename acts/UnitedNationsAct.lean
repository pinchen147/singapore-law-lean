import Law
import Tables.UnitedNationsAct
import Tables.MonetaryAuthorityOfSingaporeAct
import Tables.VariableCapitalCompaniesAct
/-! United Nations Act 2001. 2020 Revised Edition. 8 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.UnitedNationsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1) | (2) | 2(2)
2(2) | (1) | 2(1)
2(3) | (1) | 2(1)
2(4) | (3) | 2(3)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Monetary Authority of Singapore Act 1970. -/
noncomputable def toMonetaryAuthorityOfSingaporeAct : Tree Ref := refs% "
2(2) | 27A | 27A"

theorem toMonetaryAuthorityOfSingaporeAct_checked : Checked provisions MonetaryAuthorityOfSingaporeAct.provisions toMonetaryAuthorityOfSingaporeAct .nil :=
  checked MonetaryAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Variable Capital Companies Act 2018. -/
noncomputable def toVariableCapitalCompaniesAct : Tree Ref := refs% "
2(3) | 83 | 83
2(4) | 2(1) | 2(1)"

theorem toVariableCapitalCompaniesAct_checked : Checked provisions VariableCapitalCompaniesAct.provisions toVariableCapitalCompaniesAct .nil :=
  checked VariableCapitalCompaniesAct.sorted (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
2(1) | 41 | unclearAct"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨26, 7, 0, 0, 1⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toMonetaryAuthorityOfSingaporeAct.size + toVariableCapitalCompaniesAct.size, 0, 0, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toMonetaryAuthorityOfSingaporeAct_checked
#print axioms toVariableCapitalCompaniesAct_checked

end Law.UnitedNationsAct
