import Law
import Tables.ProfessionalEngineersAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.ArchitectsAct
import Tables.LandSurveyorsAct
import Tables.CompaniesAct
import Tables.PenalCode
import Tables.InterpretationAct
import Tables.FinancialProcedureAct
/-! Professional Engineers Act 1991. 2020 Revised Edition. 240 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ProfessionalEngineersAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 20(2) | 20(2)
Sch | (3) | 20(3)
2(b) | 4 | 4
2(b) | 24 | 24
2(b) | 46 | 46
2(b) | 42 | 42
2(b) | 39 | 39
2(b) | 30 | 30
2(a) | 30(1) | 30(1)
2(b) | 30(2) | 30(2)
2(c) | 30(3) | 30(3)
2(d) | 30(4) | 30(4)
2(a) | 28 | 28
2(e) | 13(1)(d) | 13(1)(d)
2(e) | 13(1)(c) | 13(1)(c)
2(e) | 13(1)(a) | 13(1)(a)
2(e) | 21 | 21
2(e) | 61 | 61
2(e) | 22 | 22
4(2)(c)(ii) | (4) | 4(4)
4(4) | (2)(c) | 4(2)(c)
4(4) | (2)(c) | 4(2)(c)
4(5) | (2)(c) | 4(2)(c)
4(5) | (4) | 4(4)
4(6) | (2)(c) | 4(2)(c)
4(6) | (4) | 4(4)
4(7) | (2)(c) | 4(2)(c)
4(8) | (2)(c) | 4(2)(c)
4(9) | (2)(d) | 4(2)(d)
4(9) | (e) | 4(2)(e)
4(10) | (2)(d) | 4(2)(d)
4(10) | (4) | 4(4)
5(1) | 4(2)(c) | 4(2)(c)
5(2) | (1) | 5(1)
6(1)(a) | 4(2)(c) | 4(2)(c)
6(1)(a) | 4(4) | 4(4)
6(1)(b) | 4(2)(d) | 4(2)(d)
6(2) | (1) | 6(1)
6(3) | (1) | 6(1)
8(1)(c) | 7 | 7
11(a) | 13(1) | 13(1)
13(1)(b) | 22 | 22
13(1)(c) | 28(3)(a) | 28(3)(a)
13(1)(e) | 15(1)(c) | 15(1)(c)
14(6) | (5) | 14(5)
15(1)(b) | (a) | 15(1)(a)
15(1)(c) | (a) | 15(1)(a)
15(2) | (1)(c) | 15(1)(c)
15(3) | 3(2) | 3(2)
15(5) | (1)(c) | 15(1)(c)
15(7) | (6) | 15(6)
15(8)(a)(ii)(A) | (i) | 15(8)(a)(i)
15(8)(b)(i) | (a)(i) | 15(8)(a)(i)
15(8)(b)(i) | (ii) | 15(8)(a)(ii)
15(8)(b)(iii) | (1)(c) | 15(1)(c)
15(9) | (8) | 15(8)
15(9)(a) | (8)(a) | 15(8)(a)
15(10) | (1) | 15(1)
15(10) | (3) | 15(3)
15(10) | (4) | 15(4)
15(10) | (6) | 15(6)
15(10) | (8) | 15(8)
15(11) | (10) | 15(10)
15(11)(a) | (10) | 15(10)
15(11)(a) | (1) | 15(1)
15(11)(a) | (3) | 15(3)
15(11)(a) | (4) | 15(4)
15(11)(a) | (6) | 15(6)
15(11)(a) | (8) | 15(8)
16(2) | (1) | 16(1)
17(2) | (1) | 17(1)
18(2) | 15 | 15
19 | 3(2) | 3(2)
20(2) | the Schedule | Sch
20(3) | the Schedule | Sch
21(2) | (1)(a) | 21(1)(a)
21(2) | (b) | 21(1)(b)
21(2)(b) | (1) | 21(1)
21(3) | (2) | 21(2)
26(2) | 7 | Part7
26(2)(b) | 21 | 21
26(2)(c) | 50(2)(c) | 50(2)(c)
26(2)(c) | (e) | 50(2)(e)
26(3) | (2) | 26(2)
26(4) | (2) | 26(2)
26(6) | (5) | 26(5)
26(7) | (8) | 26(8)
26(7) | (5) | 26(5)
26(8) | (5) | 26(5)
27(1) | 50(2)(a) | 50(2)(a)
27(1) | 51 | 51
27(2) | 4 | Part4
27(3) | (2) | 27(2)
27(3) | 26(1) | 26(1)
27(3) | 4 | Part4
28(2) | (1) | 28(1)
28(2) | 21 | 21
28(3)(c) | (4) | 28(4)
28(4)(d) | (3) | 28(3)
28(5) | (1) | 28(1)
28(6) | (8) | 28(8)
28(8) | 26(2) | 26(2)
28(8) | 50(2)(a) | 50(2)(a)
29(1) | 28(4) | 28(4)
29(2) | (1) | 29(1)
30(1)(e) | 34 | 34
30(4)(e) | 34 | 34
30(9) | (1) | 30(1)
30(9) | (2) | 30(2)
30(9)(a) | (b) | 30(9)(b)
30(9)(b) | (1) | 30(1)
30(9)(b) | (2) | 30(2)
31(2) | 34 | 34
31(3) | (1) | 31(1)
31(3) | (2) | 31(2)
31(3) | (1) | 31(1)
31(3) | (2) | 31(2)
31(4) | (1) | 31(1)
31(4) | (2) | 31(2)
32(1)(a) | 30(1) | 30(1)
32(1)(a) | (2) | 30(2)
32(1)(a) | (4) | 30(4)
32(1)(c) | 30(1)(d)(ii) | 30(1)(d)(ii)
32(1)(c) | (2)(c)(iii) | 30(2)(c)(iii)
37(1) | (4) | 37(4)
37(1)(a) | 31 | 31
37(1)(b) | 30(1) | 30(1)
37(1)(b) | (2) | 30(2)
37(1)(d) | 30(4) | 30(4)
37(1)(h) | 32 | 32
37(1)(h) | 33 | 33
37(1)(h) | 34 | 34
37(1)(j) | (2) | 37(2)
37(3) | (2)(b) | 37(2)(b)
37(4) | (1) | 37(1)
37(4) | (2) | 37(2)
37(8) | (7)(b) | 37(7)(b)
38(1)(a) | 37 | 37
38(1)(b) | 37(2) | 37(2)
38(2) | 37 | 37
38(3) | 37(7)(a) | 37(7)(a)
39(1) | 42 | 42
40(e) | 37(1)(f) | 37(1)(f)
40(e) | 37(2) | 37(2)
41(1) | (3) | 41(3)
41(1) | 40 | 40
41(3) | 26(2) | 26(2)
41(7) | (6)(b) | 41(6)(b)
41(7) | (c) | 41(6)(c)
42(1)(c) | 40 | 40
42(2) | 41(4)(b) | 41(4)(b)
43(2)(a) | (1) | 43(1)
45(2)(a) | 44(b) | 44(b)
45(2)(b) | 44(d) | 44(d)
45(4) | 44(b) | 44(b)
45(4) | (d) | 44(d)
45(5) | 44(a) | 44(a)
45(5) | (b) | 44(b)
45(5) | (d) | 44(d)
45(6) | (4) | 45(4)
45(6) | (5) | 45(5)
46(1)(a) | 45 | 45
46(1)(b) | 41(6)(b) | 41(6)(b)
47(1) | 41(4)(b) | 41(4)(b)
49(2)(a) | (1) | 49(1)
50(1)(e) | 37(1)(f) | 37(1)(f)
50(1)(e) | 37(2) | 37(2)
50(1)(e) | (2) | 50(2)
50(2) | (1) | 50(1)
50(3) | (2) | 50(2)
50(4) | (1)(a) | 50(1)(a)
50(4) | (e) | 50(1)(e)
50(5) | (3) | 50(3)
50(7) | (8) | 50(8)
50(7) | (2) | 50(2)
50(8) | (2)(a) | 50(2)(a)
50(8) | (b) | 50(2)(b)
50(9) | (8) | 50(8)
50(10) | (2)(b) | 50(2)(b)
50(11) | (1)(e) | 50(1)(e)
50(13) | (2) | 50(2)
51(1) | 50(2) | 50(2)
51(1) | (3) | 50(3)
51(1) | (4) | 50(4)
51(3) | 50(2) | 50(2)
51(3) | (3) | 50(3)
51(3) | (4) | 50(4)
51(4) | 50 | 50
51(4) | 50(2) | 50(2)
51(4) | (3) | 50(3)
54(2) | (1) | 54(1)
54(2)(a)(iii) | (i) | 54(2)(a)(i)
54(2)(a)(iii) | (ii) | 54(2)(a)(ii)
54(5) | (4) | 54(4)
54(5)(c) | (1) | 54(1)
54(6)(a) | (2) | 54(2)
54(6)(a) | (4) | 54(4)
54(6)(b) | (2) | 54(2)
58(c) | (a) | 58(a)
58(c) | (b) | 58(b)
59(3) | (2) | 59(2)
59(5) | (2) | 59(2)
60(3) | (2) | 60(2)
60(5) | (2) | 60(2)
61(2) | (1) | 61(1)
61(2)(f)(iv) | (i) | 61(2)(f)(i)
61(2)(f)(iv) | (iii) | 61(2)(f)(iii)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
2(d) | 2(1) | 2(1)
2(b) | 2(1) | 2(1)
30(4)(a) | 19(1) | 19(1)
59(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Architects Act 1991. -/
noncomputable def toArchitectsAct : Tree Ref := refs% "
2(b) | 18 | 18"

theorem toArchitectsAct_checked : Checked provisions ArchitectsAct.provisions toArchitectsAct .nil :=
  checked ArchitectsAct.sorted (by decide +kernel)

/-- To Land Surveyors Act 1991. -/
noncomputable def toLandSurveyorsAct : Tree Ref := refs% "
2(c) | 15 | 15"

theorem toLandSurveyorsAct_checked : Checked provisions LandSurveyorsAct.provisions toLandSurveyorsAct .nil :=
  checked LandSurveyorsAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
33(1) | 162 | 162
33(1) | 163 | 163
33(1) | 197 | 197
33(1)(a) | 162 | 162
33(1)(a) | 163 | 163
33(1)(b) | 197 | 197
33(1)(b) | 197(2) | 197(2)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
49(9) | 172 | 172
49(9) | 175 | 175
49(9) | 177 | 177
49(9) | 179 | 179
49(9) | 182 | 182
49(9) | 228 | 228
49(9) | 193 | 193
49(9) | 228 | 228
59(4)(a) | 5 | Chap5
59(4)(a) | 5A | Chap5A
60(4)(a) | 5 | Chap5
60(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
55(4) | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
57 | 20 | 20"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
15(11)(b) | 10(6) | earlierVersion
15(11)(b) | 10(1) | earlierVersion
15(11)(b) | (2) | earlierVersion
15(11)(b) | (3) | earlierVersion
15(11)(b) | (4) | earlierVersion
15(11)(b) | (5) | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨602, 234, 0, 6, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toLimitedLiabilityPartnershipsAct.size + toArchitectsAct.size + toLandSurveyorsAct.size + toCompaniesAct.size + toPenalCode.size + toInterpretationAct.size + toFinancialProcedureAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toArchitectsAct_checked
#print axioms toLandSurveyorsAct_checked
#print axioms toCompaniesAct_checked
#print axioms toPenalCode_checked
#print axioms toInterpretationAct_checked
#print axioms toFinancialProcedureAct_checked

end Law.ProfessionalEngineersAct
