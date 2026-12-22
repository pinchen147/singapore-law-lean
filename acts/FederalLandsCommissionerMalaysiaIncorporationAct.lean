import Law
import Tables.FederalLandsCommissionerMalaysiaIncorporationAct
import Tables.RegistrationOfDeedsAct
/-! Federal Lands Commissioner, Malaysia (Incorporation) Act 1959. 2020 Revised Edition. 2 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.FederalLandsCommissionerMalaysiaIncorporationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
5(2) | (1) | 5(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Registration of Deeds Act 1988. -/
noncomputable def toRegistrationOfDeedsAct : Tree Ref := refs% "
5(2) | 11 | 11"

theorem toRegistrationOfDeedsAct_checked : Checked provisions RegistrationOfDeedsAct.provisions toRegistrationOfDeedsAct .nil :=
  checked RegistrationOfDeedsAct.sorted (by decide +kernel)

def counts : Counts := ⟨17, 2, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toRegistrationOfDeedsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toRegistrationOfDeedsAct_checked

end Law.FederalLandsCommissionerMalaysiaIncorporationAct
