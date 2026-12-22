import Law
import Tables.LandSurveyorsAct
import Tables.BoundariesAndSurveyMapsAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.ArchitectsAct
import Tables.ProfessionalEngineersAct
import Tables.CompaniesAct
import Tables.InterpretationAct
/-! Land Surveyors Act 1991. 2020 Revised Edition. 126 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.LandSurveyorsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(b) | 12 | 12
2(b) | 4 | 4
2(b) | 14 | 14
2(b) | 24(1) | 24(1)
2(b) | 17 | 17
2(a) | 15 | 15
2(c) | 9(1)(c) | 9(1)(c)
2(c) | 9(1)(b) | 9(1)(b)
2(c) | 9(1)(a) | 9(1)(a)
2(c) | 12 | 12
2(b) | (a)(ii) | 2(a)(ii)
3(3) | (2) | 3(2)
4(4) | (2) | 4(2)
4(5)(c) | (4) | 4(4)
4(6) | (5) | 4(5)
4(8) | (2) | 4(2)
6(3) | (2) | 6(2)
7(1)(c) | 12 | 12
9(1)(b) | 15(3)(a) | 15(3)(a)
9(2) | (1) | 9(1)
10(4)(c) | (a) | 10(4)(a)
10(4)(c) | (b) | 10(4)(b)
10(5) | (1) | 10(1)
10(5) | (2) | 10(2)
10(5) | (4) | 10(4)
11 | 10(2)(a) | 10(2)(a)
12(2) | (1) | 12(1)
15(2) | (1) | 15(1)
15(2) | 12 | 12
15(3)(c) | (4) | 15(4)
15(4)(d) | (3)(a) | 15(3)(a)
15(5) | (1) | 15(1)
15(6) | (9) | 15(9)
15(9) | 25 | 25
16(1) | 15(4) | 15(4)
16(2) | (1) | 16(1)
17(1)(e) | 21 | 21
17(1)(e) | 38 | 38
17(4)(e) | 21 | 21
17(4)(e) | 38 | 38
17(9) | (1) | 17(1)
17(9)(a) | (b) | 17(9)(b)
17(9)(b) | (1) | 17(1)
18(2) | 21 | 21
18(2) | 38 | 38
18(3) | (1) | 18(1)
18(3) | (2) | 18(2)
18(3)(b) | (1) | 18(1)
18(3)(b) | (2) | 18(2)
18(4) | (1) | 18(1)
18(4) | (2) | 18(2)
19(1)(a) | 17(1) | 17(1)
19(1)(a) | (2) | 17(2)
19(1)(a) | (4) | 17(4)
19(1)(c) | 17(1)(d)(ii) | 17(1)(d)(ii)
19(1)(c) | (2)(c)(iii) | 17(2)(c)(iii)
24(1) | 7(2) | 7(2)
24(2) | 25 | 25
24(2) | 27 | 27
24(4)(a) | 25 | 25
24(4)(a) | 27 | 27
25(1)(b) | 12 | 12
25(1)(c) | 12 | 12
25(1)(g) | 27(1)(f) | 27(1)(f)
25(1)(g) | 27 | 27
25(1)(j) | (2)(a) | 25(2)(a)
25(1)(j) | (c) | 25(2)(c)
25(3) | (1) | 25(1)
25(3) | (2) | 25(2)
25(4) | (2)(a) | 25(2)(a)
25(7) | (1)(g) | 25(1)(g)
26(1)(b) | 25 | 25
26(3) | (2) | 26(2)
26(5) | (6) | 26(6)
26(6) | (2) | 26(2)
27(1) | (3) | 27(3)
27(1)(a) | 18 | 18
27(1)(b) | 17(1) | 17(1)
27(1)(b) | (2) | 17(2)
27(1)(d) | 17(4) | 17(4)
27(1)(g) | 19 | 19
27(1)(g) | 20 | 20
27(1)(g) | 21 | 21
27(1)(j) | (2) | 27(2)
27(3) | (1) | 27(1)
27(3) | (2) | 27(2)
27(7) | (6)(b) | 27(6)(b)
28(a) | 25 | 25
28(b) | 27 | 27
28(c) | 25(2) | 25(2)
28(c) | 27(2) | 27(2)
29 | 4 | Part4
30(1) | 25 | 25
30(1) | 27 | 27
31 | 25 | 25
31 | 27 | 27
31 | 28 | 28
32(1)(a) | 25 | 25
32(1)(b) | 27 | 27
32(1)(c) | 25(2) | 25(2)
32(1)(c) | 27(2) | 27(2)
32(2) | (1) | 32(1)
32(3) | (1) | 32(1)
32(3)(a) | 31 | 31
34(c) | (a) | 34(a)
34(c) | (b) | 34(b)
38(2) | (1) | 38(1)
38(2)(g)(iv) | (i) | 38(2)(g)(i)
38(2)(g)(iv) | (ii) | 38(2)(g)(ii)
38(2)(g)(iv) | (iii) | 38(2)(g)(iii)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Boundaries and Survey Maps Act 1998. -/
noncomputable def toBoundariesAndSurveyMapsAct : Tree Ref := refs% "
2(b) | 3(1) | 3(1)
25(1)(k) | 16(4) | 16(4)
27(1)(k) | 16(4) | 16(4)"

theorem toBoundariesAndSurveyMapsAct_checked : Checked provisions BoundariesAndSurveyMapsAct.provisions toBoundariesAndSurveyMapsAct .nil :=
  checked BoundariesAndSurveyMapsAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
2(b) | 4(1) | 4(1)
2(b) | 2(1) | 2(1)
17(4)(a) | 19(1) | 19(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Architects Act 1991. -/
noncomputable def toArchitectsAct : Tree Ref := refs% "
2(b) | 18 | 18"

theorem toArchitectsAct_checked : Checked provisions ArchitectsAct.provisions toArchitectsAct .nil :=
  checked ArchitectsAct.sorted (by decide +kernel)

/-- To Professional Engineers Act 1991. -/
noncomputable def toProfessionalEngineersAct : Tree Ref := refs% "
2(c) | 28 | 28"

theorem toProfessionalEngineersAct_checked : Checked provisions ProfessionalEngineersAct.provisions toProfessionalEngineersAct .nil :=
  checked ProfessionalEngineersAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
20(1) | 162 | 162
20(1) | 163 | 163
20(1) | 197 | 197
20(2)(a) | 162 | 162
20(2)(a) | 163 | 163
20(2)(b) | 197 | 197
20(2)(b) | 197(2) | 197(2)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
33(4) | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

def counts : Counts := ⟨343, 126, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toBoundariesAndSurveyMapsAct.size + toLimitedLiabilityPartnershipsAct.size + toArchitectsAct.size + toProfessionalEngineersAct.size + toCompaniesAct.size + toInterpretationAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toBoundariesAndSurveyMapsAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toArchitectsAct_checked
#print axioms toProfessionalEngineersAct_checked
#print axioms toCompaniesAct_checked
#print axioms toInterpretationAct_checked

end Law.LandSurveyorsAct
