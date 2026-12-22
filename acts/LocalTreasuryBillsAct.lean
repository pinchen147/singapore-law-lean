import Law
import Tables.LocalTreasuryBillsAct
import Tables.GovernmentSecuritiesAct
import Tables.ConstitutionOfTheRepublicOfSingapore
/-! Local Treasury Bills Act 1923. 2020 Revised Edition. 11 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.LocalTreasuryBillsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
3(3) | (2) | 3(2)
8(2) | (1) | 8(1)
9(2) | (1) | 9(1)
10(1) | 9 | 9
10(2)(a) | 9 | 9
10(2)(b) | 9 | 9
10(4) | 9 | 9
10(5) | 9 | 9
12(2) | (1) | 12(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Government Securities Act 1992. -/
noncomputable def toGovernmentSecuritiesAct : Tree Ref := refs% "
2(b) | 2 | Part2"

theorem toGovernmentSecuritiesAct_checked : Checked provisions GovernmentSecuritiesAct.provisions toGovernmentSecuritiesAct .nil :=
  checked GovernmentSecuritiesAct.sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
3(1) | 144(1)(a) | 144(1)(a)"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

def counts : Counts := ⟨52, 11, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toGovernmentSecuritiesAct.size + toConstitutionOfTheRepublicOfSingapore.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toGovernmentSecuritiesAct_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked

end Law.LocalTreasuryBillsAct
