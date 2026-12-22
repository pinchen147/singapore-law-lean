import Law
import Tables.CharitiesAct
import Tables.RegistrationOfCriminalsAct
import Tables.CompaniesAct
import Tables.AccountingStandardsAct
import Tables.IncomeTaxAct
import Tables.LimitationAct
import Tables.PenalCode
import Tables.LimitedLiabilityPartnershipsAct
/-! Charities Act 1994. 2020 Revised Edition. 288 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CharitiesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2(1) | 2(1)
Sch | 7(6)(a) | 7(6)(a)
2(1) | 3 | 3
2(1) | 5 | 5
2(1)(b) | the Schedule | Sch
2(1)(b) | 12(1) | 12(1)
2(1)(e) | (d) | 2(1)(d)
2(4)(c) | (a) | 2(4)(a)
3(2) | 22 | 22
3(2) | 23 | 23
3(2) | 24 | 24
3(2) | 26 | 26
3(2) | 27 | 27
3(2) | 31 | 31
3(3) | 22 | 22
3(3) | 23 | 23
3(3) | 24 | 24
3(3) | 26 | 26
3(3) | 27 | 27
3(3) | 31 | 31
7(2) | (6) | 7(6)
7(6)(a) | the Schedule | Sch
7(8)(a) | (7) | 7(7)
7(9) | 42(1)(e) | 42(1)(e)
7(12) | (10) | 7(10)
8(3) | (2) | 8(2)
8(4) | (1) | 8(1)
8(5) | (3) | 8(3)
9(2) | (1) | 9(1)
9(3) | (2)(a) | 9(2)(a)
10(6) | 23 | 23
10(7) | (6) | 10(6)
11(1)(b) | 12 | 12
11(3) | (4) | 11(4)
11(4) | (3) | 11(3)
11(5) | (4) | 11(4)
11(5) | (3) | 11(3)
12(1)(g) | (c) | 12(1)(c)
12(2) | (3) | 12(3)
12(3) | (2) | 12(2)
12(4) | (3) | 12(3)
12(4) | (2) | 12(2)
13(1)(e) | (a) | 13(1)(a)
13(3) | (2) | 13(2)
13(3)(b) | (a) | 13(3)(a)
13(5) | (1)(c) | 13(1)(c)
13(5) | (d) | 13(1)(d)
13(5) | 57(4) | 57(4)
14(3) | (4) | 14(4)
14(3) | 12(1) | 12(1)
14(3)(a) | 13 | 13
14(3)(b) | 13 | 13
14(4) | (3) | 14(3)
14(4) | (2) | 14(2)
14(5) | (2) | 14(2)
14(6) | (7) | 14(7)
14(7) | (6) | 14(6)
14(8) | (7) | 14(7)
14(8) | (6) | 14(6)
15(1) | 14(5) | 14(5)
15(3) | (2) | 15(2)
15(3)(a) | 12(1) | 12(1)
15(3)(a) | 13 | 13
16 | 11(3) | 11(3)
16 | (4) | 11(4)
16 | 12(2) | 12(2)
16 | (3) | 12(3)
16 | 14(2) | 14(2)
16 | (6) | 14(6)
16 | (7) | 14(7)
16 | 15(2) | 15(2)
17(3) | (2) | 17(2)
17(4) | (2)(a) | 17(2)(a)
17(4) | (b) | 17(2)(b)
17(5) | (2)(c) | 17(2)(c)
17(6) | (2) | 17(2)
17(7)(b) | (6)(b) | 17(6)(b)
17(9)(a) | (2)(a) | 17(2)(a)
17(9)(a) | (b) | 17(2)(b)
17(9)(b) | (2)(c) | 17(2)(c)
17(9)(b) | (d) | 17(2)(d)
17(11) | (1)(a) | 17(1)(a)
18(3) | (2) | 18(2)
18(4) | 17 | 17
18(5) | (2) | 18(2)
18(6)(b) | (5)(b) | 18(5)(b)
18(8) | (2) | 18(2)
18(9) | (1)(b) | 18(1)(b)
19(1) | (2) | 19(2)
19(2) | (1) | 19(1)
19(3) | (1) | 19(1)
19(3) | (2) | 19(2)
20(2) | (1)(a) | 20(1)(a)
20(4) | (3) | 20(3)
20(5) | (3) | 20(3)
20(6)(b) | (b) | 20(6)(b)
23(1) | 10 | 10
23(2) | 10 | 10
23(2)(i) | 25 | 25
23(3) | (1) | 23(1)
23(3) | (2) | 23(2)
23(4)(a) | 28(1)(a) | 28(1)(a)
23(4)(b) | 28(1) | 28(1)
23(4)(b) | (6) | 28(6)
23(5)(a) | 10 | 10
23(5)(a) | (1)(c) | 23(1)(c)
23(5)(b) | 30(3) | 30(3)
23(5)(b) | (4) | 23(4)
23(5)(b) | (1)(c) | 23(1)(c)
23(5)(b) | (4) | 23(4)
23(6) | 30 | 30
23(6) | (5) | 23(5)
23(6) | (1) | 23(1)
23(6) | (4) | 23(4)
23(7) | 47 | 47
23(7) | (1) | 23(1)
23(7) | (4) | 23(4)
23(7) | (5) | 23(5)
23(9) | 22 | 22
23(10) | 22 | 22
23(11) | 22(4) | 22(4)
23(11) | 22 | 22
23(12) | (2)(c) | 23(2)(c)
23(13) | (2)(c) | 23(2)(c)
23(13) | (12) | 23(12)
23(14) | 47 | 47
23(14) | (2)(c) | 23(2)(c)
23(14) | (12) | 23(12)
23(15) | (14) | 23(14)
23(16) | (2) | 23(2)
23(16) | (5) | 23(5)
23(17) | (5) | 23(5)
23(18) | (16) | 23(16)
23(18) | (17) | 23(17)
23(19) | (2)(c) | 23(2)(c)
23(19) | (e) | 23(2)(e)
23(19) | (f) | 23(2)(f)
23(19) | (g) | 23(2)(g)
23(19) | (h) | 23(2)(h)
23(19) | (i) | 23(2)(i)
23(20) | (2)(f) | 23(2)(f)
23(20) | (g) | 23(2)(g)
23(20) | (h) | 23(2)(h)
23(21) | (20) | 23(20)
23(21) | (2)(f) | 23(2)(f)
23(21) | (20) | 23(20)
24(1) | 23 | 23
24(4) | (2) | 24(2)
24(4) | (3) | 24(3)
25(1) | 23(2)(i) | 23(2)(i)
25(2) | 47(1) | 47(1)
25(2) | 23(2)(i) | 23(2)(i)
25(3)(b) | (a) | 25(3)(a)
25(5) | (4) | 25(4)
25(7) | (6) | 25(6)
26(4) | (3)(a) | 26(3)(a)
26(5) | (4) | 26(4)
26(6) | (2) | 26(2)
27(1) | 7 | 7
27(4) | (3)(a) | 27(3)(a)
27(5) | (4) | 27(4)
27(6) | (2) | 27(2)
28(1) | (3) | 28(3)
28(1) | (4) | 28(4)
28(1) | (2) | 28(2)
28(2) | (1) | 28(1)
28(3) | (1)(b) | 28(1)(b)
28(3) | (d) | 28(1)(d)
28(3) | (2) | 28(2)
28(4) | (1) | 28(1)
28(4)(a) | (1)(a) | 28(1)(a)
28(4)(b) | (1)(b) | 28(1)(b)
28(4)(c) | (1)(c) | 28(1)(c)
28(4)(d) | (1)(d) | 28(1)(d)
28(6) | (7) | 28(7)
28(6)(a) | 23(1)(c) | 23(1)(c)
28(6)(a) | 23(5) | 23(5)
28(6)(a) | 23(1)(c) | 23(1)(c)
28(7) | (6) | 28(6)
28(7)(a) | (2) | 28(2)
28(8) | 23(4) | 23(4)
28(9) | 23(5) | 23(5)
28(9) | 23(4) | 23(4)
29(1) | 28 | 28
29(4) | (3) | 29(3)
30(2) | (1) | 30(1)
30(2)(a) | 23(2)(d) | 23(2)(d)
30(4) | (1) | 30(1)
30(4) | (2) | 30(2)
30(4) | (3) | 30(3)
30(5) | 22(5) | 22(5)
31(2) | (1) | 31(1)
31(4) | (3) | 31(3)
32(5) | (2) | 32(2)
32(6) | (1) | 32(1)
32(6) | (5) | 32(5)
33(2)(b) | (a) | 33(2)(a)
33(2)(d) | (a) | 33(2)(a)
33(2)(d) | (c) | 33(2)(c)
34(2) | (1) | 34(1)
34(3) | (1) | 34(1)
34(3) | (1) | 34(1)
34(4) | (1) | 34(1)
36(2) | (1) | 36(1)
37(1) | 36 | 36
37(2) | (1) | 37(1)
37(2) | 36 | 36
37(2) | (c) | 37(1)(c)
37(2) | (d) | 37(1)(d)
37(2) | (e) | 37(1)(e)
37(2) | (f) | 37(1)(f)
37(2) | (g) | 37(1)(g)
37(2) | (1) | 37(1)
37(3) | (2) | 37(2)
37(4) | (3) | 37(3)
37(5) | (1) | 37(1)
37(5) | (2) | 37(2)
38(2) | (1)(a)(iv) | 38(1)(a)(iv)
39(1) | 36 | 36
39(2)(c) | 36 | 36
40(b) | 41 | 41
42(1)(e) | 22 | 22
42(1)(e) | 23 | 23
42(1)(e) | 24 | 24
42(1)(e) | 26 | 26
42(1)(e) | 27 | 27
42(1)(e) | 31 | 31
42(2) | (1) | 42(1)
42(2)(c) | (b) | 42(2)(b)
42(3) | (2)(c) | 42(2)(c)
42(4) | (2)(c) | 42(2)(c)
42(5) | (2)(c) | 42(2)(c)
42(5) | (4) | 42(4)
42(6) | (2)(c) | 42(2)(c)
42(7) | (1) | 42(1)
43(2) | (1) | 43(1)
43(3) | (1) | 43(1)
44(2) | (1)(b) | 44(1)(b)
44(3) | (1) | 44(1)
44(8) | (1) | 44(1)
44(8) | (6) | 44(6)
44(9) | 46(2) | 46(2)
44(10) | 35(1) | 35(1)
45(1)(b) | (a) | 45(1)(a)
45(4) | 10 | 10
46(1) | (2) | 46(2)
46(2) | (1) | 46(1)
46(3) | (4) | 46(4)
46(4) | (1) | 46(1)
46(4) | (2) | 46(2)
46(4) | (3) | 46(3)
47(4) | (3) | 47(3)
48(9)(b) | 57 | 57
50(3) | (2) | 50(2)
50(5) | (2) | 50(2)
51(3) | (2) | 51(2)
51(5) | (2) | 51(2)
52(a) | 22 | 22
54(1) | 41 | 41
54(2) | (1) | 54(1)
54(2) | 3 | 3
54(2)(a) | 57 | 57
57(2) | (1) | 57(1)
57(3) | (2)(d) | 57(2)(d)
57(4) | 42 | 42"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Registration of Criminals Act 1949. -/
noncomputable def toRegistrationOfCriminalsAct : Tree Ref := refs% "
2(4)(a) | 2A | Part2A
28(5) | 7E(2)(d) | 7E(2)(d)"

theorem toRegistrationOfCriminalsAct_checked : Checked provisions RegistrationOfCriminalsAct.provisions toRegistrationOfCriminalsAct .nil :=
  checked RegistrationOfCriminalsAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
9(8) | 27 | 27
9(8) | 378 | 378
12(1)(g) | 204(1) | 204(1)
13(6) | 391 | 391
14(4) | 6 | Part6
15(3)(b) | 6 | Part6
28(1)(d) | 149 | 149
28(1)(d) | 149A | 149A
28(1)(d) | 154 | 154
28(3) | 148 | 148
28(3) | 149 | 149
28(3) | 154 | 154"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Accounting Standards Act 2007. -/
noncomputable def toAccountingStandardsAct : Tree Ref := refs% "
12(1)(c)(i) | 3 | Part3"

theorem toAccountingStandardsAct_checked : Checked provisions AccountingStandardsAct.provisions toAccountingStandardsAct .nil :=
  checked AccountingStandardsAct.sorted (by decide +kernel)

/-- To Income Tax Act 1947. -/
noncomputable def toIncomeTaxAct : Tree Ref := refs% "
42(2)(c)(ii) | 37(3) | 37(3)
42(2)(c)(ii) | 37(3) | 37(3)"

theorem toIncomeTaxAct_checked : Checked provisions IncomeTaxAct.provisions toIncomeTaxAct .nil :=
  checked IncomeTaxAct.sorted (by decide +kernel)

/-- To Limitation Act 1959. -/
noncomputable def toLimitationAct : Tree Ref := refs% "
42(6) | 33(2) | 33(2)"

theorem toLimitationAct_checked : Checked provisions LimitationAct.provisions toLimitationAct .nil :=
  checked LimitationAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
50(4)(a) | 5 | Chap5
50(4)(a) | 5A | Chap5A
51(4)(a) | 5 | Chap5
51(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
50(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

def counts : Counts := ⟨761, 288, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toRegistrationOfCriminalsAct.size + toCompaniesAct.size + toAccountingStandardsAct.size + toIncomeTaxAct.size + toLimitationAct.size + toPenalCode.size + toLimitedLiabilityPartnershipsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toRegistrationOfCriminalsAct_checked
#print axioms toCompaniesAct_checked
#print axioms toAccountingStandardsAct_checked
#print axioms toIncomeTaxAct_checked
#print axioms toLimitationAct_checked
#print axioms toPenalCode_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.CharitiesAct
