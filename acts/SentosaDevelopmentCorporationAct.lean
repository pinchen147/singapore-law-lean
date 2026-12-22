import Law
import Tables.SentosaDevelopmentCorporationAct
import Tables.PublicSectorGovernanceAct
import Tables.InterpretationAct
import Tables.LandTitlesAct
import Tables.RegistrationOfDeedsAct
/-! Sentosa Development Corporation Act 1972. 2020 Revised Edition. 31 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SentosaDevelopmentCorporationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 26 | 26
2(b) | 41 | 41
11(2) | (1) | 11(1)
19(1) | 23 | 23
20(5) | (1) | 20(1)
21(5) | (1) | 21(1)
22(3) | (1) | 22(1)
22(4) | (1) | 22(1)
22(5) | (4) | 22(4)
22(5) | (1) | 22(1)
22(6) | (4) | 22(4)
23(3) | 24 | 24
24(2) | (1) | 24(1)
24(3) | (1) | 24(1)
24(4) | (1) | 24(1)
25(1) | 24 | 24
25(2)(a) | (3) | 25(3)
25(3) | (2)(a) | 25(2)(a)
25(3)(c) | (b) | 25(3)(b)
25(4)(a)(i) | 3(6) | 3(6)
25(4)(a)(ii) | (3)(b) | 25(3)(b)
25(9) | (2) | 25(2)
28(2) | (1) | 28(1)
30(2) | (1) | 30(1)
33(2) | (1) | 33(1)
34(3) | (1) | 34(1)
40(1)(l) | 5 | Part5"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
12 | 5 | 5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
16 | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Land Titles Act 1993. -/
noncomputable def toLandTitlesAct : Tree Ref := refs% "
25(8) | 74 | 74"

theorem toLandTitlesAct_checked : Checked provisions LandTitlesAct.provisions toLandTitlesAct .nil :=
  checked LandTitlesAct.sorted (by decide +kernel)

/-- To Registration of Deeds Act 1988. -/
noncomputable def toRegistrationOfDeedsAct : Tree Ref := refs% "
25(8) | 16 | 16"

theorem toRegistrationOfDeedsAct_checked : Checked provisions RegistrationOfDeedsAct.provisions toRegistrationOfDeedsAct .nil :=
  checked RegistrationOfDeedsAct.sorted (by decide +kernel)

def counts : Counts := ⟨244, 31, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPublicSectorGovernanceAct.size + toInterpretationAct.size + toLandTitlesAct.size + toRegistrationOfDeedsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toInterpretationAct_checked
#print axioms toLandTitlesAct_checked
#print axioms toRegistrationOfDeedsAct_checked

end Law.SentosaDevelopmentCorporationAct
