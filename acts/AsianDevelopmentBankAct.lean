import Law
import Tables.AsianDevelopmentBankAct
import Tables.ConstitutionOfTheRepublicOfSingapore
/-! Asian Development Bank Act 1966. 2020 Revised Edition. 23 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.AsianDevelopmentBankAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 9 | 9
Sch:Art50(2) | 1 | Sch:Art50(1)
5(1)(e) | 7 | 7
9(1) | the Schedule | Sch
9(1) | 56 | Sch:Art56
9(2) | the Schedule | Sch"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
6 | 144(1)(b) | 144(1)(b)
7 | 144(1)(b) | 144(1)(b)"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
4(a) | 1 | treaty
4(a) | 5 | treaty
4(b) | 2 | treaty
4(b) | 5 | treaty
4(c) | 3 | treaty
4(c) | 5 | treaty
5(1)(a) | 1 | treaty
5(1)(a) | 6 | treaty
5(1)(b) | 5 | treaty
5(1)(b) | 6 | treaty
5(1)(c) | 2 | treaty
5(1)(c) | 3 | treaty
5(1)(c) | 5 | treaty
7 | 3 | treaty
7 | 6 | treaty"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨58, 8, 0, 15, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toConstitutionOfTheRepublicOfSingapore.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked

end Law.AsianDevelopmentBankAct
