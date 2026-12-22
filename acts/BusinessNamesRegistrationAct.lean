import Law
import Tables.BusinessNamesRegistrationAct
import Tables.CompaniesAct
import Tables.IncomeTaxAct
import Tables.LimitedPartnershipsAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.AccountingAndCorporateRegulatoryAuthorityAct
import Tables.CentralProvidentFundAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.NationalRegistrationAct
import Tables.NationalLibraryBoardAct
/-! Business Names Registration Act 2014. 2020 Revised Edition. 269 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.BusinessNamesRegistrationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1) | 30(2) | 30(2)
2(1) | 11(1) | 11(1)
2(1) | 8(2) | 8(2)
2(1)(b) | 32(1) | 32(1)
2(1)(b) | 8(1)(b) | 8(1)(b)
2(1)(b) | 8 | 8
2(1)(b) | 3(2) | 3(2)
2(3) | (2) | 2(2)
2(4) | (3) | 2(3)
2(6) | 8(7) | 8(7)
2(6) | 12(4) | 12(4)
2(6) | 16(5) | 16(5)
2(6) | 17(9) | 17(9)
2(6) | (10) | 17(10)
4(1)(c) | (2) | 4(2)
4(1)(d) | 7(1) | 7(1)
4(1)(p) | 43 | 43
4(2) | (1)(c) | 4(1)(c)
4(2) | 43 | 43
4(2) | (1)(c) | 4(1)(c)
4(3) | (1) | 4(1)
4(3) | (1)(e) | 4(1)(e)
4(3) | (o) | 4(1)(o)
6(2) | (1) | 6(1)
6(3) | (1) | 6(1)
6(3)(e)(ii) | (b) | 6(3)(b)
6(3)(e)(ii) | (c) | 6(3)(c)
7(1) | 6 | 6
8(1) | 6 | 6
8(2) | (1) | 8(1)
8(7) | 13(2) | 13(2)
9 | 8(7) | 8(7)
11(1) | (3) | 11(3)
11(1) | (4) | 11(4)
11(1) | (11) | 11(11)
11(1) | (2) | 11(2)
11(6) | (5) | 11(5)
11(7) | (1) | 11(1)
11(9) | (1) | 11(1)
11(9)(b) | (1) | 11(1)
11(10) | (1) | 11(1)
11(10) | (9) | 11(9)
11(11) | (1) | 11(1)
11(12) | (1) | 11(1)
11(12) | (7) | 11(7)
11(12) | (9) | 11(9)
11(15) | (4)(b) | 11(4)(b)
11(16) | (9) | 11(9)
11(16) | (10) | 11(10)
11(16) | (11) | 11(11)
12(1)(c) | 11(1) | 11(1)
12(1)(c)(i) | 11(3) | 11(3)
12(1)(c)(i) | (4) | 11(4)
12(1)(c)(ii) | 11(11) | 11(11)
12(3) | (1) | 12(1)
12(3) | (2) | 12(2)
12(4) | 13(3) | 13(3)
12(4) | (1) | 12(1)
12(4) | (2) | 12(2)
13(1) | 9(b) | 9(b)
13(1) | 12(1)(a)(ii) | 12(1)(a)(ii)
13(2) | 8(7) | 8(7)
13(2) | 9(b) | 9(b)
13(2) | (1) | 13(1)
13(3) | 12(4) | 12(4)
13(3) | 12(1)(a)(ii) | 12(1)(a)(ii)
13(3) | (1) | 13(1)
14(2) | (1) | 14(1)
14(3) | (1) | 14(1)
15(1) | (2) | 15(2)
15(2) | (1) | 15(1)
15(2) | 4 | 4
15(3) | 8(1) | 8(1)
16(2) | (1) | 16(1)
16(2)(b) | 17(1) | 17(1)
16(2)(b) | (2) | 17(2)
16(2)(b) | (3) | 17(3)
16(3) | (1) | 16(1)
16(4) | (1) | 16(1)
16(5)(a) | (1) | 16(1)
16(5)(b) | (4)(a) | 16(4)(a)
17(1) | (3) | 17(3)
17(1) | 18 | 18
17(1)(c) | 16 | 16
17(2) | (1) | 17(1)
17(2)(a) | 22 | 22
17(3) | (1) | 17(1)
17(4) | 18 | 18
17(4)(a) | (1)(a) | 17(1)(a)
17(4)(a) | (b) | 17(1)(b)
17(4)(a) | (d) | 17(1)(d)
17(4)(b) | (2) | 17(2)
17(4)(c) | (3) | 17(3)
17(5) | (4) | 17(4)
17(6) | (4) | 17(4)
17(7) | (6) | 17(6)
17(7) | (4)(d) | 17(4)(d)
17(7) | 18 | 18
17(8) | (4) | 17(4)
17(9)(a) | (4) | 17(4)
17(9)(b) | (4) | 17(4)
17(9)(b) | (6) | 17(6)
17(10) | (4) | 17(4)
17(10) | (9) | 17(9)
17(10) | (4)(e) | 17(4)(e)
18(3) | 17 | 17
19(2) | (1) | 19(1)
19(2) | (1) | 19(1)
20(2) | (1) | 20(1)
20(3) | (1) | 20(1)
20(4) | (3) | 20(3)
21(1)(a) | 20(1) | 20(1)
21(1)(b) | 20(3) | 20(3)
21(1)(c) | 22(1) | 22(1)
21(2) | (1) | 21(1)
22(3) | (1) | 22(1)
22(4) | (1) | 22(1)
22(4) | (2) | 22(2)
23(2)(a) | (1) | 23(1)
23(2)(b) | (1) | 23(1)
24(1) | 14 | 14
24(1) | 23 | 23
24(1) | 22 | 22
24(2) | (1) | 24(1)
24(3) | 9 | 9
24(4) | (3) | 24(3)
24(5) | (4) | 24(4)
24(5) | 35(1)(a) | 35(1)(a)
25(2) | (1) | 25(1)
25(3) | (1) | 25(1)
26(1) | 25 | 25
26(2) | (1) | 26(1)
26(2)(a) | (1)(a) | 26(1)(a)
26(2)(b) | (1)(b) | 26(1)(b)
26(3) | (2) | 26(2)
26(4) | (2) | 26(2)
27(2) | (1) | 27(1)
27(3) | (2) | 27(2)
27(3) | (2)(b) | 27(2)(b)
27(4) | (3) | 27(3)
27(4) | (2)(b) | 27(2)(b)
27(5) | (3) | 27(3)
27(5) | (2)(b) | 27(2)(b)
28(1) | 30 | 30
28(2) | (1) | 28(1)
28(3) | (1) | 28(1)
28(3) | 38 | 38
29(1)(b) | (a) | 29(1)(a)
29(3) | (2) | 29(2)
30(1) | 28 | 28
30(1) | (2) | 30(2)
30(2) | (1) | 30(1)
30(3) | (2) | 30(2)
30(5) | (1) | 30(1)
30(5) | (3)(a) | 30(3)(a)
30(6) | (2) | 30(2)
30(7) | (6) | 30(6)
30(8) | (1) | 30(1)
30(8) | (2) | 30(2)
30(9) | (8) | 30(8)
30(12) | (9) | 30(9)
30(12) | (11) | 30(11)
30(13)(a) | (8) | 30(8)
30(13)(b) | (8) | 30(8)
30(13)(b) | (2) | 30(2)
30(16) | (8) | 30(8)
30(16) | (11) | 30(11)
31(1) | (2) | 31(2)
31(1)(b)(i) | 24 | 24
31(1)(b)(ii) | 24 | 24
31(1)(c) | 19(1) | 19(1)
31(1)(c) | 20(1) | 20(1)
31(1)(c) | (3) | 20(3)
31(2) | (3) | 31(3)
31(2) | (4) | 31(4)
31(2)(b) | 24 | 24
31(2)(c) | 19(1) | 19(1)
31(2)(c) | 20(1) | 20(1)
31(2)(c) | (3) | 20(3)
31(3) | (2)(b) | 31(2)(b)
31(3) | (2) | 31(2)
31(3) | 24 | 24
31(6) | (2) | 31(2)
31(7) | (2) | 31(2)
31(8) | (2) | 31(2)
31(8) | (2) | 31(2)
32(5) | (3) | 32(3)
33(1)(b) | (a) | 33(1)(a)
33(2) | (1) | 33(1)
34(2) | (1) | 34(1)
35(1) | (2) | 35(2)
35(1)(b) | 33 | 33
35(2) | 4 | 4
35(3) | 19(1) | 19(1)
35(3) | 20(1) | 20(1)
35(3) | (3) | 20(3)
39(1)(c) | 27(7) | 27(7)
39(4)(c) | 40(5) | 40(5)
40(2) | (1) | 40(1)
42(1) | (3) | 42(3)
42(2)(a) | (1) | 42(1)
42(2)(b) | (1) | 42(1)
42(2)(c) | (1) | 42(1)
42(2)(d) | (1) | 42(1)
42(2)(e) | (1) | 42(1)
42(5) | (4) | 42(4)
43(2) | (1) | 43(1)
43(2)(j) | 37 | 37
43(3) | (1) | 43(1)
45(1) | 3(2) | 3(2)
45(2) | 8 | 8
45(4)(b) | 11(2) | 11(2)
45(5) | (2) | 45(2)
45(5) | 11(14) | 11(14)
45(5) | (4) | 45(4)
45(5) | 11 | 11
45(7) | 29 | 29
45(11)(c) | (b) | 45(11)(b)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2(1) | 4(1) | 4(1)
2(1)(c) | 4(1) | 4(1)
2(4) | 4(1) | 4(1)
6(3)(d) | 2 | Part11Div2
6(3)(d) | 11 | Part11
6(3)(d) | 366 | 366
16(3)(c) | 2 | Part11Div2
16(3)(c) | 11 | Part11
17(1)(c) | 27(12B) | 27(12B)
17(1)(c) | 27(12B) | 27(12B)
17(1)(c) | 357(2) | 357(2)
17(1)(c) | 378(15) | 378(15)
17(2)(b)(ii) | 344 | 344
17(2)(b)(ii) | 344A | 344A
17(2)(c) | 377(2) | 377(2)
17(3)(a) | 2 | Part11Div2
17(3)(a) | 11 | Part11
17(3)(a)(i) | 377(1) | 377(1)
17(3)(a)(ii) | 377(8) | 377(8)
17(3)(a)(ii) | (9) | 377(9)
17(3)(a)(ii) | (10) | 377(10)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Income Tax Act 1947. -/
noncomputable def toIncomeTaxAct : Tree Ref := refs% "
4(1)(f) | First | Sch1"

theorem toIncomeTaxAct_checked : Checked provisions IncomeTaxAct.provisions toIncomeTaxAct .nil :=
  checked IncomeTaxAct.sorted (by decide +kernel)

/-- To Limited Partnerships Act 2008. -/
noncomputable def toLimitedPartnershipsAct : Tree Ref := refs% "
4(1)(o) | 42(3) | 42(3)
17(1)(c) | 17(4) | 17(4)
17(2)(e)(i) | 14(1) | 14(1)
17(2)(e)(i) | 19(4) | 19(4)
17(2)(e)(ii) | 19(2) | 19(2)
17(3)(b) | 19(1) | 19(1)"

theorem toLimitedPartnershipsAct_checked : Checked provisions LimitedPartnershipsAct.provisions toLimitedPartnershipsAct .nil :=
  checked LimitedPartnershipsAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
6(3)(c) | 2 | 2
17(1)(c) | 23(4) | 23(4)
17(2)(d)(i) | 39 | 39
17(2)(d)(i) | Fifth | Sch5
17(2)(d)(ii) | 63 | 63"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Accounting and Corporate Regulatory Authority Act 2004. -/
noncomputable def toAccountingAndCorporateRegulatoryAuthorityAct : Tree Ref := refs% "
6(3)(f) | 31 | 31
29(1)(b) | 6A | Part6A
30(17)(a) | Second | Sch2"

theorem toAccountingAndCorporateRegulatoryAuthorityAct_checked : Checked provisions AccountingAndCorporateRegulatoryAuthorityAct.provisions toAccountingAndCorporateRegulatoryAuthorityAct .nil :=
  checked AccountingAndCorporateRegulatoryAuthorityAct.sorted (by decide +kernel)

/-- To Central Provident Fund Act 1953. -/
noncomputable def toCentralProvidentFundAct : Tree Ref := refs% "
12(2) | 6 | 6
12(2) | 77(1)(e) | 77(1)(e)"

theorem toCentralProvidentFundAct_checked : Checked provisions CentralProvidentFundAct.provisions toCentralProvidentFundAct .nil :=
  checked CentralProvidentFundAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
17(2)(b)(i) | 8 | Part8"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To National Registration Act 1965. -/
noncomputable def toNationalRegistrationAct : Tree Ref := refs% "
19(2) | 10 | 10
30(1) | 11 | 11
30(15) | 11 | 11"

theorem toNationalRegistrationAct_checked : Checked provisions NationalRegistrationAct.provisions toNationalRegistrationAct .nil :=
  checked NationalRegistrationAct.sorted (by decide +kernel)

/-- To National Library Board Act 1995. -/
noncomputable def toNationalLibraryBoardAct : Tree Ref := refs% "
38(a) | 17 | 17
38(b) | 16 | 16"

theorem toNationalLibraryBoardAct_checked : Checked provisions NationalLibraryBoardAct.provisions toNationalLibraryBoardAct .nil :=
  checked NationalLibraryBoardAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
4(1)(q) | First | notHeld
45(1) | 3(2) | earlierLaw
45(2) | 8 | earlierLaw
45(6) | 20(2) | earlierLaw
45(6) | 20(1) | earlierLaw
45(7) | 20(1) | earlierLaw
45(9) | 13(3) | earlierLaw"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨515, 262, 0, 7, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCompaniesAct.size + toIncomeTaxAct.size + toLimitedPartnershipsAct.size + toLimitedLiabilityPartnershipsAct.size + toAccountingAndCorporateRegulatoryAuthorityAct.size + toCentralProvidentFundAct.size + toInsolvencyRestructuringAndDissolutionAct.size + toNationalRegistrationAct.size + toNationalLibraryBoardAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCompaniesAct_checked
#print axioms toIncomeTaxAct_checked
#print axioms toLimitedPartnershipsAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toAccountingAndCorporateRegulatoryAuthorityAct_checked
#print axioms toCentralProvidentFundAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toNationalRegistrationAct_checked
#print axioms toNationalLibraryBoardAct_checked

end Law.BusinessNamesRegistrationAct
