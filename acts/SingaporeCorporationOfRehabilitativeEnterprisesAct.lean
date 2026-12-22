import Law
import Tables.SingaporeCorporationOfRehabilitativeEnterprisesAct
import Tables.PublicSectorGovernanceAct
import Tables.PrisonsAct
import Tables.InterpretationAct
import Tables.RegistrationOfDeedsAct
/-! Singapore Corporation of Rehabilitative Enterprises Act 1975. 2020 Revised Edition. 23 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SingaporeCorporationOfRehabilitativeEnterprisesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 4(1) | 4(1)
2 | 3(1) | 3(1)
2 | 4(1) | 4(1)
10(3) | (1) | 10(1)
10(4) | (1) | 10(1)
10(5) | (1) | 10(1)
11(1)(a) | 10(1) | 10(1)
11(2) | (1) | 11(1)
11(3) | (1) | 11(1)
12 | 10(1) | 10(1)
12 | 11 | 11
13 | 10(1) | 10(1)
14(1) | 11 | 11
14(2) | 11(1) | 11(1)
17(3) | (2) | 17(2)
17(5) | (4) | 17(4)
26(3) | (2) | 26(2)
35(4) | (2) | 35(2)
36(2) | (1) | 36(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
9(1) | 5 | 5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Prisons Act 1933. -/
noncomputable def toPrisonsAct : Tree Ref := refs% "
15(e) | 67 | 67"

theorem toPrisonsAct_checked : Checked provisions PrisonsAct.provisions toPrisonsAct .nil :=
  checked PrisonsAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
29 | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Registration of Deeds Act 1988. -/
noncomputable def toRegistrationOfDeedsAct : Tree Ref := refs% "
35(4) | 11 | 11"

theorem toRegistrationOfDeedsAct_checked : Checked provisions RegistrationOfDeedsAct.provisions toRegistrationOfDeedsAct .nil :=
  checked RegistrationOfDeedsAct.sorted (by decide +kernel)

def counts : Counts := ⟨113, 23, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPublicSectorGovernanceAct.size + toPrisonsAct.size + toInterpretationAct.size + toRegistrationOfDeedsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toPrisonsAct_checked
#print axioms toInterpretationAct_checked
#print axioms toRegistrationOfDeedsAct_checked

end Law.SingaporeCorporationOfRehabilitativeEnterprisesAct
