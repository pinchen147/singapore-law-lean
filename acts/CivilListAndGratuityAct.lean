import Law
import Tables.CivilListAndGratuityAct
import Tables.ConstitutionOfTheRepublicOfSingapore
/-! Civil List and Gratuity Act 1970. 2020 Revised Edition. 21 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CivilListAndGratuityAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
Sch | 4 | 4
Sch | 5(1) | 5(1)
Sch | (3) | 5(3)
Sch | 6 | 6
Sch | 7 | 7
2(1) | the Schedule | Sch
2(2) | the Schedule | Sch
2(3) | the Schedule | Sch
2(4) | the Schedule | Sch
2(5) | the Schedule | Sch
3 | 2 | 2
4 | the Schedule | Sch
5(1) | 2 | 2
5(1) | the Schedule | Sch
5(3) | the Schedule | Sch
6 | 2 | 2
6 | the Schedule | Sch
7 | the Schedule | Sch"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
2(3) | 22N | 22N
2(3) | 22O | 22O"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

def counts : Counts := ⟨30, 21, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toConstitutionOfTheRepublicOfSingapore.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked

end Law.CivilListAndGratuityAct
