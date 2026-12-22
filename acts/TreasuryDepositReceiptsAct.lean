import Law
import Tables.TreasuryDepositReceiptsAct
import Tables.ConstitutionOfTheRepublicOfSingapore
/-! Treasury Deposit Receipts Act 1960. 2020 Revised Edition. 7 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.TreasuryDepositReceiptsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 5 | 5
2 | 3 | 3
2 | 5 | 5
4 | 3 | 3
4 | 8 | 8
5 | the Schedule | Sch"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
3(1) | 144(1)(a) | 144(1)(a)"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

def counts : Counts := ⟨21, 7, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toConstitutionOfTheRepublicOfSingapore.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked

end Law.TreasuryDepositReceiptsAct
