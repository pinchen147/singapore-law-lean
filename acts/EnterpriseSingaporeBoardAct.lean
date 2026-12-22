import Law
import Tables.EnterpriseSingaporeBoardAct
import Tables.SkillsfutureSingaporeAgencyAct
import Tables.WorkforceSingaporeAgencyAct
import Tables.PublicSectorGovernanceAct
import Tables.CompaniesAct
import Tables.MentalHealthCareAndTreatmentAct
import Tables.InterpretationAct
import Tables.PenalCode
import Tables.LimitedLiabilityPartnershipsAct
import Tables.EmploymentAct
import Tables.CommodityTradingAct
/-! Enterprise Singapore Board Act 2018. 2020 Revised Edition. 126 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.EnterpriseSingaporeBoardAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
1(2) | 67(2) | 67(2)
1(2) | 70 | 70
2 | 6(2)(i)(iv) | 6(2)(i)(iv)
2 | 3 | 3
2 | 6(2)(i)(iv) | 6(2)(i)(iv)
2 | 12(1)(a) | 12(1)(a)
2 | 14 | 14
2 | 12(1)(b) | 12(1)(b)
2 | 33 | 33
2 | 6(2)(i)(iii) | 6(2)(i)(iii)
4(3) | (2) | 4(2)
5(2) | (1) | 5(1)
6(2) | (1) | 6(1)
6(3) | (1) | 6(1)
6(3) | (2) | 6(2)
7(2) | (1) | 7(1)
7(5) | (1) | 7(1)
7(5) | (2) | 7(2)
7(5) | (4) | 7(4)
12(3) | 14(1) | 14(1)
13(1) | 9 | 9
13(1) | 10 | 10
13(1) | 11 | 11
13(2) | 20(1) | 20(1)
14(3) | 11(2) | 11(2)
15(2) | (1) | 15(1)
16(2) | (1) | 16(1)
18(1) | 20 | 20
20(1)(c) | 11(2) | 11(2)
20(1)(d) | 15 | 15
20(1)(e) | 16 | 16
24(2) | (1)(b) | 24(1)(b)
24(2) | (c) | 24(1)(c)
27(3) | (1) | 27(1)
27(4) | 17 | 17
29(2) | (1) | 29(1)
29(3) | (1) | 29(1)
29(5) | (1)(d) | 29(1)(d)
30(a) | 29 | 29
34(2) | (1) | 34(1)
37(1)(f) | 38 | 38
37(1)(h) | (a) | 37(1)(a)
37(1)(h) | (g) | 37(1)(g)
38(2) | (1) | 38(1)
39(2) | 7(1) | 7(1)
40(2) | (1) | 40(1)
43(2) | (3) | 43(3)
43(3)(a) | (2) | 43(2)
43(3)(b) | (4) | 43(4)
45(2)(c) | (1) | 45(1)
45(3) | (2)(c) | 45(2)(c)
45(4) | (2) | 45(2)
46(1)(b) | 45 | 45
46(1)(b) | 51 | 51
46(1)(c) | 45 | 45
46(2) | (1) | 46(1)
46(3) | (2) | 46(2)
46(3) | (1)(a) | 46(1)(a)
47(4) | (1) | 47(1)
47(4) | (2) | 47(2)
47(4) | (3) | 47(3)
47(5) | (4) | 47(4)
47(6) | (1) | 47(1)
47(6) | (2) | 47(2)
47(6) | (3) | 47(3)
48(3) | (1) | 48(1)
48(3) | (2) | 48(2)
49(1)(a) | (2) | 49(2)
49(1)(b) | (2) | 49(2)
49(2) | (1) | 49(1)
49(2)(a) | 47(1) | 47(1)
49(2)(c) | (b) | 49(2)(b)
50(2) | (1) | 50(1)
51(2) | (1) | 51(1)
54(3) | (2) | 54(2)
54(5) | (2) | 54(2)
55(3) | (2) | 55(2)
55(5) | (2) | 55(2)
56(5) | (1) | 56(1)
57(2) | (1) | 57(1)
59(2) | (1) | 59(1)
59(6) | (5) | 59(5)
60(2) | (1) | 60(1)
60(3) | (1) | 60(1)
60(4)(a) | (1) | 60(1)
60(4)(b) | (1) | 60(1)
61(1) | 60 | 60
61(7) | 31 | 31
63(1)(a) | 59 | 59
63(1)(a) | 60 | 60
63(1)(a) | 62 | 62
63(1)(b) | 59 | 59
63(1)(b) | 60 | 60
63(1)(b) | 62 | 62
63(2) | (1) | 63(1)
66(3) | 45 | 45
66(3) | 53 | 53
67(2) | 3 | 3
70 | 39(2) | 39(2)
70 | (a) | 39(2)(a)
70 | 5(1)(c) | 5(1)(c)
70 | (d) | 5(1)(d)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Skillsfuture Singapore Agency Act 2016. -/
noncomputable def toSkillsfutureSingaporeAgencyAct : Tree Ref := refs% "
5(1)(g) | 3 | 3"

theorem toSkillsfutureSingaporeAgencyAct_checked : Checked provisions SkillsfutureSingaporeAgencyAct.provisions toSkillsfutureSingaporeAgencyAct .nil :=
  checked SkillsfutureSingaporeAgencyAct.sorted (by decide +kernel)

/-- To Workforce Singapore Agency Act 2003. -/
noncomputable def toWorkforceSingaporeAgencyAct : Tree Ref := refs% "
5(1)(g) | 3 | 3"

theorem toWorkforceSingaporeAgencyAct_checked : Checked provisions WorkforceSingaporeAgencyAct.provisions toWorkforceSingaporeAgencyAct .nil :=
  checked WorkforceSingaporeAgencyAct.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
7(1) | 5 | 5
12(3)(b) | 4 | Part4
20(1)(f) | 1 | Part4Div1
20(1)(f) | 4 | Part4
22(4) | 4 | Part4
24(1)(b) | 4 | Part4
24(1)(b) | 4 | Part4
25(4) | 26 | 26"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
11(2)(d)(i) | 154(1) | 154(1)
11(2)(d)(ii) | 149(1) | 149(1)
11(2)(d)(ii) | 149A(1) | 149A(1)
11(2)(d)(ii) | 154(2) | 154(2)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Mental Health (Care and Treatment) Act 2008. -/
noncomputable def toMentalHealthCareAndTreatmentAct : Tree Ref := refs% "
11(2)(e) | 10 | 10"

theorem toMentalHealthCareAndTreatmentAct_checked : Checked provisions MentalHealthCareAndTreatmentAct.provisions toMentalHealthCareAndTreatmentAct .nil :=
  checked MentalHealthCareAndTreatmentAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
17(1) | 33 | 33
41 | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
54(4)(a) | 5 | Chap5
54(4)(a) | 5A | Chap5A
55(4)(a) | 5 | Chap5
55(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
54(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Employment Act 1968. -/
noncomputable def toEmploymentAct : Tree Ref := refs% "
60(5) | 18A | 18A"

theorem toEmploymentAct_checked : Checked provisions EmploymentAct.provisions toEmploymentAct .nil :=
  checked EmploymentAct.sorted (by decide +kernel)

/-- To Commodity Trading Act 1992. -/
noncomputable def toCommodityTradingAct : Tree Ref := refs% "
67(2) | 2(1) | 2(1)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toCommodityTradingActMissing : Tree Ref := refs% "
67(2) | 2(1) | 2(1) | text being amended"

theorem toCommodityTradingAct_checked : Checked provisions CommodityTradingAct.provisions toCommodityTradingAct toCommodityTradingActMissing :=
  checked CommodityTradingAct.sorted (by decide +kernel)

def counts : Counts := ⟨543, 126, 1, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toSkillsfutureSingaporeAgencyAct.size + toWorkforceSingaporeAgencyAct.size + toPublicSectorGovernanceAct.size + toCompaniesAct.size + toMentalHealthCareAndTreatmentAct.size + toInterpretationAct.size + toPenalCode.size + toLimitedLiabilityPartnershipsAct.size + toEmploymentAct.size + toCommodityTradingAct.size, toCommodityTradingActMissing.size, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toSkillsfutureSingaporeAgencyAct_checked
#print axioms toWorkforceSingaporeAgencyAct_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toCompaniesAct_checked
#print axioms toMentalHealthCareAndTreatmentAct_checked
#print axioms toInterpretationAct_checked
#print axioms toPenalCode_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toEmploymentAct_checked
#print axioms toCommodityTradingAct_checked

end Law.EnterpriseSingaporeBoardAct
