import Law
import Tables.HealthSciencesAuthorityAct
import Tables.PublicSectorGovernanceAct
import Tables.InterpretationAct
/-! Health Sciences Authority Act 2001. 2020 Revised Edition. 25 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.HealthSciencesAuthorityAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 30(1) | 30(1)
Sch | 31(1) | 31(1)
Sch | 34 | 34
Sch | 35(4) | 35(4)
Sch | 42 | 42
2 | 3 | 3
2 | 8 | 8
2 | 8 | 8
20(a) | 30 | 30
30(1) | the Schedule | Sch
30(2) | (1) | 30(1)
30(3) | (1) | 30(1)
31(1) | the Schedule | Sch
31(2) | (1) | 31(1)
31(3) | (1) | 31(1)
32(1) | 31 | 31
32(4) | 31 | 31
33 | 31 | 31
34 | the Schedule | Sch
34 | 31 | 31
35(4) | the Schedule | Sch
39(2) | (1) | 39(1)
42 | the Schedule | Sch"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
11(2) | 5 | 5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
25 | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

def counts : Counts := ⟨145, 25, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPublicSectorGovernanceAct.size + toInterpretationAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toInterpretationAct_checked

end Law.HealthSciencesAuthorityAct
