import Law
import Tables.HomeAffairsUniformedServicesSuperannuationAct
import Tables.PoliceForceAct
import Tables.ConstitutionOfTheRepublicOfSingapore
import Tables.PreventionOfCorruptionAct
import Tables.FinancialProcedureAct
import Tables.SecuritiesAndFuturesAct
/-! Home Affairs Uniformed Services Superannuation Act 2001. 2020 Revised Edition. 70 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.HomeAffairsUniformedServicesSuperannuationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 23(1) | 23(1)
2 | 19 | 19
2 | 3 | Part3
2 | 2 | Part2
2 | 19 | 19
3(2) | (1) | 3(1)
3(3) | (1) | 3(1)
4(1) | (3) | 4(3)
4(2) | (3) | 4(3)
4(2) | 3(1) | 3(1)
4(2) | (1) | 4(1)
4(2)(a) | (1)(a) | 4(1)(a)
4(2)(b) | (1)(b) | 4(1)(b)
6(3) | (1) | 6(1)
6(4) | (2) | 6(2)
8(4) | (3) | 8(3)
8(6) | (4) | 8(4)
9(2) | (1) | 9(1)
9(2) | (1) | 9(1)
9(3) | (1) | 9(1)
9(3) | 8 | 8
12(2) | 4(1)(a) | 4(1)(a)
12(3) | (1)(a) | 12(1)(a)
12(3) | (b) | 12(1)(b)
12(3) | (2) | 12(2)
12(6) | 26 | 26
12(7) | (1)(c) | 12(1)(c)
13(1) | (2) | 13(2)
13(2)(b) | 12(2) | 12(2)
14(1) | 19 | 19
15(3) | (2) | 15(2)
16(1) | (2) | 16(2)
16(2) | (1) | 16(1)
16(2)(a) | 4(1)(a) | 4(1)(a)
20(1)(b) | 2 | Part2
20(4) | (2)(a) | 20(2)(a)
20(4) | (b) | 20(2)(b)
21(1)(d) | 20(2) | 20(2)
21(2) | (1) | 21(1)
21(3) | (1) | 21(1)
21(3) | (1)(d) | 21(1)(d)
21(4) | (3) | 21(3)
21(4) | (1) | 21(1)
21(5) | (1) | 21(1)
21(5) | (3) | 21(3)
21(6) | (3) | 21(3)
22(1)(a) | 21 | 21
23(2) | (1) | 23(1)
23(2) | 2 | Part2
23(4) | (3) | 23(3)
24(2) | (3) | 24(3)
24(4) | (3) | 24(3)
25(2) | (1) | 25(1)
25(2) | 12(1)(a) | 12(1)(a)
25(3) | (1) | 25(1)
25(3) | 12(1)(a) | 12(1)(a)
25(4) | (1) | 25(1)
25(4) | (2) | 25(2)
25(4) | (3) | 25(3)
25(4) | (2) | 25(2)
25(5) | (2) | 25(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Police Force Act 2004. -/
noncomputable def toPoliceForceAct : Tree Ref := refs% "
2 | 8 | Part8"

theorem toPoliceForceAct_checked : Checked provisions PoliceForceAct.provisions toPoliceForceAct .nil :=
  checked PoliceForceAct.sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
6(2) | 113 | 113"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

/-- To Prevention of Corruption Act 1960. -/
noncomputable def toPreventionOfCorruptionAct : Tree Ref := refs% "
13(1) | 4F(2) | 4F(2)
16(2)(b) | 4A(4)(a) | 4A(4)(a)"

theorem toPreventionOfCorruptionAct_checked : Checked provisions PreventionOfCorruptionAct.provisions toPreventionOfCorruptionAct .nil :=
  checked PreventionOfCorruptionAct.sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
15(1) | 7(3) | 7(3)
19(6) | 20 | 20
22(2)(b) | 20 | 20"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

/-- To Securities and Futures Act 2001. -/
noncomputable def toSecuritiesAndFuturesAct : Tree Ref := refs% "
15(4) | 2(1) | 2(1)"

theorem toSecuritiesAndFuturesAct_checked : Checked provisions SecuritiesAndFuturesAct.provisions toSecuritiesAndFuturesAct .nil :=
  checked SecuritiesAndFuturesAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
4(1) | 3(1) | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨169, 69, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPoliceForceAct.size + toConstitutionOfTheRepublicOfSingapore.size + toPreventionOfCorruptionAct.size + toFinancialProcedureAct.size + toSecuritiesAndFuturesAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPoliceForceAct_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked
#print axioms toPreventionOfCorruptionAct_checked
#print axioms toFinancialProcedureAct_checked
#print axioms toSecuritiesAndFuturesAct_checked

end Law.HomeAffairsUniformedServicesSuperannuationAct
