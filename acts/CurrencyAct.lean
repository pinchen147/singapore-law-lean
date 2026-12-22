import Law
import Tables.CurrencyAct
import Tables.MonetaryAuthorityOfSingaporeAct
import Tables.PrivateSecurityIndustryAct
/-! Currency Act 1967. 2020 Revised Edition. 26 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CurrencyAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
5(2) | (1) | 5(1)
5(3) | (1) | 5(1)
6(2) | (1) | 6(1)
7(1) | 6 | 6
7(2) | 6 | 6
9(1) | 6 | 6
13(4) | (2) | 13(2)
13(5) | (4) | 13(4)
13(5) | (2) | 13(2)
20(3) | (1) | 20(1)
20(3) | (2) | 20(2)
23(1) | (2) | 23(2)
23(1) | (3) | 23(3)
23(2)(a) | (1)(a) | 23(1)(a)
23(2)(b) | (1)(c) | 23(1)(c)
23(3)(a) | (1)(a) | 23(1)(a)
23(3)(b) | (1)(c) | 23(1)(c)
25(a) | 14 | 14
25(a) | 20 | 20
25(a) | 23 | 23
25(b) | 14 | 14
25(b) | 20 | 20
25(b) | 23 | 23"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Monetary Authority of Singapore Act 1970. -/
noncomputable def toMonetaryAuthorityOfSingaporeAct : Tree Ref := refs% "
21 | 6A(2) | 6A(2)"

theorem toMonetaryAuthorityOfSingaporeAct_checked : Checked provisions MonetaryAuthorityOfSingaporeAct.provisions toMonetaryAuthorityOfSingaporeAct .nil :=
  checked MonetaryAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Private Security Industry Act 2007. -/
noncomputable def toPrivateSecurityIndustryAct : Tree Ref := refs% "
23(5)(b) | 2 | 2"

theorem toPrivateSecurityIndustryAct_checked : Checked provisions PrivateSecurityIndustryAct.provisions toPrivateSecurityIndustryAct .nil :=
  checked PrivateSecurityIndustryAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
21 | 21 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨118, 25, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toMonetaryAuthorityOfSingaporeAct.size + toPrivateSecurityIndustryAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toMonetaryAuthorityOfSingaporeAct_checked
#print axioms toPrivateSecurityIndustryAct_checked

end Law.CurrencyAct
