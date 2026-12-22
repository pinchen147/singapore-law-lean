import Law
import Tables.SingaporeSportsCouncilAct
import Tables.PublicSectorGovernanceAct
import Tables.InterpretationAct
/-! Singapore Sports Council Act 1973. 2020 Revised Edition. 18 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SingaporeSportsCouncilAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 22 | 22
Sch:3(5) | (4) | Sch:3(4)
2 | 4A(1)(a) | 4A(1)(a)
2 | 3 | 3
2 | 4A(1)(b) | 4A(1)(b)
4(5) | (4) | 4(4)
12(2) | (1) | 12(1)
16(3) | (1) | 16(1)
16(3) | 12 | 12
16(4) | (1) | 16(1)
16(4) | 12 | 12
16(6) | 12 | 12
17 | 12 | 12
19(a) | 11 | 11
20(2)(b) | (1) | 20(1)
22 | the Schedule | Sch"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
10(1) | 5 | 5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
21(3) | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

def counts : Counts := ⟨142, 18, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPublicSectorGovernanceAct.size + toInterpretationAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toInterpretationAct_checked

end Law.SingaporeSportsCouncilAct
