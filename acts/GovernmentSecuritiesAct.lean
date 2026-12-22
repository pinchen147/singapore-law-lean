import Law
import Tables.GovernmentSecuritiesAct
import Tables.FinancialProcedureAct
import Tables.ConstitutionOfTheRepublicOfSingapore
import Tables.BankingAct
/-! Government Securities Act 1992. 2020 Revised Edition. 83 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.GovernmentSecuritiesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 27 | 27
2 | 4 | Part4
2 | 5 | Part5
2 | 2 | Part2
2 | 7A | Part7A
2 | 25 | 25
2 | 4 | Part4
4(2) | (1) | 4(1)
11(2) | (1) | 11(1)
19(2) | (1) | 19(1)
20(1) | 19 | 19
20(2)(a) | 19 | 19
20(2)(b) | 19 | 19
20(4) | 19 | 19
20(5) | 19 | 19
22(2) | (1) | 22(1)
23(1) | (2) | 23(2)
24(1) | (2) | 24(2)
24(1) | 24A | 24A
24(2) | 11A | 11A
24(3) | (1) | 24(1)
24A(2) | (1) | 24A(1)
24A(4) | 24(3) | 24(3)
24A(4) | (4) | 24(4)
27(3) | (2) | 27(2)
29A(1)(a) | 30 | 30
29A(1)(b) | 24A | 24A
29A(2)(b) | (1) | 29A(1)
29A(3) | (2) | 29A(2)
29A(4)(a) | (3) | 29A(3)
29A(4)(b) | (1) | 29A(1)
29A(6) | (1) | 29A(1)
29B(2) | (1) | 29B(1)
29B(3) | (4) | 29B(4)
29B(3) | (5) | 29B(5)
29B(3) | (6) | 29B(6)
29B(5) | (4)(c) | 29B(4)(c)
29B(6) | (4)(c) | 29B(4)(c)
29C(2) | (1) | 29C(1)
29C(2)(a) | 29A(1) | 29A(1)
29D(1)(b) | 29C | 29C
29D(1)(i) | 29A(1) | 29A(1)
29D(3) | 29C | 29C
29D(3) | (2) | 29D(2)
29D(4) | (3) | 29D(3)
29D(5) | (1) | 29D(1)
29D(5) | (2) | 29D(2)
29D(5) | (3) | 29D(3)
29D(6) | (1) | 29D(1)
29D(6) | (2) | 29D(2)
29D(6) | (3) | 29D(3)
29D(7) | (8) | 29D(8)
29D(7) | (9) | 29D(9)
29D(7) | (1) | 29D(1)
29D(7) | (2) | 29D(2)
29D(7) | (3) | 29D(3)
29D(9) | (2) | 29D(2)
29D(10) | (3) | 29D(3)
29E(1)(a) | 29B | 29B
29E(1)(b) | 29C | 29C
29E(1)(c) | 29D(1) | 29D(1)
29E(1)(c) | (2) | 29D(2)
29E(1)(c) | (3) | 29D(3)
29E(2)(a) | 29D | 29D
29E(3) | (4) | 29E(4)
29F(1) | 29A(1) | 29A(1)
29F(1)(a) | 29B | 29B
29F(1)(b) | 29C | 29C
29F(2)(a) | 29A(1) | 29A(1)
29F(2)(b) | (a) | 29F(2)(a)
29F(2)(c)(ii) | (4) | 29F(4)
29F(6) | (2) | 29F(2)
29F(6) | (5) | 29F(5)
31(1)(f) | 4 | Part4
31(1)(g) | 7A | Part7A"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
4(1) | 7(3) | 7(3)
8 | 6 | 6
8 | 13 | 13
11A(3) | 7 | 7
25(3) | 7(3) | 7(3)"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
11(1) | 144(1)(a) | 144(1)(a)"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

/-- To Banking Act 1970. -/
noncomputable def toBankingAct : Tree Ref := refs% "
31(1)(f) | 75B | 75B"

theorem toBankingAct_checked : Checked provisions BankingAct.provisions toBankingAct .nil :=
  checked BankingAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
29 | 3 | notHeld"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨246, 82, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toFinancialProcedureAct.size + toConstitutionOfTheRepublicOfSingapore.size + toBankingAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toFinancialProcedureAct_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked
#print axioms toBankingAct_checked

end Law.GovernmentSecuritiesAct
