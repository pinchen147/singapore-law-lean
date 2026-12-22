import Law
import Tables.PublicServiceCommissionAndLegalServiceCommissionAct
import Tables.ConstitutionOfTheRepublicOfSingapore
/-! Public Service Commission and Legal Service Commission Act 1956. 2020 Revised Edition. 2 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PublicServiceCommissionAndLegalServiceCommissionAct

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
8 | 110D | 110D
8 | 111AA | 111AA"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toConstitutionOfTheRepublicOfSingaporeMissing : Tree Ref := refs% "
8 | 111AA | 111AA | not started"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore toConstitutionOfTheRepublicOfSingaporeMissing :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

def counts : Counts := ⟨12, 2, 1, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, toConstitutionOfTheRepublicOfSingapore.size, toConstitutionOfTheRepublicOfSingaporeMissing.size, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms toConstitutionOfTheRepublicOfSingapore_checked

end Law.PublicServiceCommissionAndLegalServiceCommissionAct
