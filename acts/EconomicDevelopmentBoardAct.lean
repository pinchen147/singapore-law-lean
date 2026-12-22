import Law
import Tables.EconomicDevelopmentBoardAct
import Tables.RegistrationOfDeedsAct
import Tables.PublicSectorGovernanceAct
import Tables.InterpretationAct
import Tables.LandTitlesAct
/-! Economic Development Board Act 1961. 2020 Revised Edition. 38 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.EconomicDevelopmentBoardAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 5(11) | 5(11)
Sch:7(4) | (1) | Sch:7(1)
2 | 3 | 3
5(4) | (1)(b) | 5(1)(b)
5(11) | The Schedule | Sch
6(1)(b) | (a) | 6(1)(a)
12(2)(c) | (1) | 12(1)
12(3) | (2) | 12(2)
18(2) | (1) | 18(1)
18(4) | (3) | 18(3)
18(4) | (1) | 18(1)
19(2) | (1) | 19(1)
19(4) | (1) | 19(1)
21(2) | (1) | 21(1)
21(3) | (1)(a) | 21(1)(a)
21(3) | (c) | 21(1)(c)
21(4) | (1)(b) | 21(1)(b)
21(5) | (3) | 21(3)
21(5) | (4) | 21(4)
21(6) | (3) | 21(3)
21(7) | (4) | 21(4)
21(7) | (6) | 21(6)
21(9) | (8) | 21(8)
21(10) | (9)(c) | 21(9)(c)
21(11) | (13) | 21(13)
21(13) | (9) | 21(9)
21(13) | (10) | 21(10)
22 | 19 | 19
22 | 20 | 20
22 | 21 | 21
23(2) | (1) | 23(1)
27B(4) | (1) | 27B(1)
27B(4) | (2) | 27B(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Registration of Deeds Act 1988. -/
noncomputable def toRegistrationOfDeedsAct : Tree Ref := refs% "
Sch:7(4) | 11 | 11
26(a) | 11 | 11"

theorem toRegistrationOfDeedsAct_checked : Checked provisions RegistrationOfDeedsAct.provisions toRegistrationOfDeedsAct .nil :=
  checked RegistrationOfDeedsAct.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
7(1) | 5 | 5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
18(2)(q) | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Land Titles Act 1993. -/
noncomputable def toLandTitlesAct : Tree Ref := refs% "
26(b) | 59(3) | 59(3)"

theorem toLandTitlesAct_checked : Checked provisions LandTitlesAct.provisions toLandTitlesAct .nil :=
  checked LandTitlesAct.sorted (by decide +kernel)

def counts : Counts := ⟨223, 38, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toRegistrationOfDeedsAct.size + toPublicSectorGovernanceAct.size + toInterpretationAct.size + toLandTitlesAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toRegistrationOfDeedsAct_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toInterpretationAct_checked
#print axioms toLandTitlesAct_checked

end Law.EconomicDevelopmentBoardAct
