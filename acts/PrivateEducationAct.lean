import Law
import Tables.PrivateEducationAct
import Tables.EmploymentAct
import Tables.SkillsfutureSingaporeAgencyAct
import Tables.CompaniesAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.EducationAct
import Tables.AdministrationOfMuslimLawAct
import Tables.ProbationOfOffendersAct
/-! Private Education Act 2009. 2020 Revised Edition. 206 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PrivateEducationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
Sch | 43(1) | 43(1)
2(d) | 24 | 24
2(b) | 29(1) | 29(1)
2(d) | 37 | 37
2(d) | the Schedule | Sch
2(b) | 3 | Part3
2(b) | 22(1) | 22(1)
2(b) | 41 | 41
2(b) | 3 | Part3
6(1) | 21 | 21
6(1) | 37 | 37
6(1) | 40 | 40
7(2) | (1) | 7(1)
7(5) | (4) | 7(4)
7(6) | (4) | 7(4)
7(6) | (5) | 7(5)
7(7) | (6) | 7(6)
7(8) | (6) | 7(6)
7(9) | (7) | 7(7)
7(9) | (8) | 7(8)
7(9) | (6) | 7(6)
7(10) | 16 | 16
8(2) | (1) | 8(1)
8(3) | (2) | 8(2)
9(1) | 8(1) | 8(1)
9(1)(a)(ii) | 10 | 10
9(1)(b)(ii) | 10 | 10
9(3) | (1)(a)(i) | 9(1)(a)(i)
9(3) | (b)(i) | 9(1)(b)(i)
9(5) | (3) | 9(3)
9(5) | (3)(a) | 9(3)(a)
10(1)(b)(iv) | 44 | 44
10(1)(c)(i) | 17(1)(a) | 17(1)(a)
10(2) | (1) | 10(1)
10(3) | (2) | 10(2)
10(4) | (3) | 10(3)
11(1)(b)(iv) | 44 | 44
11(1)(c)(i) | 17(1)(a) | 17(1)(a)
11(1)(d) | 10 | 10
11(1)(i) | 13 | 13
11(2) | (1) | 11(1)
11(3) | (2) | 11(2)
11(4) | (3) | 11(3)
11(5) | 26 | 26
11(5) | (1) | 11(1)
12(2) | (1) | 12(1)
12(2) | (1) | 12(1)
12(3) | (1) | 12(1)
12(3) | 10(1)(h) | 10(1)(h)
13(1) | 12 | 12
13(1)(a) | 10(1)(h) | 10(1)(h)
13(2) | (1) | 13(1)
13(3) | (2) | 13(2)
13(4) | (1)(b) | 13(1)(b)
14(1)(b)(i) | 10 | 10
14(1)(b)(i) | 11 | 11
14(2) | (1) | 14(1)
14(2)(b) | (a) | 14(2)(a)
14(2)(c) | (a) | 14(2)(a)
14(3) | (1) | 14(1)
14(3) | (2) | 14(2)
15(1)(a)(ii) | 14 | 14
15(1)(b) | (a) | 15(1)(a)
15(2) | (1) | 15(1)
16(1) | (2) | 16(2)
16(1) | (3) | 16(3)
16(2) | (1) | 16(1)
16(4) | (1) | 16(1)
16(5) | (4) | 16(4)
16(6) | (1) | 16(1)
16(7) | (4) | 16(4)
16(8) | (7) | 16(7)
16(9) | (5) | 16(5)
16(9) | 22 | 22
16(10)(a) | (5) | 16(5)
16(10)(b) | (5) | 16(5)
16(11) | (1) | 16(1)
16(11) | (3) | 16(3)
16(12)(a) | (1) | 16(1)
17(1)(c) | (b) | 17(1)(b)
17(2)(b) | (a) | 17(2)(a)
17(3) | (2) | 17(2)
18(1)(b) | 17(1)(a) | 17(1)(a)
18(2) | (1) | 18(1)
19(2) | (1) | 19(1)
19(3) | (1) | 19(1)
20(1) | 32 | 32
20(1) | 16(12) | 16(12)
20(1) | 19 | 19
20(2) | (1) | 20(1)
20(3) | (1) | 20(1)
20(4) | (1) | 20(1)
21(1)(b) | 12(1) | 12(1)
21(1)(b) | 17(1) | 17(1)
21(2) | (1)(c) | 21(1)(c)
21(3) | (1) | 21(1)
21(4) | (3) | 21(3)
21(4) | (1)(e) | 21(1)(e)
21(5) | (4) | 21(4)
21(6) | 26 | 26
21(6) | (1) | 21(1)
23(1) | (3) | 23(3)
23(2) | (3) | 23(3)
23(3) | (1) | 23(1)
23(3) | (2) | 23(2)
23(4) | (1) | 23(1)
23(5) | (1) | 23(1)
23(5) | (2) | 23(2)
25(1) | 26(1) | 26(1)
26(1)(a)(i) | 9 | 9
26(1)(a)(ii) | 9 | 9
26(1)(a)(iii) | 11 | 11
26(1)(a)(iv) | 12 | 12
26(1)(a)(v) | 13 | 13
26(1)(a)(vi) | 15(1)(a) | 15(1)(a)
26(1)(a)(vi) | 15(1)(b) | 15(1)(b)
26(1)(a)(vii) | 16(1) | 16(1)
26(1)(a)(viii) | 21(1) | 21(1)
26(1)(a)(ix) | 23 | 23
26(1)(b) | 7(6) | 7(6)
26(1)(b) | 15 | 15
26(1)(b) | 18 | 18
26(1)(b) | 20 | 20
26(1)(b) | 32 | 32
26(1)(b) | 33 | 33
26(1)(c) | 35 | 35
26(1)(d) | 37(3) | 37(3)
26(1)(d) | 28 | 28
26(2) | (1) | 26(1)
26(2) | 28 | 28
26(5) | (1) | 26(1)
26(5)(a) | 7(6) | 7(6)
26(5)(b) | 28 | 28
27(2) | (1) | 27(1)
30(2) | (1) | 30(1)
31(2) | (1)(d) | 31(1)(d)
31(3) | (1)(d) | 31(1)(d)
32(2) | (1) | 32(1)
32(3) | (1) | 32(1)
32(4) | (1) | 32(1)
32(5) | (4) | 32(4)
33(1)(c) | 10 | 10
33(1)(c) | 11 | 11
33(2)(b)(i) | 10 | 10
33(2)(b)(i) | 11 | 11
33(3) | (2) | 33(2)
33(3) | (4) | 33(4)
33(3) | (2) | 33(2)
33(4) | (2)(b) | 33(2)(b)
33(5) | (2) | 33(2)
33(6) | (4) | 33(4)
33(6) | (5) | 33(5)
33(8)(a) | (1)(a) | 33(1)(a)
33(8)(b) | (1)(b) | 33(1)(b)
33(8)(b) | (c) | 33(1)(c)
34(1)(a) | 17(1) | 17(1)
34(1)(b) | 30 | 30
34(1)(b) | 31 | 31
35(2) | (1) | 35(1)
35(3) | (1) | 35(1)
35(4) | (1) | 35(1)
35(5) | (1) | 35(1)
36(1)(b) | (a) | 36(1)(a)
36(2) | 44 | 44
36(2) | (1) | 36(1)
36(3) | (1) | 36(1)
36(4) | (3) | 36(3)
37(1) | 44 | 44
37(2) | (1) | 37(1)
37(2) | 44 | 44
37(3) | (2) | 37(2)
37(4) | (3) | 37(3)
37(5) | (4) | 37(4)
37(5) | (3)(c) | 37(3)(c)
37(6) | (5) | 37(5)
37(7) | 26 | 26
37(7) | (3) | 37(3)
39(2) | (1) | 39(1)
40(2) | (1) | 40(1)
42(2) | (1) | 42(1)
43(1) | the Schedule | Sch
43(2) | (1) | 43(1)
44(2) | (1) | 44(1)
44(2)(l) | 40 | 40
44(3) | (1) | 44(1)
44(3)(d) | 21 | 21
45(1)(c)(vi) | (i) | 45(1)(c)(i)
45(1)(c)(vi) | (v) | 45(1)(c)(v)
45(1)(e) | 2 | 2
46(2) | 16 | 16
46(2) | (1) | 46(1)
46(3) | 17 | 17
46(3) | (1) | 46(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Employment Act 1968. -/
noncomputable def toEmploymentAct : Tree Ref := refs% "
Sch:1 | 2 | 2
Sch:1 | 2 | 2"

theorem toEmploymentAct_checked : Checked provisions EmploymentAct.provisions toEmploymentAct .nil :=
  checked EmploymentAct.sorted (by decide +kernel)

/-- To Skillsfuture Singapore Agency Act 2016. -/
noncomputable def toSkillsfutureSingaporeAgencyAct : Tree Ref := refs% "
2(d) | 3 | 3
2(d) | 38 | 38
4(1) | 5 | 5
5 | 34 | 34"

theorem toSkillsfutureSingaporeAgencyAct_checked : Checked provisions SkillsfutureSingaporeAgencyAct.provisions toSkillsfutureSingaporeAgencyAct .nil :=
  checked SkillsfutureSingaporeAgencyAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2(d) | 4(1) | 4(1)
2(b) | 4(1) | 4(1)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
2(b) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Education Act 1957. -/
noncomputable def toEducationAct : Tree Ref := refs% "
45(1)(g) | 3 | 3"

theorem toEducationAct_checked : Checked provisions EducationAct.provisions toEducationAct .nil :=
  checked EducationAct.sorted (by decide +kernel)

/-- To Administration of Muslim Law Act 1966. -/
noncomputable def toAdministrationOfMuslimLawAct : Tree Ref := refs% "
45(1)(g) | 87(1) | 87(1)"

theorem toAdministrationOfMuslimLawAct_checked : Checked provisions AdministrationOfMuslimLawAct.provisions toAdministrationOfMuslimLawAct .nil :=
  checked AdministrationOfMuslimLawAct.sorted (by decide +kernel)

/-- To Probation of Offenders Act 1951. -/
noncomputable def toProbationOfOffendersAct : Tree Ref := refs% "
45(1)(j) | 12 | 12"

theorem toProbationOfOffendersAct_checked : Checked provisions ProbationOfOffendersAct.provisions toProbationOfOffendersAct .nil :=
  checked ProbationOfOffendersAct.sorted (by decide +kernel)

def counts : Counts := ⟨547, 206, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toEmploymentAct.size + toSkillsfutureSingaporeAgencyAct.size + toCompaniesAct.size + toLimitedLiabilityPartnershipsAct.size + toEducationAct.size + toAdministrationOfMuslimLawAct.size + toProbationOfOffendersAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toEmploymentAct_checked
#print axioms toSkillsfutureSingaporeAgencyAct_checked
#print axioms toCompaniesAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toEducationAct_checked
#print axioms toAdministrationOfMuslimLawAct_checked
#print axioms toProbationOfOffendersAct_checked

end Law.PrivateEducationAct
