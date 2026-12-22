import Law
import Tables.JurongTownCorporationAct
import Tables.PlanningAct
import Tables.ConstitutionOfTheRepublicOfSingapore
import Tables.PublicSectorGovernanceAct
import Tables.InterpretationAct
import Tables.RegistrationOfDeedsAct
import Tables.LandTitlesAct
import Tables.UrbanRedevelopmentAuthorityAct
import Tables.StatisticsAct
import Tables.EmploymentAct
/-! Jurong Town Corporation Act 1968. 2020 Revised Edition. 78 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.JurongTownCorporationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 35(1) | 35(1)
2 | 4 | 4
2 | 3 | 3
2(b) | (a) | 2(a)
5(5) | (10) | 5(10)
12(3) | (1) | 12(1)
12(3) | (2) | 12(2)
13(1)(b) | 14 | 14
13(3)(b) | (1) | 13(1)
13(6) | (1) | 13(1)
17(1) | 24(2)(d) | 24(2)(d)
17(2) | 16 | 16
24(3) | (2)(c) | 24(2)(c)
24(3) | (d) | 24(2)(d)
27(1) | 32 | 32
27(2) | (1) | 27(1)
27(4)(a) | (3) | 27(3)
27(5) | (4) | 27(4)
27(5) | (3) | 27(3)
35(1)(a) | the Schedule | Sch
35(2) | (1)(b) | 35(1)(b)
35A(2) | (6) | 35A(6)
35A(2) | (1) | 35A(1)
35A(4) | (1) | 35A(1)
35A(5) | (1) | 35A(1)
35A(5)(a) | (2) | 35A(2)
35A(5)(b) | (2) | 35A(2)
35A(5)(c) | (2) | 35A(2)
35A(5)(d) | (2) | 35A(2)
35B(2) | (1) | 35B(1)
35C(1) | 35A | 35A
35C(1) | 35B | 35B
35C(1)(a) | 35A | 35A
35C(1)(b) | 35A | 35A
35C(1)(e) | 35A(7) | 35A(7)
35C(2) | (1)(a) | 35C(1)(a)
35C(3) | (1) | 35C(1)
35C(3) | (2) | 35C(2)
35C(4) | (1) | 35C(1)
35C(4) | 35A | 35A
35C(4) | 35B | 35B
35D(b) | 35A(1) | 35A(1)
36(h) | 41(1) | 41(1)
37(2) | (1) | 37(1)
37(3)(a) | (1) | 37(1)
37(3)(b) | (1) | 37(1)
39(1) | 38 | 38
40(a) | 37 | 37
41(2)(a) | 37 | 37
41(2)(a) | 38 | 38
41(2)(a) | 40 | 40
41(2)(b) | 37 | 37
41(2)(b) | 38 | 38
41(2)(b) | 40 | 40
41(3) | (2) | 41(2)
57(a) | 63 | 63
58(1) | 57 | 57
59(1) | 60 | 60
60 | 57 | 57
60 | 59 | 59
61(2) | (1) | 61(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Planning Act 1998. -/
noncomputable def toPlanningAct : Tree Ref := refs% "
2(c) | 6 | 6"

theorem toPlanningAct_checked : Checked provisions PlanningAct.provisions toPlanningAct .nil :=
  checked PlanningAct.sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
4 | 22A(1)(b) | 22A(1)(b)
5(1)(b) | 22A(1)(b) | 22A(1)(b)
5(10) | 22A(1)(b) | 22A(1)(b)
7(1) | 22A | 22A
7(2) | 22A | 22A
16(2) | 22B | 22B"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
6(1) | 5 | 5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
26 | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Registration of Deeds Act 1988. -/
noncomputable def toRegistrationOfDeedsAct : Tree Ref := refs% "
31(a) | 11 | 11"

theorem toRegistrationOfDeedsAct_checked : Checked provisions RegistrationOfDeedsAct.provisions toRegistrationOfDeedsAct .nil :=
  checked RegistrationOfDeedsAct.sorted (by decide +kernel)

/-- To Land Titles Act 1993. -/
noncomputable def toLandTitlesAct : Tree Ref := refs% "
31(b) | 59 | 59"

theorem toLandTitlesAct_checked : Checked provisions LandTitlesAct.provisions toLandTitlesAct .nil :=
  checked LandTitlesAct.sorted (by decide +kernel)

/-- To Urban Redevelopment Authority Act 1989. -/
noncomputable def toUrbanRedevelopmentAuthorityAct : Tree Ref := refs% "
35B(1)(b)(i) | 44 | 44
35B(1)(b)(ii) | 31 | 31
35C(1)(c) | 44A | 44A"

theorem toUrbanRedevelopmentAuthorityAct_checked : Checked provisions UrbanRedevelopmentAuthorityAct.provisions toUrbanRedevelopmentAuthorityAct .nil :=
  checked UrbanRedevelopmentAuthorityAct.sorted (by decide +kernel)

/-- To Statistics Act 1973. -/
noncomputable def toStatisticsAct : Tree Ref := refs% "
35C(1)(d) | 6 | 6
35C(1)(d) | 6(2) | 6(2)"

theorem toStatisticsAct_checked : Checked provisions StatisticsAct.provisions toStatisticsAct .nil :=
  checked StatisticsAct.sorted (by decide +kernel)

/-- To Employment Act 1968. -/
noncomputable def toEmploymentAct : Tree Ref := refs% "
38(5) | 18A | 18A"

theorem toEmploymentAct_checked : Checked provisions EmploymentAct.provisions toEmploymentAct .nil :=
  checked EmploymentAct.sorted (by decide +kernel)

def counts : Counts := ⟨340, 78, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPlanningAct.size + toConstitutionOfTheRepublicOfSingapore.size + toPublicSectorGovernanceAct.size + toInterpretationAct.size + toRegistrationOfDeedsAct.size + toLandTitlesAct.size + toUrbanRedevelopmentAuthorityAct.size + toStatisticsAct.size + toEmploymentAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPlanningAct_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toInterpretationAct_checked
#print axioms toRegistrationOfDeedsAct_checked
#print axioms toLandTitlesAct_checked
#print axioms toUrbanRedevelopmentAuthorityAct_checked
#print axioms toStatisticsAct_checked
#print axioms toEmploymentAct_checked

end Law.JurongTownCorporationAct
