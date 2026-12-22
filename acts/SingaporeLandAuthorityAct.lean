import Law
import Tables.SingaporeLandAuthorityAct
import Tables.BoundariesAndSurveyMapsAct
import Tables.LandAcquisitionAct
import Tables.LandTitlesAct
import Tables.LandTitlesStrataAct
import Tables.ResidentialPropertyAct
import Tables.StateLandsEncroachmentsAct
import Tables.PublicSectorGovernanceAct
import Tables.InterpretationAct
/-! Singapore Land Authority Act 2001. 2020 Revised Edition. 67 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SingaporeLandAuthorityAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 5(2) | 5(2)
Sch1:10 | 1 | Sch1:1
Sch1:10 | 11 | Sch1:11
Sch3 | 31(1) | 31(1)
Sch3 | 34 | 34
2 | 3 | 3
5(2) | First | Sch1
8(1) | 7 | 7
8(2) | (1) | 8(1)
8(3)(a)(i) | (1) | 8(1)
8(3)(a)(ii) | (1) | 8(1)
8(3)(a)(iii) | (1) | 8(1)
8(3)(b) | (1) | 8(1)
10(2) | (1) | 10(1)
10(3) | (2) | 10(2)
14(a) | 19 | 19
15(g) | (c) | 15(c)
15(g) | (f) | 15(f)
17(3) | (2) | 17(2)
31(1) | Third | Sch3
31(2)(b) | (1) | 31(1)
32(2) | (1) | 32(1)
32(3) | (5) | 32(5)
34(1) | Third | Sch3
34(3) | Third | Sch3
34(4) | Third | Sch3
35(2) | (1) | 35(1)
36(2) | (1) | 36(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Boundaries and Survey Maps Act 1998. -/
noncomputable def toBoundariesAndSurveyMapsAct : Tree Ref := refs% "
Sch3:1 | 8 | 8
Sch3:1 | 11 | 11
Sch3:1 | 20 | 20"

theorem toBoundariesAndSurveyMapsAct_checked : Checked provisions BoundariesAndSurveyMapsAct.provisions toBoundariesAndSurveyMapsAct .nil :=
  checked BoundariesAndSurveyMapsAct.sorted (by decide +kernel)

/-- To Land Acquisition Act 1966. -/
noncomputable def toLandAcquisitionAct : Tree Ref := refs% "
Sch3:2 | 46 | 46"

theorem toLandAcquisitionAct_checked : Checked provisions LandAcquisitionAct.provisions toLandAcquisitionAct .nil :=
  checked LandAcquisitionAct.sorted (by decide +kernel)

/-- To Land Titles Act 1993. -/
noncomputable def toLandTitlesAct : Tree Ref := refs% "
Sch3:3 | 7 | 7
Sch3:3 | 27 | 27
Sch3:3 | 59 | 59
Sch3:3 | 169 | 169"

theorem toLandTitlesAct_checked : Checked provisions LandTitlesAct.provisions toLandTitlesAct .nil :=
  checked LandTitlesAct.sorted (by decide +kernel)

/-- To Land Titles (Strata) Act 1967. -/
noncomputable def toLandTitlesStrataAct : Tree Ref := refs% "
Sch3:4 | 7 | 7
Sch3:4 | 15 | 15
Sch3:4 | 37 | 37
Sch3:4 | 41 | 41
Sch3:4 | 42 | 42
Sch3:4 | 43 | 43
Sch3:4 | 49 | 49
Sch3:4 | 54 | 54
Sch3:4 | 62 | 62
Sch3:4 | 65 | 65
Sch3:4 | 66 | 66
Sch3:4 | 67 | 67
Sch3:4 | 81 | 81
Sch3:4 | 82 | 82
Sch3:4 | 111 | 111
Sch3:4 | 113 | 113
Sch3:4 | 120 | 120"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toLandTitlesStrataActMissing : Tree Ref := refs% "
Sch3:4 | 7 | 7 | fault
Sch3:4 | 37 | 37 | fault
Sch3:4 | 41 | 41 | fault
Sch3:4 | 42 | 42 | fault
Sch3:4 | 43 | 43 | fault
Sch3:4 | 49 | 49 | fault
Sch3:4 | 54 | 54 | fault
Sch3:4 | 62 | 62 | fault
Sch3:4 | 65 | 65 | fault
Sch3:4 | 66 | 66 | fault
Sch3:4 | 67 | 67 | fault
Sch3:4 | 111 | 111 | fault
Sch3:4 | 113 | 113 | fault
Sch3:4 | 120 | 120 | fault"

theorem toLandTitlesStrataAct_checked : Checked provisions LandTitlesStrataAct.provisions toLandTitlesStrataAct toLandTitlesStrataActMissing :=
  checked LandTitlesStrataAct.sorted (by decide +kernel)

/-- To Residential Property Act 1976. -/
noncomputable def toResidentialPropertyAct : Tree Ref := refs% "
Sch3:5 | 4 | 4
Sch3:5 | 9 | 9
Sch3:5 | 10 | 10
Sch3:5 | 11 | 11
Sch3:5 | 16 | 16
Sch3:5 | 23 | 23
Sch3:5 | 25 | 25
Sch3:5 | 35 | 35
Sch3:5 | 36 | 36"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toResidentialPropertyActMissing : Tree Ref := refs% "
Sch3:5 | 35 | 35 | fault"

theorem toResidentialPropertyAct_checked : Checked provisions ResidentialPropertyAct.provisions toResidentialPropertyAct toResidentialPropertyActMissing :=
  checked ResidentialPropertyAct.sorted (by decide +kernel)

/-- To State Lands Encroachments Act 1883. -/
noncomputable def toStateLandsEncroachmentsAct : Tree Ref := refs% "
Sch3:6 | 7 | 7
Sch3:6 | 13 | 13
Sch3:6 | 14 | 14"

theorem toStateLandsEncroachmentsAct_checked : Checked provisions StateLandsEncroachmentsAct.provisions toStateLandsEncroachmentsAct .nil :=
  checked StateLandsEncroachmentsAct.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
9(1) | 5 | 5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
18 | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

def counts : Counts := ⟨237, 67, 15, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toBoundariesAndSurveyMapsAct.size + toLandAcquisitionAct.size + toLandTitlesAct.size + toLandTitlesStrataAct.size + toResidentialPropertyAct.size + toStateLandsEncroachmentsAct.size + toPublicSectorGovernanceAct.size + toInterpretationAct.size, toLandTitlesStrataActMissing.size + toResidentialPropertyActMissing.size, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toBoundariesAndSurveyMapsAct_checked
#print axioms toLandAcquisitionAct_checked
#print axioms toLandTitlesAct_checked
#print axioms toLandTitlesStrataAct_checked
#print axioms toResidentialPropertyAct_checked
#print axioms toStateLandsEncroachmentsAct_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toInterpretationAct_checked

end Law.SingaporeLandAuthorityAct
