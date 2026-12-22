import Law
import Tables.DefenceScienceAndTechnologyAgencyAct
import Tables.PublicSectorGovernanceAct
import Tables.InterpretationAct
import Tables.EnlistmentAct
/-! Defence Science and Technology Agency Act 2000. 2020 Revised Edition. 36 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.DefenceScienceAndTechnologyAgencyAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 5(3) | 5(3)
Sch1:8(c) | 6 | Sch1:6
Sch2 | 21 | 21
Sch2:9 | 8 | Sch2:8
Sch2:10(2) | 30 | 30
2 | 3 | 3
5(3) | First | Sch1
7(2) | (1) | 7(1)
9(2) | (1) | 9(1)
9(3) | (2) | 9(2)
11(3) | (2) | 11(2)
11(5) | (2) | 11(2)
11(5) | (4) | 11(4)
11(6) | (4) | 11(4)
17(3) | (2) | 17(2)
21 | Second | Sch2
22(2) | (1) | 22(1)
22(3) | (1) | 22(1)
23(2) | (1) | 23(1)
23(3) | (1) | 23(1)
23(4) | (1) | 23(1)
24(1) | 23 | 23
24(4) | 23 | 23
25 | 23 | 23
26 | 23 | 23
27(a) | 22 | 22
27(b) | 23 | 23
28(1)(a) | 23 | 23
29 | 23 | 23
32(2) | (1) | 32(1)
32(3) | (1) | 32(1)
32(4) | (3) | 32(3)
33(2) | (1) | 33(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
8(1) | 5 | 5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
18 | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Enlistment Act 1970. -/
noncomputable def toEnlistmentAct : Tree Ref := refs% "
23(4) | 27 | 27"

theorem toEnlistmentAct_checked : Checked provisions EnlistmentAct.provisions toEnlistmentAct .nil :=
  checked EnlistmentAct.sorted (by decide +kernel)

def counts : Counts := ⟨215, 36, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPublicSectorGovernanceAct.size + toInterpretationAct.size + toEnlistmentAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toInterpretationAct_checked
#print axioms toEnlistmentAct_checked

end Law.DefenceScienceAndTechnologyAgencyAct
