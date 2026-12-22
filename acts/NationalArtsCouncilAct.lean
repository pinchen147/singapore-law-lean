import Law
import Tables.NationalArtsCouncilAct
import Tables.PublicSectorGovernanceAct
import Tables.InterpretationAct
/-! National Arts Council Act 1991. 2020 Revised Edition. 44 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.NationalArtsCouncilAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 4(2) | 4(2)
Sch1:2(1) | (3) | Sch1:2(3)
Sch1:2(3)(b) | 6 | Sch1:6
Sch1:2(3)(c) | 7 | Sch1:7
Sch1:2(3)(d) | 8 | Sch1:8
Sch2 | 14 | 14
Sch3 | 20(2) | 20(2)
Sch3:1 | 20 | 20
Sch3:2 | 20 | 20
Sch3:3 | 20 | 20
Sch3:4 | 20 | 20
Sch3:5 | 20 | 20
Sch3:6 | 20 | 20
2 | 3(1) | Sch1:3(1)
2 | First | Sch1
2 | 3 | 3
2 | 3(1) | Sch1:3(1)
2 | First | Sch1
2 | 13 | 13
4(2) | First | Sch1
6(2) | (1) | 6(1)
12(1)(a) | 15 | 15
13(1)(a) | 15(a) | 15(a)
13(4) | 12(2) | 12(2)
13(4) | (3) | 12(3)
14 | Second | Sch2
16 | 15(a) | 15(a)
18(2) | (1) | 18(1)
19(1)(a) | 18 | 18
19(1)(b) | 18 | 18
19(2) | 18 | 18
19(4) | 18(1)(b) | 18(1)(b)
20(1) | 18 | 18
20(2) | (1) | 20(1)
20(2) | Third | Sch3
20(3) | 18 | 18
20(4) | 18 | 18
21 | 18 | 18
22(1) | 18 | 18
23 | 18 | 18"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
9(1) | 5 | 5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
12(3) | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
2 | 3 | notHeld
2 | 4 | notHeld"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨165, 42, 0, 2, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPublicSectorGovernanceAct.size + toInterpretationAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toInterpretationAct_checked

end Law.NationalArtsCouncilAct
