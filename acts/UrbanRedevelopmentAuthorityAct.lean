import Law
import Tables.UrbanRedevelopmentAuthorityAct
import Tables.JurongTownCorporationAct
import Tables.RegistrationOfDeedsAct
import Tables.PublicSectorGovernanceAct
import Tables.InterpretationAct
import Tables.StatisticsAct
import Tables.LandTitlesAct
/-! Urban Redevelopment Authority Act 1989. 2020 Revised Edition. 80 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.UrbanRedevelopmentAuthorityAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 4(2) | 4(2)
Sch1:2 | 5 | Sch1:5
Sch2 | 7 | 7
Sch3 | 29 | 29
Sch4 | 53 | 53
Sch4:3(1) | 14(1) | 14(1)
Sch4:3(2) | 14(2) | 14(2)
Sch4:3(2) | (3) | 14(3)
Sch4:4 | 13 | 13
Sch4:6(1) | 15 | 15
Sch4:7 | 45 | 45
Sch4:7 | 31 | 31
2 | 3 | 3
2 | 8(1) | 8(1)
4(2) | First | Sch1
5(3) | (2)(a) | 5(2)(a)
5(3) | (b) | 5(2)(b)
5(5) | (2) | 5(2)
7(1)(b) | Second | Sch2
7(2) | (1) | 7(1)
7(3) | (2) | 7(2)
7(3) | (1) | 7(1)
8(2) | (1) | 8(1)
13(1) | 6 | 6
13(1) | 7 | 7
13(1) | 12 | 12
13(2) | (1) | 13(1)
17(2) | (1) | 17(1)
22(3)(b) | (1) | 22(1)
23 | 22 | 22
25(3) | (2) | 25(2)
29 | Third | Sch3
31(1) | (2) | 31(2)
31(2) | (1) | 31(1)
31(3) | (1) | 31(1)
32 | 31(1) | 31(1)
34(2) | (1) | 34(1)
35(1) | 34 | 34
35(2) | 34 | 34
36(2) | 34 | 34
36(4) | 34 | 34
37 | 34 | 34
39(1) | 34 | 34
44(2) | (6) | 44(6)
44(2) | (1) | 44(1)
44(4) | (1) | 44(1)
44(5) | (1) | 44(1)
44(5)(a) | (2) | 44(2)
44(5)(b) | (2) | 44(2)
44(5)(c) | (2) | 44(2)
44(5)(d) | (2) | 44(2)
44A(2) | (1) | 44A(1)
45(1) | 44 | 44
45(1) | 44A | 44A
45(1)(a) | 44 | 44
45(1)(b) | 44 | 44
45(1)(f) | 44(7) | 44(7)
45(2) | (1) | 45(1)
53(1) | Fourth | Sch4
53(2) | Fourth | Sch4"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Jurong Town Corporation Act 1968. -/
noncomputable def toJurongTownCorporationAct : Tree Ref := refs% "
Sch4:7 | 35B | 35B
44(8)(b) | 35A | 35A
44A(1)(b) | 35A | 35A
45(1)(c) | 35B | 35B"

theorem toJurongTownCorporationAct_checked : Checked provisions JurongTownCorporationAct.provisions toJurongTownCorporationAct .nil :=
  checked JurongTownCorporationAct.sorted (by decide +kernel)

/-- To Registration of Deeds Act 1988. -/
noncomputable def toRegistrationOfDeedsAct : Tree Ref := refs% "
5(5) | 11 | 11
42(a) | 11 | 11"

theorem toRegistrationOfDeedsAct_checked : Checked provisions RegistrationOfDeedsAct.provisions toRegistrationOfDeedsAct .nil :=
  checked RegistrationOfDeedsAct.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
12(1) | 5 | 5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
27 | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Statistics Act 1973. -/
noncomputable def toStatisticsAct : Tree Ref := refs% "
31(4) | 5 | 5
45(1)(d) | 6 | 6
45(1)(d) | 6(2) | 6(2)"

theorem toStatisticsAct_checked : Checked provisions StatisticsAct.provisions toStatisticsAct .nil :=
  checked StatisticsAct.sorted (by decide +kernel)

/-- To Land Titles Act 1993. -/
noncomputable def toLandTitlesAct : Tree Ref := refs% "
42(b) | 59(3) | 59(3)"

theorem toLandTitlesAct_checked : Checked provisions LandTitlesAct.provisions toLandTitlesAct .nil :=
  checked LandTitlesAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch4:3(1) | 25(1) | earlierLaw
Sch4:3(2) | 25(2) | earlierLaw
Sch4:3(2) | (3) | earlierLaw
Sch4:4 | 24 | earlierLaw
Sch4:5 | 20 | earlierLaw
Sch4:6(1) | 26 | earlierLaw
2 | 12 | earlierVersion
31(2) | 49(3)(b) | earlierLaw"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨295, 72, 0, 8, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toJurongTownCorporationAct.size + toRegistrationOfDeedsAct.size + toPublicSectorGovernanceAct.size + toInterpretationAct.size + toStatisticsAct.size + toLandTitlesAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toJurongTownCorporationAct_checked
#print axioms toRegistrationOfDeedsAct_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toInterpretationAct_checked
#print axioms toStatisticsAct_checked
#print axioms toLandTitlesAct_checked

end Law.UrbanRedevelopmentAuthorityAct
