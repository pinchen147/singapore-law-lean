import Law
import Tables.IseasYusofIshakInstituteAct
import Tables.PublicSectorGovernanceAct
import Tables.InterpretationAct
/-! ISEAS – Yusof Ishak Institute Act 1968. 2020 Revised Edition. 11 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.IseasYusofIshakInstituteAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 4 | 4
2 | 4 | 4
2 | 3 | 3
2 | 14 | 14
4(4) | (2) | 4(2)
4(5) | (2) | 4(2)
11(2) | (1) | 11(1)
14(5) | (3) | 14(3)
15(2) | (1) | 15(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
5A | 5 | 5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
9(2) | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

def counts : Counts := ⟨102, 11, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPublicSectorGovernanceAct.size + toInterpretationAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toInterpretationAct_checked

end Law.IseasYusofIshakInstituteAct
