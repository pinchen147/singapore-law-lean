import Law
import Tables.InternationalFinanceCorporationAct
import Tables.ConstitutionOfTheRepublicOfSingapore
/-! International Finance Corporation Act 1968. 2020 Revised Edition. 21 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.InternationalFinanceCorporationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 7 | 7
Sch:ArtVI | 2 | 2
Sch:ArtVI(iii) | 3 | 3
Sch:ArtVI(iii) | 4 | 4
Sch:ArtVI(iii) | 5 | 5
Sch:ArtVI(iii) | 6 | 6
Sch:ArtVI(iii) | 5 | 5
Sch:ArtVI(iii) | 7 | 7
Sch:ArtVI(iii) | 8 | 8
7(1) | the Schedule | Sch
7(2) | the Schedule | Sch"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
5 | 144(1)(b) | 144(1)(b)"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch:ArtVI(iii) | III | treaty
Sch:ArtVI(iii) | 9 | treaty
Sch:ArtVI(d)(ii) | 11 | treaty
4(a) | 3 | treaty
4(a) | II | treaty
4(b) | 4 | treaty
4(b) | V | treaty
7(1) | 9 | treaty
7(1) | VI | treaty"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨32, 12, 0, 9, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toConstitutionOfTheRepublicOfSingapore.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked

end Law.InternationalFinanceCorporationAct
