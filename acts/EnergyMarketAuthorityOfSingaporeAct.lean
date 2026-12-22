import Law
import Tables.EnergyMarketAuthorityOfSingaporeAct
import Tables.RegistrationOfDeedsAct
import Tables.PublicUtilitiesAct
import Tables.PublicSectorGovernanceAct
import Tables.InterpretationAct
/-! Energy Market Authority of Singapore Act 2001. 2020 Revised Edition. 25 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.EnergyMarketAuthorityOfSingaporeAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 5 | 5
Sch1:7 | 1 | Sch1:1
Sch1:7 | 8 | Sch1:8
Sch1:9(4) | (1) | Sch1:9(1)
Sch1:13(1) | (2) | Sch1:13(2)
Sch2 | 7(1) | 7(1)
2 | 3 | 3
5(2) | First | Sch1
7(1) | Second | Sch2
8(2) | (1) | 8(1)
8(3) | (1) | 8(1)
8(4) | (1) | 8(1)
8(4) | (2) | 8(2)
21(2) | (1) | 21(1)
22(2) | (1) | 22(1)
23(1) | 22 | 22
23(2) | 22 | 22
24 | 22 | 22
25(1) | 22 | 22
27(2)(b) | (1) | 27(1)
28(2) | (1) | 28(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Registration of Deeds Act 1988. -/
noncomputable def toRegistrationOfDeedsAct : Tree Ref := refs% "
Sch1:9(4) | 11 | 11"

theorem toRegistrationOfDeedsAct_checked : Checked provisions RegistrationOfDeedsAct.provisions toRegistrationOfDeedsAct .nil :=
  checked RegistrationOfDeedsAct.sorted (by decide +kernel)

/-- To Public Utilities Act 2001. -/
noncomputable def toPublicUtilitiesAct : Tree Ref := refs% "
2 | 3 | 3"

theorem toPublicUtilitiesAct_checked : Checked provisions PublicUtilitiesAct.provisions toPublicUtilitiesAct .nil :=
  checked PublicUtilitiesAct.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
8(1) | 5 | 5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
15 | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

def counts : Counts := ⟨163, 25, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toRegistrationOfDeedsAct.size + toPublicUtilitiesAct.size + toPublicSectorGovernanceAct.size + toInterpretationAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toRegistrationOfDeedsAct_checked
#print axioms toPublicUtilitiesAct_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toInterpretationAct_checked

end Law.EnergyMarketAuthorityOfSingaporeAct
