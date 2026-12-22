import Law
import Tables.SingaporeBusinessFederationAct
import Tables.CompaniesAct
import Tables.SocietiesAct
/-! Singapore Business Federation Act 2001. 2020 Revised Edition. 14 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SingaporeBusinessFederationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 4(1)(a) | 4(1)(a)
4(1)(a) | the Schedule | Sch
4(2) | the Schedule | Sch
5(2)(a) | (1) | 5(1)
5(2)(b) | (1)(a) | 5(1)(a)
8(3) | (2) | 8(2)
8(5) | 13 | 13
9(3)(a) | (2) | 9(2)
12(2) | (1) | 12(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2 | 2 | Part11Div2
2 | 11 | Part11
2 | 1 | Part3Div1
2 | 3 | Part3"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Societies Act 1966. -/
noncomputable def toSocietiesAct : Tree Ref := refs% "
2 | 11(3) | 11(3)"

theorem toSocietiesAct_checked : Checked provisions SocietiesAct.provisions toSocietiesAct .nil :=
  checked SocietiesAct.sorted (by decide +kernel)

def counts : Counts := ⟨73, 14, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCompaniesAct.size + toSocietiesAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCompaniesAct_checked
#print axioms toSocietiesAct_checked

end Law.SingaporeBusinessFederationAct
