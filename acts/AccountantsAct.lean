import Law
import Tables.AccountantsAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.AccountingAndCorporateRegulatoryAuthorityAct
import Tables.NationalRegistrationAct
import Tables.CompaniesAct
import Tables.PenalCode
/-! Accountants Act 2004. 2020 Revised Edition. 274 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.AccountantsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 4 | 4
2(1) | 17 | 17
2(1) | 18 | 18
2(1) | 18A | 18A
2(1) | 12C | 12C
2(1) | 39 | 39
2(1) | 6 | Part6
2(1)(b) | 6 | Part6
2(1)(c) | 6 | Part6
2(1)(b) | 2(1) | 2(1)
2(1)(b) | 4 | 4
2(1)(b) | 5(1)(a)(i) | 5(1)(a)(i)
2(1)(b) | 5(1)(a)(ii) | 5(1)(a)(ii)
2(1)(b) | 5(1)(a)(iii) | 5(1)(a)(iii)
2(1)(b) | 5(1)(a)(iv) | 5(1)(a)(iv)
2(1)(b) | 7(1)(a) | 7(1)(a)
2(1)(b) | 7(1)(b) | 7(1)(b)
2(1)(b) | 64 | 64
2(2) | 64 | 64
2(3) | 11(7) | 11(7)
2(3) | 15(6) | 15(6)
2(3) | 20(1) | 20(1)
2(3) | (3) | 20(3)
2(3) | (4) | 20(4)
2(3) | 31(7) | 31(7)
2(3) | 48(3) | 48(3)
2(3) | (4) | 48(4)
2(3) | (5) | 48(5)
4(1) | 3 | 3
4(1) | (2) | 4(2)
4(4) | The Schedule | Sch
4(5) | the Schedule | Sch
5(1) | 3 | 3
5(1)(b)(i) | 3 | Part3
5(1)(b)(ii) | 4 | Part4
5(1)(c) | 3 | Part3
5(1)(f) | 5 | Part5
5(1)(h)(ii) | 6 | Part6
5(2) | (1)(a) | 5(1)(a)
6(2) | (1) | 6(1)
10(2) | (1)(b) | 10(1)(b)
11(2) | (1) | 11(1)
11(3) | (1) | 11(1)
11(7) | (5) | 11(5)
11(7) | (6) | 11(6)
11(8) | 14(1) | 14(1)
11(9) | 14(1) | 14(1)
12A(1)(b) | (a) | 12A(1)(a)
12B(1) | 12C | 12C
12B(2) | (1) | 12B(1)
12C(1) | 12B | 12B
12C(1) | (2) | 12C(2)
12C(2) | (1) | 12C(1)
12C(3) | (2) | 12C(2)
12C(5) | (1) | 12C(1)
12C(5) | (3)(a) | 12C(3)(a)
12C(6) | (2) | 12C(2)
12C(7) | (6) | 12C(6)
12C(8) | (1) | 12C(1)
12C(8) | (2) | 12C(2)
12C(9) | (8) | 12C(8)
12C(12) | (9) | 12C(9)
12C(12) | (11) | 12C(11)
12C(13)(a) | (8) | 12C(8)
12C(13)(b) | (8) | 12C(8)
12C(13)(b) | (2) | 12C(2)
12C(16) | (8) | 12C(8)
12C(16) | (11) | 12C(11)
13(2) | (1) | 13(1)
13(3)(b) | 5 | Part5
13(3)(b) | 38(1)(a) | 38(1)(a)
14(2) | (1) | 14(1)
14(3) | (1) | 14(1)
15(1)(e) | 5 | Part5
15(1)(e) | 6 | Part6
15(2) | (3) | 15(3)
15(2) | (1)(d) | 15(1)(d)
15(3) | (1)(d) | 15(1)(d)
15(3) | (1)(f) | 15(1)(f)
15(3) | 6 | Part6
15(4)(c) | 10(1)(b) | 10(1)(b)
15(5) | (4) | 15(4)
15(6) | (4) | 15(4)
17(2) | (1) | 17(1)
17(3) | (4) | 17(4)
17(3)(e) | 28 | 28
18(2) | (1) | 18(1)
18A(2) | (1) | 18A(1)
18A(3)(d) | 28 | 28
19(5) | (1) | 19(1)
19(6) | (5) | 19(5)
20(1)(d) | 17 | 17
20(1)(d) | 18 | 18
20(1)(d) | 18A | 18A
20(1)(d) | 19 | 19
20(2) | (1) | 20(1)
20(4) | (3) | 20(3)
22(2) | (1) | 22(1)
23(2) | (1) | 23(1)
23A(2) | (1) | 23A(1)
26(1) | 17(3)(a) | 17(3)(a)
26(1) | (c) | 17(3)(c)
26(3) | (2) | 26(2)
27(1) | 17(3)(c)(ii) | 17(3)(c)(ii)
27(4) | (3) | 27(3)
27(5) | 5 | Part5
27(5) | 6 | Part6
27(6) | 5 | Part5
27(6) | 6 | Part6
27(7) | (1) | 27(1)
27(7) | (5) | 27(5)
27(7) | (8) | 27(8)
27(8) | (1) | 27(1)
27(9) | (8) | 27(8)
27(10) | (7) | 27(7)
27(10) | (8) | 27(8)
27(10) | 17(3)(c)(ii) | 17(3)(c)(ii)
27(11) | (7) | 27(7)
27(11) | (8) | 27(8)
28(2) | (1) | 28(1)
29(3) | 17(3)(c)(i) | 17(3)(c)(i)
30(1) | 19(2) | 19(2)
31(1)(b) | 6 | Part6
31(2)(b) | 6 | Part6
31(3)(b) | 6 | Part6
31(4) | (1)(c) | 31(1)(c)
31(4) | (2)(c) | 31(2)(c)
31(4)(a) | 6 | Part6
31(4)(b) | 6 | Part6
31(4)(c) | 6 | Part6
31(6) | (5) | 31(5)
31(7) | (5) | 31(5)
32 | 34 | 34
32 | 35 | 35
36(2)(a)(ii) | (i) | 36(2)(a)(i)
36(2)(b) | (a) | 36(2)(a)
36(2)(c) | (a) | 36(2)(a)
36(2)(c) | (b) | 36(2)(b)
38(1) | 37(2) | 37(2)
38(1)(b) | (a) | 38(1)(a)
38(2) | (1)(b) | 38(1)(b)
38(3) | (1)(a) | 38(1)(a)
38(4) | (3) | 38(3)
38(4) | (1)(a) | 38(1)(a)
38(5) | (1)(b) | 38(1)(b)
38(5)(b) | (7) | 38(7)
38(6) | (1)(b)(ii) | 38(1)(b)(ii)
38(7) | (1)(b) | 38(1)(b)
38(8) | (7) | 38(7)
40(3) | 41(6) | 41(6)
41(1) | (2) | 41(2)
41(1) | 40 | 40
41(3) | 15(1) | 15(1)
41(3) | (4) | 15(4)
41(3) | 31(1) | 31(1)
41(3) | (2) | 31(2)
41(3) | (5) | 31(5)
41(6) | (5) | 41(5)
41(7) | (5) | 41(5)
41(9) | (8)(b) | 41(8)(b)
42(2) | (1) | 42(1)
42(2) | 41(2) | 41(2)
45(9) | (8) | 45(8)
46(1)(b)(i) | (a) | 46(1)(a)
46(2) | (1) | 46(1)
48(1) | 47(b) | 47(b)
48(1) | (c) | 47(c)
48(3) | (1)(c) | 48(1)(c)
48(3) | 47(b) | 47(b)
48(5)(a) | 47(c) | 47(c)
48(5)(b) | (4)(b) | 48(4)(b)
51(7) | 50 | 50
51(9) | (8) | 51(8)
51(14) | (13) | 51(13)
52(1)(e) | 53(2) | 53(2)
52(1)(g) | 28 | 28
52(1)(h) | 29(4) | 29(4)
52(1)(h) | (2)(a) | 52(2)(a)
52(1)(h) | (f) | 52(2)(f)
52(2) | (1) | 52(1)
52(3) | (2) | 52(2)
52(4) | (2)(c) | 52(2)(c)
52(4) | (d) | 52(2)(d)
52(4) | (f) | 52(2)(f)
52(5) | (2)(c) | 52(2)(c)
52(6) | (5) | 52(5)
52(6) | (2)(c) | 52(2)(c)
52(7) | (2)(d) | 52(2)(d)
52(8) | (2) | 52(2)
52(8) | (3) | 52(3)
52(8) | (4) | 52(4)
52(8) | (5) | 52(5)
52(8)(b) | 54 | 54
52(10) | (1)(e) | 52(1)(e)
53(1)(d) | 19 | 19
53(1)(e) | 28 | 28
53(1)(f) | 26 | 26
53(1)(f) | 27 | 27
53(1)(f) | 29 | 29
53(1)(f) | (2)(a) | 53(2)(a)
53(1)(f) | (f) | 53(2)(f)
53(2) | (1) | 53(1)
53(2)(a) | 4 | Part4
53(3) | (2) | 53(2)
53(4) | (2)(c) | 53(2)(c)
53(4) | (d) | 53(2)(d)
53(4) | (f) | 53(2)(f)
53(4)(a) | 4 | Part4
53(5) | (2)(c) | 53(2)(c)
53(6) | (5) | 53(5)
53(6) | (2)(c) | 53(2)(c)
53(7) | (2)(d) | 53(2)(d)
53(8) | (2) | 53(2)
53(8) | (3) | 53(3)
53(8) | (4) | 53(4)
53(8) | (5) | 53(5)
53(8)(b) | 54 | 54
54(1) | 52 | 52
54(1) | 53 | 53
54(2) | (1) | 54(1)
55(1)(a) | 5 | Part5
55(1)(a) | 6 | Part6
55(1)(b) | 4 | Part4
55(1)(b) | 6 | Part6
55(2) | 4 | Part4
56(2) | (4) | 56(4)
56(5) | (1) | 56(1)
56(5) | (2) | 56(2)
56(5) | (3) | 56(3)
56(5) | (4) | 56(4)
56(6) | (1) | 56(1)
56(6) | (2) | 56(2)
56(6) | (3) | 56(3)
56(6) | (4) | 56(4)
57(2) | (1) | 57(1)
57(3) | (1) | 57(1)
59(1)(b) | 5 | Part5
59(1)(b) | 6 | Part6
59(3) | (2) | 59(2)
59(4) | (2) | 59(2)
59(5) | (1) | 59(1)
59(5) | (2) | 59(2)
60(2) | (1) | 60(1)
60(3) | (5) | 60(5)
64(2) | (1) | 64(1)
64(2)(k) | 3 | Part3
64(2)(k) | 4 | Part4
64(3) | (2)(g) | 64(2)(g)
64(4) | (2)(h) | 64(2)(h)
64A | 12C | 12C
68(2) | (1)(a) | 68(1)(a)
68(2) | (b) | 68(1)(b)
68(2) | (c) | 68(1)(c)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
2(1)(b) | 4(1) | 4(1)
19(5) | 23 | 23"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Accounting and Corporate Regulatory Authority Act 2004. -/
noncomputable def toAccountingAndCorporateRegulatoryAuthorityAct : Tree Ref := refs% "
12A(1)(b) | 6A | Part6A
12C(17)(a) | Second | Sch2"

theorem toAccountingAndCorporateRegulatoryAuthorityAct_checked : Checked provisions AccountingAndCorporateRegulatoryAuthorityAct.provisions toAccountingAndCorporateRegulatoryAuthorityAct .nil :=
  checked AccountingAndCorporateRegulatoryAuthorityAct.sorted (by decide +kernel)

/-- To National Registration Act 1965. -/
noncomputable def toNationalRegistrationAct : Tree Ref := refs% "
12C(1) | 11 | 11
12C(15) | 11 | 11
14(3) | 10 | 10"

theorem toNationalRegistrationAct_checked : Checked provisions NationalRegistrationAct.provisions toNationalRegistrationAct .nil :=
  checked NationalRegistrationAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
19(2) | 27 | 27
19(5) | 27 | 27"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
51(17) | 172 | 172
51(17) | 173 | 173
51(17) | 174 | 174
51(17) | 175 | 175
51(17) | 177 | 177
51(17) | 179 | 179
51(17) | 182 | 182
51(17) | 228 | 228
51(17) | 193 | 193
51(17) | 228 | 228"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
65(1) | II | earlierVersion
68(2) | VI | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨723, 272, 0, 2, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toLimitedLiabilityPartnershipsAct.size + toAccountingAndCorporateRegulatoryAuthorityAct.size + toNationalRegistrationAct.size + toCompaniesAct.size + toPenalCode.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toAccountingAndCorporateRegulatoryAuthorityAct_checked
#print axioms toNationalRegistrationAct_checked
#print axioms toCompaniesAct_checked
#print axioms toPenalCode_checked

end Law.AccountantsAct
