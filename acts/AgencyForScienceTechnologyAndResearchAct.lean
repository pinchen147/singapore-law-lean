import Law
import Tables.AgencyForScienceTechnologyAndResearchAct
import Tables.RegistrationOfDeedsAct
import Tables.InterpretationAct
import Tables.PublicSectorGovernanceAct
/-! Agency for Science, Technology and Research Act 1990. 2020 Revised Edition. 24 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.AgencyForScienceTechnologyAndResearchAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 5 | 5
2 | 3 | 3
4(6) | (2) | 4(2)
5(2) | The Schedule | Sch
6(3) | (1) | 6(1)
7(3) | (1) | 7(1)
11(2) | (1) | 11(1)
15(2) | (1) | 15(1)
19(2) | (1) | 19(1)
22(2) | (1) | 22(1)
22(3) | 23 | 23
22(3) | 24 | 24
22(3) | 27 | 27
23(2) | (1) | 23(1)
23(3) | (1) | 23(1)
23(4) | (1) | 23(1)
24(b) | 22 | 22
24(c) | 23 | 23
25 | 23 | 23
25 | 23 | 23"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
22(3) | 27 | 27 | spent"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Registration of Deeds Act 1988. -/
noncomputable def toRegistrationOfDeedsAct : Tree Ref := refs% "
4(6) | 11 | 11"

theorem toRegistrationOfDeedsAct_checked : Checked provisions RegistrationOfDeedsAct.provisions toRegistrationOfDeedsAct .nil :=
  checked RegistrationOfDeedsAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
12 | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
15(1) | 5 | 5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
22(3) | 3 | notHeld"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨161, 23, 1, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toRegistrationOfDeedsAct.size + toInterpretationAct.size + toPublicSectorGovernanceAct.size, ownMissing.size, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toRegistrationOfDeedsAct_checked
#print axioms toInterpretationAct_checked
#print axioms toPublicSectorGovernanceAct_checked

end Law.AgencyForScienceTechnologyAndResearchAct
