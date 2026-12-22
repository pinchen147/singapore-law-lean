import Law
import Tables.SingaporeTotalisatorBoardAct
import Tables.PublicSectorGovernanceAct
import Tables.InterpretationAct
/-! Singapore Totalisator Board Act 1987. 2020 Revised Edition. 22 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SingaporeTotalisatorBoardAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 7(2) | 7(2)
Sch:15 | 10 | Sch:10
2(b)(v) | 3 | 3
5(2) | 24 | 24
5(2) | 4 | 4
7(2) | The Schedule | Sch
9(1) | (2) | 9(2)
10(2) | (1) | 10(1)
15(1)(b) | 24 | 24
15(3) | 4(1)(f) | 4(1)(f)
15(3) | (1) | 15(1)
16 | 15(1)(b) | 15(1)(b)
16 | 15(2) | 15(2)
18(a) | 4(1)(f) | 4(1)(f)
18(b) | 4(1)(f) | 4(1)(f)
19 | 4(1)(f) | 4(1)(f)
19 | 24 | 24
19(e) | 15 | 15
20 | 19 | 19
24(2) | (1) | 24(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
6 | 5 | 5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
11 | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

def counts : Counts := ⟨151, 22, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPublicSectorGovernanceAct.size + toInterpretationAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toInterpretationAct_checked

end Law.SingaporeTotalisatorBoardAct
