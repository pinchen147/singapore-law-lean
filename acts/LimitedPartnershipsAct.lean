import Law
import Tables.LimitedPartnershipsAct
import Tables.PartnershipAct
import Tables.CompaniesAct
import Tables.BusinessNamesRegistrationAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.NationalRegistrationAct
import Tables.AccountingAndCorporateRegulatoryAuthorityAct
import Tables.NationalLibraryBoardAct
/-! Limited Partnerships Act 2008. 2020 Revised Edition. 227 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.LimitedPartnershipsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 6(3) | 6(3)
Sch1 | (4) | 6(4)
Sch1 | 43 | 43
Sch2 | 11(3) | 11(3)
Sch2 | 43 | 43
2(1) | 18C | 18C
2(1) | 12(3) | 12(3)
2(1)(b) | 12(2) | 12(2)
2(1)(b) | 9 | 9
2(3) | 12(7) | 12(7)
2(3) | 13(2) | 13(2)
2(3) | 14(4) | 14(4)
2(3) | 17(5) | 17(5)
2(3) | 17A(9) | 17A(9)
2(3) | (10) | 17A(10)
2(3) | 20 | 20
3(4) | 6(2) | 6(2)
3(4) | 10 | 10
4(2) | (1) | 4(1)
6(1) | (2) | 6(2)
6(1) | (3) | 6(3)
6(1) | (4) | 6(4)
6(3) | First | Sch1
6(4) | First | Sch1
7(2) | (1) | 7(1)
7(3) | (1) | 7(1)
8(4) | (1) | 8(1)
8(4) | (2) | 8(2)
8(4) | (3) | 8(3)
10(3) | (5) | 10(5)
10(3) | (6) | 10(6)
10(4) | (6) | 10(6)
11(1)(h) | 28 | 28
11(2) | (1) | 11(1)
11(3)(b) | (1) | 11(1)
11(3)(b) | Second | Sch2
11(4) | (1) | 11(1)
11(4) | (2) | 11(2)
11(4) | (3) | 11(3)
12(1) | 11 | 11
12(2) | (1) | 12(1)
13(2) | (1) | 13(1)
14(2) | (1) | 14(1)
14(4) | (1) | 14(1)
15(1) | 13 | 13
15(1) | 14 | 14
15(2) | 14(2) | 14(2)
15(2) | 14(1)(a) | 14(1)(a)
15(2) | (1) | 15(1)
16(2) | 12 | 12
16(2) | 18(1) | 18(1)
16(4) | (1) | 16(1)
16(4) | (2) | 16(2)
17(2) | (1) | 17(1)
17(2)(b) | 17A(1) | 17A(1)
17(2)(b) | (2) | 17A(2)
17(2)(b) | (3) | 17A(3)
17(3) | (1) | 17(1)
17(4) | (1) | 17(1)
17(5)(a) | (1) | 17(1)
17(5)(b) | (4)(a) | 17(4)(a)
17A(1) | (3) | 17A(3)
17A(1) | 17B | 17B
17A(1)(c) | 17 | 17
17A(2) | (1) | 17A(1)
17A(2)(a)(i) | 14(1) | 14(1)
17A(2)(a)(i) | 19(4) | 19(4)
17A(2)(a)(ii) | 19(2) | 19(2)
17A(3) | (1) | 17A(1)
17A(3)(b) | 19(1) | 19(1)
17A(4) | 17B | 17B
17A(4)(a) | (1)(a) | 17A(1)(a)
17A(4)(a) | (b) | 17A(1)(b)
17A(4)(a) | (d) | 17A(1)(d)
17A(4)(b) | (2) | 17A(2)
17A(4)(c) | (3) | 17A(3)
17A(5) | (4) | 17A(4)
17A(6) | (4) | 17A(4)
17A(7) | (6) | 17A(6)
17A(7) | (4)(d) | 17A(4)(d)
17A(7) | 17B | 17B
17A(8) | (4) | 17A(4)
17A(9)(a) | (4) | 17A(4)
17A(9)(b) | (4) | 17A(4)
17A(9)(b) | (6) | 17A(6)
17A(10) | (4) | 17A(4)
17A(10) | (9) | 17A(9)
17A(10) | (4)(e) | 17A(4)(e)
17B(3) | 17A | 17A
18(1)(a) | 11(1)(e) | 11(1)(e)
18(1)(b) | 11(1)(h) | 11(1)(h)
18(2) | (1)(a) | 18(1)(a)
18(2) | (e) | 18(1)(e)
18(3) | (1)(c) | 18(1)(c)
18(5) | (4) | 18(4)
18(6) | (1) | 18(1)
18A(1)(a) | 18(1)(a) | 18(1)(a)
18A(1)(b) | 18(1)(d) | 18(1)(d)
18A(2) | (1) | 18A(1)
18A(2) | (3) | 18A(3)
18A(2)(a) | 11(1)(e) | 11(1)(e)
18A(2)(a) | (f) | 11(1)(f)
18A(2)(b) | 11(1)(h) | 11(1)(h)
18A(3) | (2) | 18A(2)
18B(1) | 18C | 18C
18B(2) | (1) | 18B(1)
18B(3) | (1) | 18B(1)
18B(3) | 24 | 24
18C(1) | 18B | 18B
18C(1) | (2) | 18C(2)
18C(2) | (1) | 18C(1)
18C(3) | (2) | 18C(2)
18C(5) | (1) | 18C(1)
18C(5) | (3)(a) | 18C(3)(a)
18C(6) | (2) | 18C(2)
18C(7) | (6) | 18C(6)
18C(8) | (1) | 18C(1)
18C(8) | (2) | 18C(2)
18C(9) | (8) | 18C(8)
18C(12) | (9) | 18C(9)
18C(12) | (11) | 18C(11)
18C(13)(a) | (8) | 18C(8)
18C(13)(b) | (8) | 18C(8)
18C(13)(b) | (2) | 18C(2)
18C(16) | (8) | 18C(8)
18C(16) | (11) | 18C(11)
19(4)(b) | (3) | 19(3)
21(2) | (1) | 21(1)
21(3) | (1) | 21(1)
21A(1) | 21 | 21
21A(2) | (1) | 21A(1)
21A(2)(a) | (1)(a) | 21A(1)(a)
21A(2)(b) | (1)(b) | 21A(1)(b)
21A(3) | (2) | 21A(2)
21A(4) | (2) | 21A(2)
21B(2) | (1) | 21B(1)
21B(3) | (2) | 21B(2)
21B(3) | (2)(b) | 21B(2)(b)
21B(4) | (3) | 21B(3)
21B(4) | (2)(b) | 21B(2)(b)
21B(5) | (3) | 21B(3)
21B(5) | (2)(b) | 21B(2)(b)
23(1)(b) | (a) | 23(1)(a)
26(2) | (1) | 26(1)
27(2) | (1) | 27(1)
27(3) | (1) | 27(1)
27(4) | (1) | 27(1)
27(4) | (2) | 27(2)
27(5) | (3) | 27(3)
28(2) | 3 | Part3
28(2) | 4 | Part4
28(2) | 5 | Part5
28(4) | (1) | 28(1)
28(4) | 18 | 18
28(5) | (4) | 28(4)
29(2) | (1) | 29(1)
30(1)(c) | 18 | 18
30(1)(c) | 18 | 18
30(1)(c) | (3) | 30(3)
30(4) | (3) | 30(3)
30(5) | (1) | 30(1)
30(6) | (1) | 30(1)
30(7) | (3) | 30(3)
32(2) | (1) | 32(1)
33(1)(a) | 18 | 18
33(1)(a) | 18A | 18A
33(1)(b) | 32 | 32
33(3) | (1) | 33(1)
33(3) | (2) | 33(2)
37(1)(c) | 21B(7) | 21B(7)
38(2) | (1) | 38(1)
39(2) | (1) | 39(1)
40A | 18C | 18C
41(2) | (1) | 41(1)
41(2)(f) | 42(2) | 42(2)
41(2)(g) | 18B(1) | 18B(1)
41(2)(l) | 35 | 35
42(3) | (2) | 42(2)
42(4) | 3(2) | 3(2)
42(4) | 18 | 18
42(5) | 16(1) | 16(1)
42(5) | (4)(a) | 42(4)(a)
42(5) | (b) | 42(4)(b)
42(5) | 18 | 18
42(5) | 16(1) | 16(1)
42(6) | (4)(b) | 42(4)(b)
42(6) | (4) | 42(4)
42(6) | (5) | 42(5)
43 | First | Sch1
43 | Second | Sch2"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Partnership Act 1890. -/
noncomputable def toPartnershipAct : Tree Ref := refs% "
Sch1:12 | 39 | 39
8(1) | 32 | 32
8(2) | 33(1) | 33(1)
8(3) | 33(2) | 33(2)
8(5) | 35 | 35
10(3) | 36(3) | 36(3)
10(4) | 36(3) | 36(3)"

theorem toPartnershipAct_checked : Checked provisions PartnershipAct.provisions toPartnershipAct .nil :=
  checked PartnershipAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2(1)(c) | 4(1) | 4(1)
17A(1)(c) | 27(12B) | 27(12B)
17A(1)(c) | 27(12B) | 27(12B)
17A(1)(c) | 357(2) | 357(2)
17A(1)(c) | 378(15) | 378(15)
17A(2)(c)(ii) | 344 | 344
17A(2)(c)(ii) | 344A | 344A
17A(2)(d) | 377(2) | 377(2)
17A(3)(a) | 2 | Part11Div2
17A(3)(a) | 11 | Part11
17A(3)(a)(i) | 377(1) | 377(1)
17A(3)(a)(ii) | 377(8) | 377(8)
17A(3)(a)(ii) | (9) | 377(9)
17A(3)(a)(ii) | (10) | 377(10)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Business Names Registration Act 2014. -/
noncomputable def toBusinessNamesRegistrationAct : Tree Ref := refs% "
17A(1)(c) | 16 | 16
17A(2)(b) | 22 | 22
17A(11) | 2(1) | 2(1)"

theorem toBusinessNamesRegistrationAct_checked : Checked provisions BusinessNamesRegistrationAct.provisions toBusinessNamesRegistrationAct .nil :=
  checked BusinessNamesRegistrationAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
17A(1)(c) | 23(4) | 23(4)
17A(2)(e)(i) | 39 | 39
17A(2)(e)(i) | Fifth | Sch5
17A(2)(e)(ii) | 63 | 63
38(3) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
17A(2)(c)(i) | 8 | Part8"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To National Registration Act 1965. -/
noncomputable def toNationalRegistrationAct : Tree Ref := refs% "
18(5) | 10 | 10
18C(1) | 11 | 11
18C(15) | 11 | 11"

theorem toNationalRegistrationAct_checked : Checked provisions NationalRegistrationAct.provisions toNationalRegistrationAct .nil :=
  checked NationalRegistrationAct.sorted (by decide +kernel)

/-- To Accounting and Corporate Regulatory Authority Act 2004. -/
noncomputable def toAccountingAndCorporateRegulatoryAuthorityAct : Tree Ref := refs% "
18C(17)(a) | Second | Sch2
23(1)(b) | 6A | Part6A"

theorem toAccountingAndCorporateRegulatoryAuthorityAct_checked : Checked provisions AccountingAndCorporateRegulatoryAuthorityAct.provisions toAccountingAndCorporateRegulatoryAuthorityAct .nil :=
  checked AccountingAndCorporateRegulatoryAuthorityAct.sorted (by decide +kernel)

/-- To National Library Board Act 1995. -/
noncomputable def toNationalLibraryBoardAct : Tree Ref := refs% "
24(a) | 17 | 17
24(b) | 16 | 16"

theorem toNationalLibraryBoardAct_checked : Checked provisions NationalLibraryBoardAct.provisions toNationalLibraryBoardAct .nil :=
  checked NationalLibraryBoardAct.sorted (by decide +kernel)

def counts : Counts := ⟨460, 227, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPartnershipAct.size + toCompaniesAct.size + toBusinessNamesRegistrationAct.size + toLimitedLiabilityPartnershipsAct.size + toInsolvencyRestructuringAndDissolutionAct.size + toNationalRegistrationAct.size + toAccountingAndCorporateRegulatoryAuthorityAct.size + toNationalLibraryBoardAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPartnershipAct_checked
#print axioms toCompaniesAct_checked
#print axioms toBusinessNamesRegistrationAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toNationalRegistrationAct_checked
#print axioms toAccountingAndCorporateRegulatoryAuthorityAct_checked
#print axioms toNationalLibraryBoardAct_checked

end Law.LimitedPartnershipsAct
