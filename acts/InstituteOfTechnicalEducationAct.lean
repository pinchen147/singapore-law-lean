import Law
import Tables.InstituteOfTechnicalEducationAct
import Tables.RegistrationOfDeedsAct
import Tables.SkillsfutureSingaporeAgencyAct
import Tables.WorkforceSingaporeAgencyAct
import Tables.CompaniesAct
import Tables.PublicSectorGovernanceAct
import Tables.InterpretationAct
/-! Institute of Technical Education Act 1992. 2020 Revised Edition. 32 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.InstituteOfTechnicalEducationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 7(1) | 7(1)
2 | 7(3) | 7(3)
2 | 7(4) | 7(4)
2 | 3 | 3
4(3) | (2) | 4(2)
6(2) | (1)(f) | 6(1)(f)
10(2) | (1) | 10(1)
16(2) | (1) | 16(1)
17 | 16 | 16
17 | 19 | 19
18 | 16 | 16
19(2) | (1) | 19(1)
19(3) | (1) | 19(1)
19(4) | (1) | 19(1)
38(1) | (2) | 38(2)
38(2) | (1) | 38(1)
39(2) | (3) | 39(3)
39(2) | (1) | 39(1)
39(2) | (1) | 39(1)
39(3) | (2) | 39(2)
39(4) | (2) | 39(2)
39(5) | (1) | 39(1)
39(6)(a) | (1) | 39(1)
39(6)(b) | (1) | 39(1)
39(6)(c) | (2) | 39(2)
44(2) | (1) | 44(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Registration of Deeds Act 1988. -/
noncomputable def toRegistrationOfDeedsAct : Tree Ref := refs% "
4(3) | 11 | 11"

theorem toRegistrationOfDeedsAct_checked : Checked provisions RegistrationOfDeedsAct.provisions toRegistrationOfDeedsAct .nil :=
  checked RegistrationOfDeedsAct.sorted (by decide +kernel)

/-- To Skillsfuture Singapore Agency Act 2016. -/
noncomputable def toSkillsfutureSingaporeAgencyAct : Tree Ref := refs% "
5(c) | 3 | 3"

theorem toSkillsfutureSingaporeAgencyAct_checked : Checked provisions SkillsfutureSingaporeAgencyAct.provisions toSkillsfutureSingaporeAgencyAct .nil :=
  checked SkillsfutureSingaporeAgencyAct.sorted (by decide +kernel)

/-- To Workforce Singapore Agency Act 2003. -/
noncomputable def toWorkforceSingaporeAgencyAct : Tree Ref := refs% "
5(c) | 3 | 3"

theorem toWorkforceSingaporeAgencyAct_checked : Checked provisions WorkforceSingaporeAgencyAct.provisions toWorkforceSingaporeAgencyAct .nil :=
  checked WorkforceSingaporeAgencyAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
6(2)(a) | 4(1) | 4(1)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
14(1) | 5 | 5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
29 | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

def counts : Counts := ⟨140, 32, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toRegistrationOfDeedsAct.size + toSkillsfutureSingaporeAgencyAct.size + toWorkforceSingaporeAgencyAct.size + toCompaniesAct.size + toPublicSectorGovernanceAct.size + toInterpretationAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toRegistrationOfDeedsAct_checked
#print axioms toSkillsfutureSingaporeAgencyAct_checked
#print axioms toWorkforceSingaporeAgencyAct_checked
#print axioms toCompaniesAct_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toInterpretationAct_checked

end Law.InstituteOfTechnicalEducationAct
