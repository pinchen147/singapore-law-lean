import Law
import Tables.InternationalDevelopmentAssociationAct
import Tables.ConstitutionOfTheRepublicOfSingapore
/-! International Development Association Act 2002. 2020 Revised Edition. 13 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.InternationalDevelopmentAssociationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 8 | 8
4(1) | (2) | 4(2)
5(1) | 4 | 4
5(2) | (1) | 5(1)
6(1) | 4 | 4
6(2) | (1) | 6(1)
8(1) | the Schedule | Sch
8(3) | the Schedule | Sch
8(3) | the Schedule | Sch"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
5(1) | 144(1) | 144(1)
6(1) | 144(1)(b) | 144(1)(b)"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
8(2) | 9 | treaty
8(2) | VIII | treaty"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨40, 11, 0, 2, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toConstitutionOfTheRepublicOfSingapore.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked

end Law.InternationalDevelopmentAssociationAct
