import Law
import Tables.PresidentialElectionsAct
import Tables.ParliamentaryElectionsAct
import Tables.ConstitutionOfTheRepublicOfSingapore
import Tables.AccountingStandardsAct
import Tables.PoliticalDonationsAct
import Tables.ElectronicTransactionsAct
import Tables.CriminalProcedureCode
import Tables.PublicOrderAct
import Tables.CriminalLawTemporaryProvisionsAct
import Tables.PenalCode
import Tables.AdministrationOfJusticeProtectionAct
import Tables.LimitedLiabilityPartnershipsAct
/-! Presidential Elections Act 1991. 2020 Revised Edition. 457 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PresidentialElectionsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 5A | 5A
2(1) | 2 | Part2Div2
2(1) | 2 | Part2
2(1)(c) | 3 | Part2Div3
2(1)(c) | 2 | Part2
2(1)(c) | 8E | 8E
2(1)(b) | 43 | 43
2(1)(b) | 18 | 18
2(1)(b) | 43(2A) | 43(2A)
2(1)(b) | 5A | 5A
2(1)(b) | 5B | 5B
2(1)(b) | 3 | 3
2(1)(b) | 8E | 8E
2(1)(c) | 29 | 29
2(2)(b) | (a) | 2(1)(a)
2(2)(b) | (b) | 2(1)(b)
4(2) | (1) | 4(1)
5A(1) | The Schedule | Sch
5A(2) | the Schedule | Sch
5A(3) | (2) | 5A(2)
5A(4) | the Schedule | Sch
5A(4) | the Schedule | Sch
5A(5) | the Schedule | Sch
5A(5) | (2) | 5A(2)
5A(5) | (4) | 5A(4)
5B(4) | (1) | 5B(1)
5B(4) | (2)(c) | 5B(2)(c)
5B(4) | (3)(d) | 5B(3)(d)
5C(1)(d) | (a) | 5C(1)(a)
5C(1)(d) | (b) | 5C(1)(b)
5C(1)(d) | (c) | 5C(1)(c)
5C(2) | (1)(a) | 5C(1)(a)
5C(2) | (b) | 5C(1)(b)
5C(3) | (1)(c) | 5C(1)(c)
7A(1) | 16(7) | 16(7)
7A(1) | (8) | 16(8)
7A(3) | (1) | 7A(1)
7A(3) | 6 | 6
7A(3) | 7 | 7
8A(1) | (2) | 8A(2)
8A(2)(a) | (b) | 8A(2)(b)
8A(2)(b) | 3 | Part2Div3
8D(2) | (1) | 8D(1)
8G(2)(a) | (b) | 8G(2)(b)
8G(4) | (3) | 8G(3)
8H(2)(a) | (b) | 8H(2)(b)
8H(2)(a) | (c) | 8H(2)(c)
8H(2)(b) | (c) | 8H(2)(c)
8H(4) | (3) | 8H(3)
8H(5) | (2)(b) | 8H(2)(b)
8H(5) | (4)(d)(ii) | 8H(4)(d)(ii)
8H(6) | (2)(b) | 8H(2)(b)
8H(6) | (4)(d)(ii) | 8H(4)(d)(ii)
8H(7) | (2)(b) | 8H(2)(b)
8H(7)(c) | (2) | 8H(2)
8H(7)(c) | (3) | 8H(3)
8H(7)(c) | (4) | 8H(4)
8H(8) | (2)(b) | 8H(2)(b)
8H(8)(a) | (2)(b) | 8H(2)(b)
8H(8)(b) | (4)(d)(ii) | 8H(4)(d)(ii)
8H(9) | (2)(b) | 8H(2)(b)
8H(9) | (4)(d)(ii) | 8H(4)(d)(ii)
8K(2) | (1) | 8K(1)
8K(3) | (1) | 8K(1)
8K(3) | (2) | 8K(2)
8L(5) | 81 | 81
8L(6) | (1) | 8L(1)
8L(6) | (5) | 8L(5)
9(5) | (3)(c) | 9(3)(c)
9(5) | (4) | 9(4)
9(6) | 7 | 7
10(1) | 6 | 6
10(1A) | 13 | 13
10(3) | (1) | 10(1)
10(4) | 13 | 13
10(7) | 7 | 7
10(7) | (1) | 10(1)
11(1) | 8 | 8
11A(1) | (3) | 11A(3)
11A(1)(b) | 11 | 11
11A(1)(b) | 12 | 12
11A(2) | (3) | 11A(3)
11A(2) | (1) | 11A(1)
11A(2) | 12 | 12
11A(3) | (1) | 11A(1)
11A(4) | 82 | 82
12(1)(d) | 10 | 10
12(4) | (1) | 12(1)
12(6) | 71 | 71
14 | 11 | 11
14 | 13 | 13
15(2) | 11 | 11
15(2) | 12 | 12
15(2) | (1) | 15(1)
16(1A) | (3A) | 16(3A)
16(2) | (1) | 16(1)
16(3) | (1) | 16(1)
16(3) | (1A) | 16(1A)
16(5) | 6(1) | 6(1)
16(6) | (5)(a) | 16(5)(a)
16(8) | (7) | 16(7)
19(5) | (4) | 19(4)
20(2) | (1) | 20(1)
20(4) | (3) | 20(3)
20(5) | (3) | 20(3)
20(5) | (4) | 20(4)
21(2) | (1) | 21(1)
21(5) | (4) | 21(4)
22(1) | (2) | 22(2)
22(1) | (3A) | 22(3A)
22(3) | (2) | 22(2)
22(4) | 33C(3)(b) | 33C(3)(b)
22(4) | 36C | 36C
22(4) | 36DA | 36DA
22(4) | 16(5) | 16(5)
22(7) | 45(1B) | 45(1B)
22(9) | (8) | 22(8)
22(10) | (8) | 22(8)
22A(1) | 52 | 52
22A(1)(b) | 18(1) | 18(1)
22A(5) | (4) | 22A(4)
23(2)(a) | 11(5) | 11(5)
23(2)(a) | (6) | 11(6)
23A(2) | (1)(a) | 23A(1)(a)
23A(2) | (b) | 23A(1)(b)
23A(3) | (1)(a) | 23A(1)(a)
23A(3) | (b) | 23A(1)(b)
24(3) | (2) | 24(2)
24(4) | (2) | 24(2)
24(4) | (3) | 24(3)
24(4) | (2) | 24(2)
25(4) | (4AA) | 25(4AA)
26(3) | 32(10) | 32(10)
26(3) | (12) | 32(12)
26(3) | (2) | 26(2)
26(4) | (2) | 26(2)
26(7) | (6) | 26(6)
26(8) | (7) | 26(7)
26(9) | (8) | 26(8)
26(9) | (11) | 26(11)
26(10) | (8) | 26(8)
26(11) | 6 | 6
27(3) | (1) | 27(1)
27(4) | (1) | 27(1)
31A(1)(b) | (a) | 31A(1)(a)
31A(2) | (1) | 31A(1)
31A(2) | (1A) | 31A(1A)
31A(3) | 36C | 36C
31A(4) | 36C | 36C
32(2A)(b)(i) | 31 | 31
32(7) | 71 | 71
32(8) | 32B | 32B
32(8A) | 32B | 32B
32(8D) | (8C) | 32(8C)
32(8D) | 32B | 32B
32(9) | 32B | 32B
32(10) | (8) | 32(8)
32(10) | (8D) | 32(8D)
32(10)(d) | (11) | 32(11)
32(11A) | 71 | 71
32(12) | (10) | 32(10)
32A(1) | 36DB | 36DB
32A(1)(b) | (2) | 32A(2)
32A(2)(a) | 32(8)(b) | 32(8)(b)
32A(2)(a) | (8D)(b) | 32(8D)(b)
32A(2)(b) | (1)(a) | 32A(1)(a)
32A(2A) | (2) | 32A(2)
32A(2A)(a) | (b)(ii) | 32A(2A)(b)(ii)
32A(3) | (1) | 32A(1)
32A(4) | 32 | 32
32A(5) | 32(8)(b) | 32(8)(b)
32A(5) | (8D)(b) | 32(8D)(b)
32A(6) | (5) | 32A(5)
32A(6)(d) | 32(11) | 32(11)
32B(2) | (1) | 32B(1)
32B(2)(b) | 32(8C) | 32(8C)
32B(3) | 32 | 32
32B(3) | 33 | 33
33(2) | (2A) | 33(2A)
33(4) | 71 | 71
33A(1) | 6 | 6
33A(2) | (1) | 33A(1)
33A(3) | (1) | 33A(1)
33A(3) | 16 | 16
33B(1) | 16 | 16
33B(1)(a) | (2) | 33B(2)
33B(2) | 33A(1) | 33A(1)
33B(3) | (2) | 33B(2)
33C(1) | 16(5) | 16(5)
33C(1)(a) | 33B(2) | 33B(2)
33D(1) | 33B | 33B
33D(1) | 33C | 33C
33D(1) | 17 | 17
33D(1) | 34 | 34
34(1) | 32(8)(a) | 32(8)(a)
34(1) | (8D)(a) | 32(8D)(a)
34(1) | 32A(5) | 32A(5)
34(2) | 6 | 6
36(2) | (1) | 36(1)
36A(1)(f) | 11 | 11
36A(2) | (1) | 36A(1)
36A(2)(b) | (a) | 36A(2)(a)
36B(1) | (3) | 36B(3)
36B(1)(f) | 11 | 11
36B(2) | (1) | 36B(1)
36B(2)(b) | (a) | 36B(2)(a)
36B(3) | (1) | 36B(1)
36B(3)(c) | 10 | 10
36B(3)(d) | 11(5) | 11(5)
36B(4) | (1) | 36B(1)
36B(4) | 7 | 7
36B(4) | 9 | 9
36B(4) | 15 | 15
36C(2)(f) | (3) | 36C(3)
36C(4) | (1) | 36C(1)
36C(4) | (2) | 36C(2)
36C(4)(b) | (a) | 36C(4)(a)
36C(5) | (2) | 36C(2)
36C(5) | (4) | 36C(4)
36C(6) | (1) | 36C(1)
36C(6) | (2) | 36C(2)
36C(7) | 33C(3) | 33C(3)
36D | 33C(3) | 33C(3)
36D | 36C | 36C
36DA(4)(a) | 36DB(2) | 36DB(2)
36DA(4)(a) | 36DB(5)(b)(ii) | 36DB(5)(b)(ii)
36DA(4)(b) | (5)(b)(iii) | 36DA(5)(b)(iii)
36DA(5)(b) | (2) | 36DA(2)
36DA(6) | 16(5) | 16(5)
36DA(7) | 33C(3) | 33C(3)
36DA(9) | 18(1)(c) | 18(1)(c)
36DB(2)(a) | 36DA(2) | 36DA(2)
36DB(4) | (5)(b)(ii) | 36DB(5)(b)(ii)
36DB(5)(b) | (2) | 36DB(2)
36DB(5)(b)(ii) | (4) | 36DB(4)
36DB(6) | 16(5) | 16(5)
36DB(7) | 33C(3) | 33C(3)
36E(2) | (1) | 36E(1)
36E(3) | (1) | 36E(1)
36E(3) | (2) | 36E(2)
36E(6) | (1) | 36E(1)
36F(2) | (1) | 36F(1)
36F(3) | (1) | 36F(1)
36F(3) | (2) | 36F(2)
36F(4) | (1) | 36F(1)
37(1)(h) | 33B(2) | 33B(2)
41(c) | (a) | 41(a)
41(c) | (b) | 41(b)
42(1)(c)(ii) | 60AA | 60AA
42(1)(f) | 56 | 56
42(1)(g) | (a) | 42(1)(a)
42(1)(h) | (b) | 42(1)(b)
42(1)(i) | (c) | 42(1)(c)
42(1)(j) | (d) | 42(1)(d)
42(1)(j) | (e) | 42(1)(e)
42(1)(k) | (f) | 42(1)(f)
42(2) | (1)(d) | 42(1)(d)
42(2) | (e) | 42(1)(e)
42(3) | 38 | 38
42(3) | 40 | 40
42(3) | 41 | 41
42(3) | (1)(c) | 42(1)(c)
42(3) | (d) | 42(1)(d)
42(3) | (e) | 42(1)(e)
42(4) | (1)(c) | 42(1)(c)
42(5) | (1)(c) | 42(1)(c)
43(6) | (5) | 43(5)
43(6) | (3A) | 43(3A)
45(1B) | (1) | 45(1)
46(2) | (1) | 46(1)
46(2) | (1A) | 46(1A)
47(2A) | (2) | 47(2)
47(3) | 34 | 34
47(4A) | (4) | 47(4)
47(5) | (4) | 47(4)
47(5) | 34 | 34
47(10) | (9) | 47(9)
50(1A) | (1) | 50(1)
50(3) | (1) | 50(1)
50(4) | 6 | 6
50(4) | (3) | 50(3)
51(2) | (1) | 51(1)
52(2) | 61 | 61
53(1A) | (1) | 53(1)
53(3) | (2) | 53(2)
53(5) | (4) | 53(4)
53(6) | (1A) | 53(1A)
53(6) | (4) | 53(4)
56(1)(a) | 47(1) | 47(1)
56(3) | (1) | 56(1)
56(3) | (2) | 56(2)
56(3) | 42 | 42
59(1) | (4) | 59(4)
59(2) | (3) | 59(3)
59(3) | (1) | 59(1)
59(4) | 16 | 16
60A(1) | (2) | 60A(2)
60A(2) | (1) | 60A(1)
60A(3) | (1) | 60A(1)
60A(4) | (3) | 60A(3)
60AA(1)(a) | 42(1)(c)(ii) | 42(1)(c)(ii)
60AA(2) | (1)(b) | 60AA(1)(b)
60AA(3) | (2) | 60AA(2)
60B(2) | (1) | 60B(1)
60B(3) | (2) | 60B(2)
60C(2) | (1) | 60C(1)
60C(3) | (2) | 60C(2)
60D(1) | 42(1) | 42(1)
60D(1) | (4) | 42(4)
60D(1) | 60AA(2) | 60AA(2)
60D(1) | 60A(3) | 60A(3)
60D(1) | 60B(2) | 60B(2)
60D(1) | 60C(2) | 60C(2)
60D(1)(a) | 42(1)(c) | 42(1)(c)
60D(1)(a) | (d) | 42(1)(d)
60D(1)(a) | (e) | 42(1)(e)
60D(1)(a) | 60A(1) | 60A(1)
60D(1)(a) | 60B(1) | 60B(1)
60D(1)(a) | 60C(1) | 60C(1)
60D(1)(a) | 60AA(1)(b) | 60AA(1)(b)
60D(2) | (1) | 60D(1)
61(3) | 4 | Part4
61(3) | 20 | 20
62(2) | (1) | 62(1)
62(3) | (1) | 62(1)
62(4) | (2) | 62(2)
62(5) | (1)(a) | 62(1)(a)
62(5) | (b) | 62(1)(b)
62A(3)(a) | (1) | 62A(1)
62A(3)(a) | (2) | 62A(2)
63(2) | (1) | 63(1)
63(3) | (1) | 63(1)
63(4) | (2) | 63(2)
64(1) | (2) | 64(2)
64(3) | (1) | 64(1)
64(4) | (3) | 64(3)
65(3) | (2) | 65(2)
65(7) | (1) | 65(1)
65(7) | (1A) | 65(1A)
65(7) | (2) | 65(2)
67(2) | (1) | 67(1)
67(3) | (2) | 67(2)
68 | 71 | 71
69(2) | (1) | 69(1)
72(1) | 71 | 71
72(3) | 71 | 71
72(4) | (3)(a) | 72(3)(a)
72(5) | 71 | 71
72(6) | 71 | 71
73 | 71 | 71
73(a) | 71(a) | 71(a)
73(a) | (b) | 71(b)
73(a) | (c) | 71(c)
73(a) | (d) | 71(d)
73(a) | (e) | 71(e)
73(b) | 71(f) | 71(f)
74 | 71 | 71
75(1) | 71 | 71
75(2) | (1) | 75(1)
76(1) | 71 | 71
76(2) | 71 | 71
77(1) | (2) | 77(2)
77(1) | (3) | 77(3)
77(1) | 71 | 71
77(2) | 71 | 71
77(2) | (1) | 77(1)
77(3) | 71 | 71
77(3)(a) | 57 | 57
77(4) | 71 | 71
77(5) | (3) | 77(3)
79(1) | 71 | 71
79(1)(a) | 22 | 22
79(3) | 71 | 71
80 | 71 | 71
80 | 33 | 33
82(2) | (1) | 82(1)
82(2)(c) | 11A | 11A
83(2) | (1) | 83(1)
83(3) | (2) | 83(2)
83A(3) | (2) | 83A(2)
83A(5) | (2) | 83A(2)
83B(3) | (2) | 83B(2)
83B(5) | (2) | 83B(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Parliamentary Elections Act 1954. -/
noncomputable def toParliamentaryElectionsAct : Tree Ref := refs% "
2(1)(b) | 8 | 8
2(1)(b) | 9 | 9
2(1)(b) | 3 | 3
10(1) | 28(1) | 28(1)
21(6) | 12 | 12
22(3A) | 13A(3) | 13A(3)
22A(1)(a) | 13A | 13A"

theorem toParliamentaryElectionsAct_checked : Checked provisions ParliamentaryElectionsAct.provisions toParliamentaryElectionsAct .nil :=
  checked ParliamentaryElectionsAct.sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
2(1)(b) | 18 | 18
2(1)(b) | 19B(1) | 19B(1)
5A(1) | 19B(1) | 19B(1)
5B(1) | 19B(1) | 19B(1)
5B(2) | 19B(1) | 19B(1)
5B(2)(a) | 19B(2)(b)(i) | 19B(2)(b)(i)
5B(2)(b) | 19B(2)(b)(ii) | 19B(2)(b)(ii)
5B(3) | 19B(1) | 19B(1)
5B(3)(a) | 19B(2)(c)(i) | 19B(2)(c)(i)
5B(3)(b) | 19B(2)(c)(ii) | 19B(2)(c)(ii)
5B(3)(c) | 19B(2)(c)(iii) | 19B(2)(c)(iii)
5B(4) | 19B(2) | 19B(2)
5C(1)(a) | 19(4)(a)(ii) | 19(4)(a)(ii)
5C(1)(a) | (b)(ii) | 19(4)(b)(ii)
5C(1)(a) | (5)(a)(ii) | 19(5)(a)(ii)
5C(1)(a) | (b)(ii) | 19(5)(b)(ii)
5C(1)(a) | (c)(ii) | 19(5)(c)(ii)
5C(1)(b) | 19(4)(a)(iii) | 19(4)(a)(iii)
5C(1)(c) | 19(4)(a)(iv) | 19(4)(a)(iv)
8A(1)(a) | 19(2)(e) | 19(2)(e)
8A(1)(b) | 19(2)(g) | 19(2)(g)
8E(1) | 19B | 19B
36C(1)(f) | 17A(2) | 17A(2)
36C(3) | 17A(2) | 17A(2)
36DA(2) | 17A(2) | 17A(2)
36DB(2) | 17A(2) | 17A(2)
36E(1)(j) | 17A(2) | 17A(2)"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

/-- To Accounting Standards Act 2007. -/
noncomputable def toAccountingStandardsAct : Tree Ref := refs% "
5C(2)(a) | 3 | Part3"

theorem toAccountingStandardsAct_checked : Checked provisions AccountingStandardsAct.provisions toAccountingStandardsAct .nil :=
  checked AccountingStandardsAct.sorted (by decide +kernel)

/-- To Political Donations Act 2000. -/
noncomputable def toPoliticalDonationsAct : Tree Ref := refs% "
9(4)(a) | 18(4) | 18(4)
56(4) | 3(1) | 3(1)"

theorem toPoliticalDonationsAct_checked : Checked provisions PoliticalDonationsAct.provisions toPoliticalDonationsAct .nil :=
  checked PoliticalDonationsAct.sorted (by decide +kernel)

/-- To Electronic Transactions Act 2010. -/
noncomputable def toElectronicTransactionsAct : Tree Ref := refs% "
60A(4)(b) | 26 | 26
60D(2) | 26 | 26"

theorem toElectronicTransactionsAct_checked : Checked provisions ElectronicTransactionsAct.provisions toElectronicTransactionsAct .nil :=
  checked ElectronicTransactionsAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
61(3) | 34 | 34
61(3) | 39 | 39
61(3) | 40 | 40
61(3) | 111 | 111
61(3) | 258 | 258
61(3) | 260 | 260
61(3) | 261 | 261
61(3) | 280 | 280"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Public Order Act 2009. -/
noncomputable def toPublicOrderAct : Tree Ref := refs% "
62A(1) | 12 | 12
62A(1) | 13 | 13
62A(1) | 14 | 14
62A(1) | 7 | 7
62A(1) | 2 | Part2
62A(1) | 6 | 6
62A(2) | 14 | 14
62A(2) | 6 | 6
62A(2) | 7 | 7
62A(2) | 2 | Part2
62A(3) | 2 | Part2
62A(3)(b) | 14 | 14
62A(3)(b)(i) | 6 | 6
62A(3)(b)(ii) | 8(1) | 8(1)
62A(3)(b)(ii) | 8(2) | 8(2)"

theorem toPublicOrderAct_checked : Checked provisions PublicOrderAct.provisions toPublicOrderAct .nil :=
  checked PublicOrderAct.sorted (by decide +kernel)

/-- To Criminal Law (Temporary Provisions) Act 1955. -/
noncomputable def toCriminalLawTemporaryProvisionsAct : Tree Ref := refs% "
65(1)(b) | 30(1)(b) | 30(1)(b)
65(4) | 30(1)(b) | 30(1)(b)
65(6) | 30(1)(b) | 30(1)(b)"

theorem toCriminalLawTemporaryProvisionsAct_checked : Checked provisions CriminalLawTemporaryProvisionsAct.provisions toCriminalLawTemporaryProvisionsAct .nil :=
  checked CriminalLawTemporaryProvisionsAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
66(b) | 141 | 141
83A(4)(a) | 5 | Chap5
83A(4)(a) | 5A | Chap5A
83B(4)(a) | 5 | Chap5
83B(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Administration of Justice (Protection) Act 2016. -/
noncomputable def toAdministrationOfJusticeProtectionAct : Tree Ref := refs% "
72(4) | 4(1) | 4(1)"

theorem toAdministrationOfJusticeProtectionAct_checked : Checked provisions AdministrationOfJusticeProtectionAct.provisions toAdministrationOfJusticeProtectionAct .nil :=
  checked AdministrationOfJusticeProtectionAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
83A(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
34(2) | 15 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
61(3) | 1 | severalDivisions"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨1129, 455, 0, 1, 1⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toParliamentaryElectionsAct.size + toConstitutionOfTheRepublicOfSingapore.size + toAccountingStandardsAct.size + toPoliticalDonationsAct.size + toElectronicTransactionsAct.size + toCriminalProcedureCode.size + toPublicOrderAct.size + toCriminalLawTemporaryProvisionsAct.size + toPenalCode.size + toAdministrationOfJusticeProtectionAct.size + toLimitedLiabilityPartnershipsAct.size, 0, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toParliamentaryElectionsAct_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked
#print axioms toAccountingStandardsAct_checked
#print axioms toPoliticalDonationsAct_checked
#print axioms toElectronicTransactionsAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toPublicOrderAct_checked
#print axioms toCriminalLawTemporaryProvisionsAct_checked
#print axioms toPenalCode_checked
#print axioms toAdministrationOfJusticeProtectionAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.PresidentialElectionsAct
