import Law
import Tables.LoansInternationalBanksAct
import Tables.DevelopmentFundAct
import Tables.ConstitutionOfTheRepublicOfSingapore
/-! Loans (International Banks) Act 1958. 2020 Revised Edition. 17 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.LoansInternationalBanksAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
3(2) | (1) | 3(1)
3(3) | (1) | 3(1)
3(4) | (1) | 3(1)
4(1) | 3(1) | 3(1)
5(4) | (1) | 5(1)
5(5) | (1) | 5(1)
6 | 5(1) | 5(1)
7(1)(a) | 5(1) | 5(1)
8 | 7(1) | 7(1)
9(1)(b) | 7(1) | 7(1)
10(1) | 7(1) | 7(1)
12(1) | 3(1) | 3(1)
12(1) | 5(1) | 5(1)
12(2) | (1) | 12(1)
12(4) | (3) | 12(3)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Development Fund Act 1959. -/
noncomputable def toDevelopmentFundAct : Tree Ref := refs% "
3(2) | 3 | 3"

theorem toDevelopmentFundAct_checked : Checked provisions DevelopmentFundAct.provisions toDevelopmentFundAct .nil :=
  checked DevelopmentFundAct.sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
7(1) | 144(1)(b) | 144(1)(b)"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

def counts : Counts := ⟨42, 17, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toDevelopmentFundAct.size + toConstitutionOfTheRepublicOfSingapore.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toDevelopmentFundAct_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked

end Law.LoansInternationalBanksAct
