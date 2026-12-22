import Law
import Tables.StatutoryCorporationsContributionsToConsolidatedFundAct
import Tables.ConstitutionOfTheRepublicOfSingapore
/-! Statutory Corporations (Contributions to Consolidated Fund) Act 1989. 2020 Revised Edition. 7 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.StatutoryCorporationsContributionsToConsolidatedFundAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
Sch | 3 | 3
Sch | 4 | 4
2 | the Schedule | Sch
3 | the Schedule | Sch
4 | the Schedule | Sch"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
2 | 145 | 145"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

def counts : Counts := ⟨56, 7, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toConstitutionOfTheRepublicOfSingapore.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked

end Law.StatutoryCorporationsContributionsToConsolidatedFundAct
