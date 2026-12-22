import Law
import Tables.AccountingAndCorporateRegulatoryAuthorityAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.PublicSectorGovernanceAct
import Tables.InterpretationAct
import Tables.CompaniesAct
/-! Accounting and Corporate Regulatory Authority Act 2004. 2020 Revised Edition. 172 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.AccountingAndCorporateRegulatoryAuthorityAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 5(4) | 5(4)
Sch1:2 | 5(3)(a) | 5(3)(a)
Sch1:8 | 1 | Sch1:1
Sch1:8 | 9 | Sch1:9
Sch2 | 2(2) | 2(2)
Sch2 | 6(1) | 6(1)
Sch2 | 12(2) | 12(2)
Sch2 | 26 | 26
Sch2 | 39(1) | 39(1)
Sch2 | 41(1) | 41(1)
Sch2 | (2) | 41(2)
Sch2 | 42(1) | 42(1)
Sch2 | (5) | 42(5)
Sch2 | 45 | 45
Sch4 | 5(5) | 5(5)
Sch4 | 45 | 45
Sch5 | 26 | 26
Sch5 | 45 | 45
2(1) | 3 | 3
2(1) | 5(1)(a) | 5(1)(a)
2(1) | 5(3)(a) | 5(3)(a)
2(2) | Second | Sch2
2(3) | (1) | 2(1)
2(3) | 7(2)(b) | 7(2)(b)
5(2) | (1)(b) | 5(1)(b)
5(4) | First | Sch1
5(5) | (2) | 5(2)
5(5) | Fourth | Sch4
6(1)(a) | Second | Sch2
6(4) | (1) | 6(1)
7(2) | (1) | 7(1)
9(2)(c) | (1) | 9(1)
9(3) | (2) | 9(2)
12(1)(a) | 17 | 17
12(1)(b) | (2) | 12(2)
12(2) | Second | Sch2
12(3) | (2)(a) | 12(2)(a)
12(3) | (b) | 12(2)(b)
12(3) | (c) | 12(2)(c)
12(4) | (1) | 12(1)
21(2) | (1) | 21(1)
21(3) | (1) | 21(1)
22(2) | (1) | 22(1)
22(3) | (1) | 22(1)
23(1) | 22 | 22
23(4) | 22 | 22
24(1) | 22(1)(a) | 22(1)(a)
26 | 27(1) | 27(1)
26 | Fifth | Sch5
26 | 31 | 31
26 | 32 | 32
26(b) | Fifth | Sch5
26(b) | Second | Sch2
27(2) | (1)(c) | 27(1)(c)
27(3)(a) | (4) | 27(4)
27(4) | 35 | 35
27(5)(a) | (1)(a) | 27(1)(a)
27(5)(a) | (b) | 27(1)(b)
27(5)(b) | (1)(c) | 27(1)(c)
27(5)(b) | (d) | 27(1)(d)
28(3) | (2) | 28(2)
28(3) | 35 | 35
28(4) | (2) | 28(2)
30(1)(c) | (a) | 30(1)(a)
30(2) | (1) | 30(1)
30(3) | (1) | 30(1)
31(4) | (3)(c) | 31(3)(c)
31(10) | (13) | 31(13)
31(10) | (14) | 31(14)
31(10)(a)(i) | (2)(a) | 31(2)(a)
31(10)(a)(i) | (12) | 31(12)
31(10)(a)(ii) | (2)(b) | 31(2)(b)
31(10)(b) | (3) | 31(3)
31(11) | (10)(d) | 31(10)(d)
31(11) | (9) | 31(9)
31(11)(b)(ii)(A) | (13) | 31(13)
31(11)(b)(ii)(B) | (13) | 31(13)
31(12) | (2)(a) | 31(2)(a)
31(12)(a) | (2)(a) | 31(2)(a)
31(13) | (9) | 31(9)
31(14) | (13)(d) | 31(13)(d)
31(15) | (10)(a) | 31(10)(a)
31(15) | (b) | 31(10)(b)
31(15) | (c) | 31(10)(c)
31(15) | (13) | 31(13)
32(4) | (3)(c) | 32(3)(c)
32(10) | (12) | 32(12)
32(10) | (13) | 32(13)
32(10) | (14) | 32(14)
32(10)(b) | (3) | 32(3)
32(11) | (10)(c) | 32(10)(c)
32(11) | (9) | 32(9)
32(11)(b)(ii)(A) | (12) | 32(12)
32(11)(b)(ii)(B) | (12) | 32(12)
32(12) | (9) | 32(9)
32(13) | (12)(d) | 32(12)(d)
32(14) | (10) | 32(10)
32(14) | (12) | 32(12)
32(14) | (13) | 32(13)
32(15) | (10)(a) | 32(10)(a)
32(15) | (b) | 32(10)(b)
32(15) | (12) | 32(12)
32(15) | (13) | 32(13)
33(1)(a) | 31 | 31
33(1)(b) | 32 | 32
33(2) | 31(10) | 31(10)
33(2) | (13) | 31(13)
33(2) | (14) | 31(14)
33(2) | 32(10) | 32(10)
33(2) | (12) | 32(12)
33(2) | (13) | 32(13)
33(2) | (14) | 32(14)
33(3)(a) | 31(10) | 31(10)
33(3)(a) | (13) | 31(13)
33(3)(a) | (14) | 31(14)
33(3)(b) | 32(10) | 32(10)
33(3)(b) | (12) | 32(12)
33(3)(b) | (13) | 32(13)
33(3)(b) | (14) | 32(14)
33(3)(b) | (2) | 33(2)
33(6) | 34 | 34
34(1) | 31 | 31
34(1) | 32 | 32
34(1) | 33 | 33
34(1)(a)(i) | 31(13)(d) | 31(13)(d)
34(1)(a)(ii) | 33 | 33
34(1)(b)(i) | 32(12)(d) | 32(12)(d)
34(1)(b)(ii) | 33 | 33
34(3)(a) | 31(13)(d) | 31(13)(d)
34(3)(a) | 32(12)(d) | 32(12)(d)
34(3)(b) | 33 | 33
34(3)(b) | 33(4) | 33(4)
35(2) | (1) | 35(1)
35(2)(b) | 28(2) | 28(2)
35(2)(d) | 31(9) | 31(9)
35(2)(d) | 32(9) | 32(9)
35(2)(e) | 31(9) | 31(9)
35(2)(e) | 32(9) | 32(9)
35(2)(f)(i) | 31 | 31
35(2)(f)(i) | 32 | 32
35(2)(f)(ii) | 33 | 33
35(2)(g)(i) | 27(5) | 27(5)
35(2)(h) | 31(9) | 31(9)
35(2)(h) | 32(9) | 32(9)
37(3) | (2) | 37(2)
39(1) | Second | Sch2
39(2) | (1)(d) | 39(1)(d)
39(3) | (2) | 39(2)
39(5) | 6A | Part6A
39(5) | (1) | 39(1)
39(6)(b) | (1) | 39(1)
39(6)(b) | (5) | 39(5)
40(2) | (1) | 40(1)
40(3) | (5) | 40(5)
41(1) | Second | Sch2
41(2)(a) | Second | Sch2
42(1)(d) | Second | Sch2
42(4) | (1) | 42(1)
42(4) | (2) | 42(2)
42(5) | Second | Sch2
45 | Second | Sch2
45 | Fourth | Sch4
45 | Fifth | Sch5
46(2) | (1) | 46(1)
46(2)(c) | 6A | Part6A
46(2)(d) | 44 | 44"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
Sch5:1 | 2(1) | 2(1)"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
8(1) | 5 | 5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
16 | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
26 | 4(1) | 4(1)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
2(1) | 3 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
Sch2:6 | 7 | quotedText"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨494, 170, 0, 1, 1⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toInsolvencyRestructuringAndDissolutionAct.size + toPublicSectorGovernanceAct.size + toInterpretationAct.size + toCompaniesAct.size, 0, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toInterpretationAct_checked
#print axioms toCompaniesAct_checked

end Law.AccountingAndCorporateRegulatoryAuthorityAct
