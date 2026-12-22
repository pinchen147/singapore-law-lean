import Law
import Tables.DevelopmentalInvestmentFundAct
import Tables.FinancialProcedureAct
import Tables.ConstitutionOfTheRepublicOfSingapore
/-! Developmental Investment Fund Act 2000. 2020 Revised Edition. 33 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.DevelopmentalInvestmentFundAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(d) | (a) | 2(a)
2(d) | (b) | 2(b)
2(d) | (c) | 2(c)
2(d) | 3 | 3
2(d) | 6(1) | 6(1)
2(d) | 15 | 15
3(3) | (1)(d) | 3(1)(d)
4(1)(d) | (a) | 4(1)(a)
4(1)(d) | (b) | 4(1)(b)
4(1)(d) | (c) | 4(1)(c)
4(1)(e) | 7 | 7
4(2) | (1)(a) | 4(1)(a)
4(2) | (b) | 4(1)(b)
4(2) | (c) | 4(1)(c)
5(1) | 6(1) | 6(1)
5(2) | 6(1) | 6(1)
6(2) | (1) | 6(1)
6(2)(c) | (1) | 6(1)
7(1) | 6(1) | 6(1)
8(2) | 6(1) | 6(1)
9(1) | 6(1) | 6(1)
9(2) | 6(1) | 6(1)
10(2) | (1) | 10(1)
14(1) | (2) | 14(2)
17(2) | (1) | 17(1)
17(2) | 6(1) | 6(1)
17(3) | 6(1) | 6(1)
17(4) | (3) | 17(3)
18(b) | 6(1) | 6(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
4(2) | 7(3) | 7(3)
15(3) | 7(3) | 7(3)
17(4)(a) | 20 | 20"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
10(2) | 144 | 144"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

def counts : Counts := ⟨82, 33, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toFinancialProcedureAct.size + toConstitutionOfTheRepublicOfSingapore.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toFinancialProcedureAct_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked

end Law.DevelopmentalInvestmentFundAct
