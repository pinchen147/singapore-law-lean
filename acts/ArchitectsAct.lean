import Law
import Tables.ArchitectsAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.ProfessionalEngineersAct
import Tables.LandSurveyorsAct
import Tables.CompaniesAct
import Tables.PenalCode
import Tables.InterpretationAct
/-! Architects Act 1991. 2020 Revised Edition. 267 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ArchitectsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(b) | 20(1) | 20(1)
2(c) | 20(2) | 20(2)
2(d) | 20(3) | 20(3)
2(e) | 20(4) | 20(4)
2(e) | 4 | 4
2(e) | 17 | 17
2(e) | 31C | 31C
2(e) | 30 | 30
2(e) | 27 | 27
2(e) | 20 | 20
2(b) | 6A(2) | 6A(2)
2(a) | 18 | 18
2(c) | 8(1)(a) | 8(1)(a)
2(c) | 8(1)(e) | 8(1)(e)
2(c) | 8(1)(d) | 8(1)(d)
2(c) | 15(1) | 15(1)
2(c) | (2A) | 15(2A)
2(c) | 38 | 38
3(4) | (3) | 3(3)
4A(1)(c)(ii) | (2) | 4A(2)
4A(2) | (1)(c) | 4A(1)(c)
4A(2) | (1)(c) | 4A(1)(c)
4A(3) | (1)(c) | 4A(1)(c)
4A(3A) | (1)(c) | 4A(1)(c)
4A(4) | (1)(c) | 4A(1)(c)
4A(4) | (2) | 4A(2)
4A(5) | (1)(d) | 4A(1)(d)
4A(5) | (e) | 4A(1)(e)
4A(6) | (1)(d) | 4A(1)(d)
4A(6) | (2) | 4A(2)
4B(1) | 4A(1)(c) | 4A(1)(c)
4B(2) | (1) | 4B(1)
4C(1)(a) | 4A(1)(c) | 4A(1)(c)
4C(1)(a) | 4A(2) | 4A(2)
4C(1)(b) | 4A(1)(d) | 4A(1)(d)
4C(2) | (1) | 4C(1)
4C(3) | (1) | 4C(1)
4E(1)(c) | 4D | 4D
5(3) | (2) | 5(2)
6(a) | 8(1) | 8(1)
8(1)(a) | 15(1) | 15(1)
8(1)(a) | (2A) | 15(2A)
8(1)(b) | 15A | 15A
8(1)(c) | 15(3) | 15(3)
8(1)(d) | 18(3)(a) | 18(3)(a)
8(2) | (1) | 8(1)
9(2)(c) | 8(1) | 8(1)
9(5) | (4) | 9(4)
10(1)(b) | (a) | 10(1)(a)
10(1)(c) | 36 | 36
10(2) | 3(4) | 3(4)
10(2A) | (2) | 10(2)
10(4) | (3)(b) | 10(3)(b)
10(5)(b)(i) | (a) | 10(5)(a)
10(5A) | (5) | 10(5)
10(5A) | (5)(a)(i) | 10(5)(a)(i)
10(5A) | (iii) | 10(5)(a)(iii)
10(6) | (1) | 10(1)
10(6) | (2) | 10(2)
10(6) | (3) | 10(3)
10(6) | (5) | 10(5)
10(7) | (6) | 10(6)
10(7)(a) | (6) | 10(6)
10(7)(a) | (1) | 10(1)
10(7)(a) | (2) | 10(2)
10(7)(a) | (3) | 10(3)
10(7)(a) | (5) | 10(5)
11(2) | 10 | 10
11(2) | 10 | 10
12(2) | (1) | 12(1)
12(2) | (1A) | 12(1A)
13 | 3(4) | 3(4)
15(2) | (1)(a) | 15(1)(a)
15(2) | (b) | 15(1)(b)
15(2) | (c) | 15(1)(c)
15(2A) | (1) | 15(1)
15(2A) | (2) | 15(2)
15(2B) | (1) | 15(1)
15(2B) | (2A) | 15(2A)
15(3) | (2) | 15(2)
15(5) | (1) | 15(1)
15A(1) | 6A(2) | 6A(2)
15A(2) | 6A(2) | 6A(2)
15A(3) | (2) | 15A(2)
17A(a) | 8(1) | 8(1)
17B(2) | 7 | Part7
17B(2)(b) | 15 | 15
17B(2)(c)(i) | 31B(1)(a) | 31B(1)(a)
17B(2)(c)(i) | 31A(d) | 31A(d)
17B(2)(c)(i) | 31B(1)(c) | 31B(1)(c)
17B(2)(c)(ii) | 31G(2)(c) | 31G(2)(c)
17B(2)(c)(ii) | (3) | 31G(3)
17B(2)(c)(ii) | 31G(2)(e) | 31G(2)(e)
17B(2)(c)(iii) | 15(2B) | 15(2B)
17B(3) | (2) | 17B(2)
17B(4) | (2) | 17B(2)
17B(6) | (5) | 17B(5)
17B(7) | (8) | 17B(8)
17B(7) | (5) | 17B(5)
17B(8) | (5) | 17B(5)
17C(1) | 31G(2)(a) | 31G(2)(a)
17C(1) | 31H | 31H
17C(2) | 4 | Part4
18(2) | (1) | 18(1)
18(2) | 15 | 15
18(3)(c) | (4) | 18(4)
18(4)(d) | (3) | 18(3)
18(4)(h) | 15(1)(a) | 15(1)(a)
18(4)(h) | (b) | 15(1)(b)
18(4)(h) | (c) | 15(1)(c)
18(4)(i) | 15(3) | 15(3)
18(4)(j)(i) | 31B(1)(a) | 31B(1)(a)
18(4)(j)(i) | 31A(d) | 31A(d)
18(4)(j)(i) | 31B(1)(c) | 31B(1)(c)
18(4)(j)(ii) | 31G(2)(c) | 31G(2)(c)
18(4)(j)(ii) | (3) | 31G(3)
18(4)(j)(ii) | 31G(2)(e) | 31G(2)(e)
18(4)(j)(iii) | 15(2B) | 15(2B)
18(5) | (1) | 18(1)
18(6) | (9) | 18(9)
18(8) | (7) | 18(7)
18(9) | 17B(2) | 17B(2)
18(9) | 31G(2)(a) | 31G(2)(a)
19(l) | 18(4) | 18(4)
19(2) | (1) | 19(1)
20(1)(e) | 24 | 24
20(4)(f) | 24 | 24
20(9) | (1) | 20(1)
20(9) | (2) | 20(2)
20(9)(a) | (b) | 20(9)(b)
20(9)(b) | (1) | 20(1)
20(9)(b) | (2) | 20(2)
21(2) | 24 | 24
21(4) | (1) | 21(1)
21(4) | (2) | 21(2)
21(4) | (3) | 21(3)
21(4) | (1) | 21(1)
21(4) | (2) | 21(2)
21(4) | (3) | 21(3)
21(5) | (1) | 21(1)
21(5) | (2) | 21(2)
21(5) | (3) | 21(3)
22(1)(a) | 20(1) | 20(1)
22(1)(a) | (2) | 20(2)
22(1)(a) | (4) | 20(4)
22(1)(c) | 20(1)(d)(ii) | 20(1)(d)(ii)
22(1)(c) | (2)(c)(iii) | 20(2)(c)(iii)
23(2) | (1) | 23(1)
26A(1) | (3) | 26A(3)
26A(1)(a) | 21 | 21
26A(1)(b) | 20(1) | 20(1)
26A(1)(b) | (2) | 20(2)
26A(1)(d) | 20(4) | 20(4)
26A(1)(h) | 22 | 22
26A(1)(h) | 23 | 23
26A(1)(h) | 24 | 24
26A(1)(h) | 21 | 21
26A(1)(j) | (2) | 26A(2)
26A(3) | (1) | 26A(1)
26A(3) | (2) | 26A(2)
26A(7) | (6)(b) | 26A(6)(b)
26B(1)(a) | 26A | 26A
26B(1)(b) | 26A(2) | 26A(2)
26B(2) | 26A | 26A
26B(3) | 26A(6)(a) | 26A(6)(a)
27(1) | 30 | 30
28(e) | 26A(1)(f) | 26A(1)(f)
28(e) | 26A(2) | 26A(2)
29(1) | (3) | 29(3)
29(1) | 28 | 28
29(3) | 7B(2) | 7B(2)
29(7) | (6)(b) | 29(6)(b)
29(7) | (c) | 29(6)(c)
30(1)(c) | 28 | 28
30(2) | 29(4)(b) | 29(4)(b)
31(2)(a) | (1) | 31(1)
31B(2)(a) | 31A(b) | 31A(b)
31B(2)(b) | 31A(d) | 31A(d)
31B(4) | 31A(b) | 31A(b)
31B(4) | (d) | 31A(d)
31B(5) | 31A(a) | 31A(a)
31B(5) | (b) | 31A(b)
31B(5) | (d) | 31A(d)
31B(6) | (4) | 31B(4)
31B(6) | (5) | 31B(5)
31C(1)(a) | 31B | 31B
31C(1)(b) | 29(6)(b) | 29(6)(b)
31D(1) | 29(4)(b) | 29(4)(b)
31F(2)(a) | (1) | 31F(1)
31G(1)(e) | 26A(1)(f) | 26A(1)(f)
31G(1)(e) | 26A(2) | 26A(2)
31G(1)(e) | (2) | 31G(2)
31G(2) | (1) | 31G(1)
31G(3) | (2) | 31G(2)
31G(4) | (1)(a) | 31G(1)(a)
31G(4) | (e) | 31G(1)(e)
31G(5) | (3) | 31G(3)
31G(7) | (8) | 31G(8)
31G(7) | (2) | 31G(2)
31G(8) | (2)(a) | 31G(2)(a)
31G(8) | (b) | 31G(2)(b)
31G(9) | (8) | 31G(8)
31G(10) | (2)(b) | 31G(2)(b)
31G(11) | (1)(e) | 31G(1)(e)
31G(13) | (2) | 31G(2)
31H(1) | 31G(2) | 31G(2)
31H(1) | (3) | 31G(3)
31H(1) | (4) | 31G(4)
31H(3) | 31G(2) | 31G(2)
31H(3) | (3) | 31G(3)
31H(3) | (4) | 31G(4)
31H(4) | 31G | 31G
31H(4) | 31G(2) | 31G(2)
31H(4) | (3) | 31G(3)
31K(2) | (1) | 31K(1)
31K(2)(a)(iii) | (i) | 31K(2)(a)(i)
31K(2)(a)(iii) | (ii) | 31K(2)(a)(ii)
31K(5) | (4) | 31K(4)
31K(5)(c) | (1) | 31K(1)
31K(6)(a) | (2) | 31K(2)
31K(6)(a) | (4) | 31K(4)
31K(6)(b) | (2) | 31K(2)
34(c) | (a) | 34(a)
34(c) | (b) | 34(b)
35(3) | (2) | 35(2)
35(5) | (2) | 35(2)
35A(3) | (2) | 35A(2)
35A(5) | (2) | 35A(2)
38(2) | (1) | 38(1)
38(2)(d) | 8(1) | 8(1)
38(2)(f)(iv) | (i) | 38(2)(f)(i)
38(2)(f)(iv) | (iii) | 38(2)(f)(iii)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
19(2) | (1) | 19(1) | text lost by the parser
29(3) | 7B(2) | 7B(2) | text lost by the parser"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
2(e) | 4(1) | 4(1)
2(b) | 2(1) | 2(1)
20(4)(a) | 19(1) | 19(1)
35(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Professional Engineers Act 1991. -/
noncomputable def toProfessionalEngineersAct : Tree Ref := refs% "
2(b) | 28 | 28
20(1)(c)(ii)(B) | 13 | 13
20(2)(b)(iv)(B) | 13 | 13"

theorem toProfessionalEngineersAct_checked : Checked provisions ProfessionalEngineersAct.provisions toProfessionalEngineersAct .nil :=
  checked ProfessionalEngineersAct.sorted (by decide +kernel)

/-- To Land Surveyors Act 1991. -/
noncomputable def toLandSurveyorsAct : Tree Ref := refs% "
2(c) | 15 | 15
20(1)(c)(ii)(C) | 9 | 9
20(2)(b)(iv)(C) | 9 | 9"

theorem toLandSurveyorsAct_checked : Checked provisions LandSurveyorsAct.provisions toLandSurveyorsAct .nil :=
  checked LandSurveyorsAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
23(1) | 162 | 162
23(1) | 163 | 163
23(1) | 197 | 197
23(2)(a) | 162 | 162
23(2)(a) | 163 | 163
23(2)(b) | 197 | 197
23(2)(b) | 197(2) | 197(2)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
31F(9) | 172 | 172
31F(9) | 175 | 175
31F(9) | 177 | 177
31F(9) | 179 | 179
31F(9) | 182 | 182
31F(9) | 228 | 228
31F(9) | 193 | 193
31F(9) | 228 | 228
35(4)(a) | 5 | Chap5
35(4)(a) | 5A | Chap5A
35A(4)(a) | 5 | Chap5
35A(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
32(4) | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
10(7)(b) | (6) | earlierVersion
10(7)(b) | (1) | earlierVersion
10(7)(b) | (2) | earlierVersion
10(7)(b) | (3) | earlierVersion
10(7)(b) | (5) | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨622, 262, 2, 5, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toLimitedLiabilityPartnershipsAct.size + toProfessionalEngineersAct.size + toLandSurveyorsAct.size + toCompaniesAct.size + toPenalCode.size + toInterpretationAct.size, ownMissing.size, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toProfessionalEngineersAct_checked
#print axioms toLandSurveyorsAct_checked
#print axioms toCompaniesAct_checked
#print axioms toPenalCode_checked
#print axioms toInterpretationAct_checked

end Law.ArchitectsAct
