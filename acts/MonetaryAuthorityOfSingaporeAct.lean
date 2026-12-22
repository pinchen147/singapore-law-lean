import Law
import Tables.MonetaryAuthorityOfSingaporeAct
import Tables.CompaniesAct
import Tables.CurrencyAct
import Tables.PersonalDataProtectionAct
import Tables.FinancialProcedureAct
import Tables.CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct
import Tables.SecuritiesAndFuturesAct
import Tables.PaymentAndSettlementSystemsFinalityAndNettingAct
import Tables.BankingAct
import Tables.ElectronicTransactionsAct
import Tables.RegistrationOfCriminalsAct
import Tables.FinancialAdvisersAct
import Tables.InsuranceAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.DepositInsuranceAndPolicyOwnersProtectionSchemesAct
import Tables.FinanceCompaniesAct
import Tables.EmploymentAct
import Tables.PaymentServicesAct
import Tables.EvidenceAct
import Tables.ExchangesDemutualisationAndMergerAct
import Tables.InterpretationAct
import Tables.GovernmentSecuritiesAct
import Tables.TrustCompaniesAct
import Tables.ConstitutionOfTheRepublicOfSingapore
/-! Monetary Authority of Singapore Act 1970. 2020 Revised Edition. 1280 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MonetaryAuthorityOfSingaporeAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 16(2) | 16(2)
Sch | 23(8) | 23(8)
Sch | (9) | 23(9)
Sch | (10) | 23(10)
Sch | 31(4) | 31(4)
Sch | 39(6) | 39(6)
Sch | 40(2) | 40(2)
Sch | (9) | 40(9)
Sch | 49 | 49
Sch | 51(2) | 51(2)
Sch | 52(1) | 52(1)
Sch | (2) | 52(2)
Sch | 54(1) | 54(1)
Sch | (2) | 54(2)
Sch | 55(1) | 55(1)
Sch | 57(1) | 57(1)
Sch | (6) | 57(6)
Sch | 58(7) | 58(7)
Sch | 93(1) | 93(1)
Sch | 96 | 96
Sch | 98 | 98
Sch | 121(5) | 121(5)
2 | 3 | 3
2 | 8(1) | 8(1)
2 | 9(1) | 9(1)
2 | 145 | 145
3(3A) | (3) | 3(3)
3(3B)(a) | (3A) | 3(3A)
3(3B)(b) | (3A) | 3(3A)
3(4) | (3A) | 3(3A)
4(1A) | (1) | 4(1)
4(1A) | (b) | 4(1)(b)
4(1A) | (d) | 4(1)(d)
5(3) | (2) | 5(2)
6(3) | (4) | 6(4)
6(3A) | (3) | 6(3)
6A(2) | (1) | 6A(1)
7(3)(b) | 8 | 8
7(3)(b) | 9 | 9
8(1) | 7(3)(b) | 7(3)(b)
8(3) | (2)(b) | 8(2)(b)
8(3) | (c) | 8(2)(c)
8(3) | 9 | 9
9(1) | 8 | 8
9(6) | (3) | 9(3)
9(7)(a) | (6) | 9(6)
9(7)(b) | (3) | 9(3)
9(7)(b) | (6) | 9(6)
10(2) | 8(1) | 8(1)
10(2)(g) | 13 | 13
11 | 8(1) | 8(1)
11A | 9(5)(b) | 9(5)(b)
13(2) | (1) | 13(1)
13A(3) | (2) | 13A(2)
13B(1) | 13A(2) | 13A(2)
13B(2) | (1) | 13B(1)
14 | 14A | 14A
14 | 14B | 14B
14 | 14C | 14C
14(b) | 14D | 14D
14A(1) | (3) | 14A(3)
14A(2) | (3) | 14A(3)
14A(2)(c) | (a) | 14A(2)(a)
14A(2)(c) | (b) | 14A(2)(b)
14A(3) | (1) | 14A(1)
14A(3) | (2) | 14A(2)
14A(4) | (3) | 14A(3)
14A(5) | (1) | 14A(1)
14A(5) | (2) | 14A(2)
14B(2)(c)(iii) | (i) | 14B(2)(c)(i)
14B(2)(c)(iii) | (ii) | 14B(2)(c)(ii)
14B(3) | (1) | 14B(1)
14B(3) | (2) | 14B(2)
14B(4) | (3) | 14B(3)
14C(2) | (1) | 14C(1)
14C(3) | (2) | 14C(2)
14D | 14A | 14A
14D | 14B | 14B
14D | 14C | 14C
16(2) | the Schedule | Sch
19(2) | (1) | 19(1)
19(2) | 18 | 18
19(4) | (1) | 19(1)
20 | 18 | 18
22A(1) | (2) | 22A(2)
22A(1) | 22(f) | 22(f)
22A(1) | (g) | 22(g)
22A(1) | (h) | 22(h)
22A(2) | (1) | 22A(1)
22A(2) | 22(b) | 22(b)
22A(2) | (d) | 22(d)
22A(2) | (e) | 22(e)
23(1) | 4(2) | 4(2)
23(1)(ga)(i) | 5A | Part5A
23(1)(ga)(iii) | 5A | Part5A
23(2) | (1)(o) | 23(1)(o)
23(2) | 30(d) | 30(d)
23(3) | (1) | 23(1)
23(4) | (1) | 23(1)
23(5) | (1) | 23(1)
23(6) | (5) | 23(5)
23(6)(b) | 4(1)(a) | 4(1)(a)
23(7A) | 4B | Part4B
23(7A)(a) | 5B | Part4BDiv5B
23(8) | the Schedule | Sch
23(9) | the Schedule | Sch
23(10) | the Schedule | Sch
27(2) | (1) | 27(1)
27(3) | (2) | 27(2)
27(5) | 27A | 27A
27(5) | 27B | 27B
27(5) | 28 | 28
27A(2) | (1)(a) | 27A(1)(a)
27A(2) | (1)(b) | 27A(1)(b)
27A(3) | (1) | 27A(1)
27A(4) | (1)(a) | 27A(1)(a)
27A(5)(b) | (1)(b) | 27A(1)(b)
27A(5)(c) | (4) | 27A(4)
27A(6)(d) | 28 | 28
27A(7) | (6) | 27A(6)
27B(1A) | (1) | 27B(1)
27B(1B)(a) | (1A) | 27B(1A)
27B(1B)(b) | (1A) | 27B(1A)
27B(2)(a) | (1) | 27B(1)
27B(2)(b) | (1) | 27B(1)
27B(2)(c) | (1B) | 27B(1B)
27B(3) | 27A(6) | 27A(6)
27B(3) | 27A(7) | 27A(7)
27C(1)(b) | 27A | 27A
27C(1)(b) | 27B | 27B
27C(3) | 27A | 27A
27C(3) | 27B | 27B
27C(3) | (2) | 27C(2)
27C(4) | (3) | 27C(3)
27C(5) | (3) | 27C(3)
27C(6) | (1) | 27C(1)
27C(6) | 152(1) | 152(1)
27C(6) | 27A | 27A
27C(6) | 27B | 27B
27C(7) | (6) | 27C(6)
27C(7) | 27F | 27F
27C(7) | 155 | 155
27C(7) | 157 | 157
27C(7) | 160 | 160
27C(8) | 27D | 27D
27C(8) | 152(1) | 152(1)
27C(9) | 27D | 27D
27C(9) | 27E | 27E
27C(9) | 27F | 27F
27C(9) | 27A(6) | 27A(6)
27C(9) | 27A(7) | 27A(7)
27D(1) | 27C(1) | 27C(1)
27D(2) | (1) | 27D(1)
27D(2) | (1)(b) | 27D(1)(b)
27D(2) | (d) | 27D(1)(d)
27D(2) | 152(1) | 152(1)
27D(3) | (1) | 27D(1)
27D(4) | (1)(b) | 27D(1)(b)
27D(4) | (d) | 27D(1)(d)
27D(4) | (2) | 27D(2)
27D(4) | (1) | 27D(1)
27D(5) | (1)(b) | 27D(1)(b)
27D(5) | (d) | 27D(1)(d)
27D(5) | (1) | 27D(1)
27D(5) | (2) | 27D(2)
27E(1) | (2) | 27E(2)
27E(1) | 27C | 27C
27E(3) | (2)(c) | 27E(2)(c)
27E(4) | (1) | 27E(1)
27E(4) | (3) | 27E(3)
27E(5) | (1) | 27E(1)
27E(5) | (3) | 27E(3)
27E(6) | (1) | 27E(1)
27E(7) | (6) | 27E(6)
27F(1) | 27C | 27C
27F(1) | 152(1) | 152(1)
27F(1) | 152(1) | 152(1)
27F(2) | (1) | 27F(1)
27F(2) | 152(1) | 152(1)
27F(2) | 160 | 160
28(2) | (1) | 28(1)
28(3) | 27 | 27
28(7) | (1) | 28(1)
28(8) | (3) | 28(3)
28(8) | (2) | 28(2)
28A(3) | (2) | 28A(2)
28A(4) | (2) | 28A(2)
28A(5) | (4)(b) | 28A(4)(b)
28A(5) | (4)(b) | 28A(4)(b)
28A(6)(a) | (1) | 28A(1)
28A(6)(b) | (1) | 28A(1)
28A(6)(c) | (1) | 28A(1)
28B(2) | (1) | 28B(1)
29(1) | 28 | 28
29A(4) | (3) | 29A(3)
29A(8)(b) | (1) | 29A(1)
31(2)(b) | 49 | 49
31(2)(a) | 28 | 28
31(2)(b) | 41 | 41
31(3) | 33 | 33
31(3) | 37 | 37
31(3)(a) | 33 | 33
31(3)(b) | 33 | 33
31(3)(b) | 33 | 33
31(3)(b) | 33 | 33
31(4) | 38 | 38
31(4) | 39 | 39
31(4) | the Schedule | Sch
31(4) | 38(1) | 38(1)
31(4) | 38(1) | 38(1)
32(2) | (1) | 32(1)
33(1) | (2) | 33(2)
33(1)(c)(i) | 41 | 41
33(1)(c)(iv) | 28 | 28
33(2) | (1) | 33(1)
33(2) | (3) | 33(3)
33(3) | (2) | 33(2)
33(5) | (2) | 33(2)
33(5) | 28(5)(c) | 28(5)(c)
33(5) | (d) | 28(5)(d)
33(5)(b) | (2) | 33(2)
33(7) | (2)(a) | 33(2)(a)
34(3)(a) | 41 | 41
34(6) | (4) | 34(4)
34(6) | (5) | 34(5)
34(7) | (4) | 34(4)
34(7) | (6) | 34(6)
34(8) | (5) | 34(5)
34(9)(a)(i) | (ii) | 34(9)(a)(ii)
34(9)(a)(ii) | (i) | 34(9)(a)(i)
34(9)(a)(ii) | (ii) | 34(9)(a)(ii)
34(10) | (7) | 34(7)
34(10) | (8) | 34(8)
35(1)(b) | 41 | 41
35(1)(b) | 33(1)(c)(i) | 33(1)(c)(i)
35(3)(a)(ii) | 41 | 41
35(3)(a)(ii) | 33(1)(c)(i) | 33(1)(c)(i)
36(2)(a) | (1)(b) | 36(1)(b)
36(2)(b) | (1)(b) | 36(1)(b)
37(b) | 13B | 13B
38(2) | (1) | 38(1)
38(3) | (1)(a) | 38(1)(a)
38(4) | (1) | 38(1)
38(5) | (4) | 38(4)
38(6) | (4) | 38(4)
38(7) | 39 | 39
38(8)(a) | (7) | 38(7)
38(8)(b) | (7) | 38(7)
38(9) | (7) | 38(7)
38(9) | (8) | 38(8)
39(1) | 38(1) | 38(1)
39(2) | (1) | 39(1)
39(2)(b) | 38(1)(a) | 38(1)(a)
39(2)(d) | (a) | 39(2)(a)
39(2)(d) | 41 | 41
39(2)(e) | (a) | 39(2)(a)
39(2)(e) | (d) | 39(2)(d)
39(2)(f) | (a) | 39(2)(a)
39(2)(f) | (c) | 39(2)(c)
39(4) | 38(1)(a) | 38(1)(a)
39(6) | the Schedule | Sch
39(8) | (7) | 39(7)
39(9) | (10) | 39(10)
39(9) | (7) | 39(7)
39(10) | (7) | 39(7)
39(11) | (7) | 39(7)
39(13) | (12) | 39(12)
39(14) | (13) | 39(13)
40(2)(b) | the Schedule | Sch
40(2)(c) | 41 | 41
40(3) | (2)(c) | 40(2)(c)
40(3) | 41 | 41
40(4) | (2) | 40(2)
40(4)(b) | (a) | 40(4)(a)
40(5) | (4) | 40(4)
40(5)(a) | (4)(b) | 40(4)(b)
40(5)(b) | (2) | 40(2)
40(6) | (2) | 40(2)
40(7) | (1) | 40(1)
40(7) | (2) | 40(2)
40(9) | the Schedule | Sch
40A(3)(b) | (a) | 40A(3)(a)
40A(4)(b) | (a) | 40A(4)(a)
40A(5) | 41 | 41
41(2) | (1) | 41(1)
41(3) | 33(1)(c)(i) | 33(1)(c)(i)
41(3) | 34(3)(a) | 34(3)(a)
42(1) | 43(1) | 43(1)
42(1)(a) | 43 | 43
42(1)(e) | 44 | 44
42(1)(f) | (e) | 42(1)(e)
42(1)(h) | 44 | 44
43(1)(a) | 42 | 42
43(1)(b) | 42(1)(b) | 42(1)(b)
43(2) | (1) | 43(1)
43(3) | (2)(b) | 43(2)(b)
43(4) | (1) | 43(1)
45(1) | 44 | 44
45(3) | (2) | 45(2)
46(1) | 43(2)(b) | 43(2)(b)
46(1) | 45(2) | 45(2)
46(3) | (2) | 46(2)
46(3)(b) | (7) | 46(7)
46(7) | (3)(b) | 46(3)(b)
49 | 126 | 126
49 | 121 | 121
49(c) | the Schedule | Sch
49(c) | 126 | 126
49(c) | 121 | 121
49(b) | the Schedule | Sch
49(b) | 126 | 126
49(b) | 126 | 126
50 | 2 | Part4BDiv2
50 | 3 | Part4BDiv3
50 | 4 | Part4BDiv4
50 | 4A | Part4BDiv4A
51(2) | (1) | 51(1)
51(2)(e) | the Schedule | Sch
51(3) | (1) | 51(1)
51(3) | (1) | 51(1)
51(4) | (1) | 51(1)
51(5) | (1) | 51(1)
51(6)(a) | (1) | 51(1)
51(6)(b) | (1) | 51(1)
51(6)(c) | (5) | 51(5)
51(7) | (1) | 51(1)
52(1) | the Schedule | Sch
52(2) | (1) | 52(1)
52(2)(e) | the Schedule | Sch
52(3) | (1) | 52(1)
53(3) | (2)(f) | 53(2)(f)
53(4) | (2) | 53(2)
53(5) | (1) | 53(1)
53(6) | (1) | 53(1)
53(7) | (1) | 53(1)
54(1)(b) | the Schedule | Sch
54(2)(b) | the Schedule | Sch
54(2)(c) | the Schedule | Sch
54(5) | (4)(a) | 54(4)(a)
54(6) | (4)(b) | 54(4)(b)
54(6A) | (4)(b) | 54(4)(b)
54(6A) | (6) | 54(6)
54(8) | (6) | 54(6)
54(8) | (7) | 54(7)
54(8A)(a) | (6A) | 54(6A)
54(8A)(a) | (8) | 54(8)
54(8A)(b) | (8) | 54(8)
55(1) | the Schedule | Sch
55(1)(d) | (a) | 55(1)(a)
55(1)(d) | (b) | 55(1)(b)
55(1)(e) | (a) | 55(1)(a)
55(1)(e) | (c) | 55(1)(c)
56 | 58(1) | 58(1)
56 | 57(1) | 57(1)
57(1) | (2) | 57(2)
57(1) | (2A) | 57(2A)
57(1) | (6) | 57(6)
57(1)(e) | the Schedule | Sch
57(2) | (1)(c) | 57(1)(c)
57(2A) | (1) | 57(1)
57(4) | (3) | 57(3)
57(5) | (3) | 57(3)
57(6) | (1)(e) | 57(1)(e)
57(6) | the Schedule | Sch
57(9) | (8) | 57(8)
57(13) | (12) | 57(12)
57(13A) | (13) | 57(13)
57(13B) | (13A) | 57(13A)
57(14) | (12) | 57(12)
58(2) | 126 | 126
58(5) | (4) | 58(4)
58(6) | (7) | 58(7)
58(7) | the Schedule | Sch
58(8)(a) | (10) | 58(10)
58(8A) | (8)(b) | 58(8)(b)
58(9) | (8) | 58(8)
58(9A)(b) | (8)(b) | 58(8)(b)
58(15) | (12) | 58(12)
58(16) | (13) | 58(13)
58(17) | (16) | 58(16)
59(1) | 53(2) | 53(2)
59(1) | 125 | 125
59(1)(a)(i) | 57(8) | 57(8)
59(1)(a)(ii) | 58(5) | 58(5)
59(2) | 53(2) | 53(2)
59(2) | 125 | 125
59(2) | 57(8) | 57(8)
59(2) | 58(5) | 58(5)
60 | 64 | 64
60 | 58 | 58
60 | 64 | 64
60 | 62 | 62
61(2)(b) | 126 | 126
61(3) | (1) | 61(1)
61(4)(a) | (1) | 61(1)
61(4)(b) | (1) | 61(1)
61(5) | (4) | 61(4)
61(6) | (5) | 61(5)
61(7) | (6) | 61(6)
61(8) | (1) | 61(1)
61(8) | (4) | 61(4)
62(1) | 61 | 61
62(2) | 126 | 126
62(3)(d) | 58(3)(c) | 58(3)(c)
62(3)(d) | (d) | 58(3)(d)
62(3)(e) | 61(5) | 61(5)
62(5) | (4) | 62(4)
62(6) | (7) | 62(7)
62(7) | 58 | 58
62(7)(a) | (10) | 62(10)
62(7)(b) | 58(8)(b) | 58(8)(b)
62(7)(c)(i) | 58 | 58
62(7)(d) | 58(8)(c) | 58(8)(c)
62(8) | (7)(b) | 62(7)(b)
62(8) | (c) | 62(7)(c)
62(10) | 58(9) | 58(9)
62(10) | (17) | 58(17)
63(3) | (1) | 63(1)
63(4)(a) | (1) | 63(1)
63(4)(b) | (1) | 63(1)
63(5) | (4) | 63(4)
63(6) | (5) | 63(5)
63(7) | (6) | 63(6)
63(8) | (1) | 63(1)
63(8) | (4) | 63(4)
64(1) | 63 | 63
64(2) | 126 | 126
64(3)(d) | 63(5) | 63(5)
64(5) | (4) | 64(4)
64(6) | (7) | 64(7)
64(7) | 58 | 58
64(7)(a) | (10) | 64(10)
64(7)(b) | 58(8)(b) | 58(8)(b)
64(7)(c) | 58(8)(c) | 58(8)(c)
64(8) | (7)(b) | 64(7)(b)
64(10) | 58(9) | 58(9)
64(10) | (17) | 58(17)
65(1) | 67(1) | 67(1)
65(1) | 66(2) | 66(2)
65(1) | 126 | 126
65(1) | 126 | 126
66(3) | (2) | 66(2)
66(4) | (2) | 66(2)
66(7) | (6) | 66(6)
66(11) | (10) | 66(10)
66(12) | (11) | 66(11)
66(13) | (11) | 66(11)
66(13A) | (12) | 66(12)
66(13A) | (13) | 66(13)
66(14) | (10) | 66(10)
67(2) | 126 | 126
67(5) | (4) | 67(4)
67(7) | (6) | 67(6)
67(11) | (10) | 67(10)
67(12) | (11) | 67(11)
67(12) | (10) | 67(10)
67(13) | 53(2) | 53(2)
67(13) | 125 | 125
67(13) | 66(6) | 66(6)
67(13) | (5) | 67(5)
68 | 70(1) | 70(1)
68 | 69(1) | 69(1)
68 | (2) | 69(2)
68 | 126 | 126
68 | 126 | 126
69(3)(a)(i) | (1) | 69(1)
69(3)(a)(ii) | (2) | 69(2)
69(4) | (3) | 69(3)
69(5) | (3) | 69(3)
69(5)(b) | (2) | 69(2)
69(8) | (7) | 69(7)
69(10) | (2) | 69(2)
69(11)(b) | (1) | 69(1)
69(11)(c) | (2) | 69(2)
69(12) | (11) | 69(11)
69(13) | (12) | 69(12)
69(14) | (12) | 69(12)
69(14A) | (13) | 69(13)
69(14A) | (14) | 69(14)
69(15) | (11) | 69(11)
70(2) | 126 | 126
70(5) | (4) | 70(4)
70(10) | (9) | 70(9)
70(11) | (10) | 70(10)
70(11) | (9) | 70(9)
70(12) | (8) | 70(8)
70(13) | 53(2) | 53(2)
70(13) | 125 | 125
70(13) | 69(7) | 69(7)
70(13) | (5) | 70(5)
70(14) | (12) | 70(12)
71(1) | 75(2) | 75(2)
71(1) | 75(1) | 75(1)
71(1) | 73(1) | 73(1)
71(1) | 4A | Part4BDiv4A
71(1) | 4A | Part4BDiv4A
71(1) | 126 | 126
71(1) | 4A | Part4BDiv4A
71(1) | 126 | 126
71(1) | 4A | Part4BDiv4A
71(1) | 4A | Part4BDiv4A
71(1) | 4A | Part4BDiv4A
71(1)(a) | 4A | Part4BDiv4A
71(1)(b) | 4A | Part4BDiv4A
71(1)(b) | 4A | Part4BDiv4A
71(1)(b) | 4A | Part4BDiv4A
71(1)(b) | 4A | Part4BDiv4A
71(1)(b) | 126 | 126
71(1)(b) | 126 | 126
72(1) | 4A | Part4BDiv4A
72(1) | 4A | Part4BDiv4A
72(2) | 4A | Part4BDiv4A
72(2) | 4A | Part4BDiv4A
72(2)(a) | 4A | Part4BDiv4A
72(2)(b) | 4A | Part4BDiv4A
72(3) | 4A | Part4BDiv4A
73(1) | (2) | 73(2)
73(1) | 4A | Part4BDiv4A
73(2) | (1) | 73(1)
73(2)(a) | 4A | Part4BDiv4A
73(2)(b)(i) | 4A | Part4BDiv4A
73(2)(b)(ii) | 4A | Part4BDiv4A
73(3)(a) | (1)(a) | 73(1)(a)
73(3)(a) | (b) | 73(1)(b)
73(4) | (3) | 73(3)
73(4) | 4A | Part4BDiv4A
73(5) | (3) | 73(3)
73(5) | 4A | Part4BDiv4A
74(1)(b) | 4A | Part4BDiv4A
74(1)(b)(ii) | 4A | Part4BDiv4A
74(2) | (1) | 74(1)
74(5) | (4) | 74(4)
74(6) | 4A | Part4BDiv4A
74(6) | (5) | 74(5)
74(7) | (6) | 74(6)
75(3)(d) | (c) | 75(3)(c)
75(3)(e) | 4A | Part4BDiv4A
75(4) | 126 | 126
75(7) | (6) | 75(6)
75(7)(a) | 4A | Part4BDiv4A
76(1) | 4A | Part4BDiv4A
76(2)(a) | 4A | Part4BDiv4A
76(3)(a) | 4A | Part4BDiv4A
76(4)(a) | 4A | Part4BDiv4A
76(5) | (1) | 76(1)
76(5) | (4) | 76(4)
76(7) | (6) | 76(6)
76(8) | (7) | 76(7)
77(1) | 53(2) | 53(2)
77(1) | 125 | 125
77(1) | 74(1)(a) | 74(1)(a)
77(1) | 75(7) | 75(7)
77(1)(a) | 4A | Part4BDiv4A
77(1)(b) | 4A | Part4BDiv4A
77(1)(c) | 4A | Part4BDiv4A
77(1)(c) | 4A | Part4BDiv4A
77(1)(d) | 4A | Part4BDiv4A
77(1)(e) | 4A | Part4BDiv4A
77(1)(f) | 4A | Part4BDiv4A
77(1)(f) | 4A | Part4BDiv4A
77(2) | 4A | Part4BDiv4A
77(2) | 4A | Part4BDiv4A
77(2)(a) | 74(1)(a) | 74(1)(a)
77(2)(b) | 75(7) | 75(7)
77(3) | (2) | 77(2)
77(3) | 4A | Part4BDiv4A
78(1) | 4A | Part4BDiv4A
78(1)(a) | 4A | Part4BDiv4A
78(1)(b) | 4A | Part4BDiv4A
78(2) | (1) | 78(1)
78(2)(a) | 4A | Part4BDiv4A
78(2)(b) | 4A | Part4BDiv4A
78(3) | (2) | 78(2)
78(4) | (2) | 78(2)
78(4) | 4A | Part4BDiv4A
78(5) | (1)(a) | 78(1)(a)
78(5) | (1) | 78(1)
78(5)(a)(ii) | 4A | Part4BDiv4A
78(5)(b)(i) | 4A | Part4BDiv4A
78(5)(b)(i) | 4A | Part4BDiv4A
78(5)(b)(ii) | 4A | Part4BDiv4A
78(6) | (5) | 78(5)
78(6) | 4A | Part4BDiv4A
78(7) | (5) | 78(5)
78(8) | (5) | 78(5)
78(9) | (5) | 78(5)
78(9)(a) | 77(2) | 77(2)
78(9)(b) | 4A | Part4BDiv4A
78(9)(c) | 4A | Part4BDiv4A
78(9)(c) | 4A | Part4BDiv4A
78(10) | (9) | 78(9)
78(10) | 4A | Part4BDiv4A
79(1) | 78(2) | 78(2)
79(1) | 78(5) | 78(5)
79(1)(a) | 4A | Part4BDiv4A
79(2) | (1) | 79(1)
80 | 78(2) | 78(2)
80 | 78(5) | 78(5)
80 | 79(1) | 79(1)
81(1) | 126 | 126
81(1) | 4A | Part4BDiv4A
81(2)(a) | 4A | Part4BDiv4A
81(2)(a) | 4A | Part4BDiv4A
81(2)(b) | 4A | Part4BDiv4A
82(a) | 2 | Part4BDiv2
82(a) | 3 | Part4BDiv3
82(a) | 4 | Part4BDiv4
82(a) | 4A | Part4BDiv4A
82(a) | 5A | Part4BDiv5A
82(a) | 2 | Part4BDiv2
82(a) | 3 | Part4BDiv3
82(a) | 4 | Part4BDiv4
82(a) | 4A | Part4BDiv4A
82(a) | 5A | Part4BDiv5A
83(2)(b) | (a) | 83(2)(a)
83(3) | (1)(b) | 83(1)(b)
84(3) | (2) | 84(2)
84(3)(b) | 126 | 126
84(3)(c) | 126 | 126
84(4) | (2) | 84(2)
84(5) | (2) | 84(2)
84(6) | (2) | 84(2)
84(7) | 50 | 50
85(1) | 84 | 84
85(1)(b) | 126 | 126
85(3) | 84 | 84
85(3)(a) | 58 | 58
85(3)(b) | 4A | Part4BDiv4A
85(4) | 84 | 84
85(4) | (3) | 85(3)
85(4)(c) | 58 | 58
85(4)(c) | 64 | 64
86(j) | 126 | 126
87(1) | 89 | 89
87(1)(d) | (e) | 87(1)(e)
87(2) | (1)(d) | 87(1)(d)
87(2) | (e) | 87(1)(e)
88 | 89 | 89
89(2) | (1)(b) | 89(1)(b)
89(2) | (c) | 89(1)(c)
89(5) | (1)(d) | 89(1)(d)
89(5) | 91 | 91
90(2) | (1) | 90(1)
91(a) | 89(1)(b) | 89(1)(b)
91(a) | (c) | 89(1)(c)
91(b) | 89(1)(b) | 89(1)(b)
91(c) | 89(1)(c) | 89(1)(c)
92(1) | 91 | 91
92(1)(a) | 89(1)(b) | 89(1)(b)
92(1)(b) | 89(1)(c) | 89(1)(c)
92(1)(c) | 89(1)(b) | 89(1)(b)
92(1)(c) | (c) | 89(1)(c)
92(2) | 89(1)(b) | 89(1)(b)
92(2) | (c) | 89(1)(c)
93(1) | 94 | 94
93(1)(b) | the Schedule | Sch
94(3)(e) | 126 | 126
94(6) | (5)(a) | 94(5)(a)
94(6) | (b) | 94(5)(b)
94(6) | (3) | 94(3)
94(7) | (5) | 94(5)
94(8) | (7) | 94(7)
94(9) | (8) | 94(8)
95(2)(a) | 58(3) | 58(3)
95(2)(b) | 67(3) | 67(3)
95(2)(c) | 70(3) | 70(3)
95(2)(d) | 75(3) | 75(3)
95(3) | (a) | 95(2)(a)
95(3) | (d) | 95(2)(d)
95(3) | (2) | 95(2)
95(4) | (2)(d) | 95(2)(d)
95(5) | 58(8) | 58(8)
95(5) | (17) | 58(17)
95(5) | 59 | 59
95(5) | 67(6) | 67(6)
95(5) | (13) | 67(13)
95(5) | 70(6) | 70(6)
95(5) | (14) | 70(14)
95(5) | 76 | 76
95(5) | 80 | 80
95(5) | 126 | 126
95(5) | (a) | 95(2)(a)
95(5) | (b) | 95(2)(b)
95(5) | (c) | 95(2)(c)
95(5) | (d) | 95(2)(d)
95(5) | (2) | 95(2)
95(6) | (5) | 95(5)
96 | the Schedule | Sch
96 | 95 | 95
97(1) | 95 | 95
97(1) | 96 | 96
97(2) | (1) | 97(1)
97(3) | (2) | 97(2)
97(3) | (1) | 97(1)
98 | the Schedule | Sch
98(b) | 2 | Part4BDiv2
98(c) | 99 | 99
98(a) | 2 | Part4BDiv2
98(a) | 2A | Part4BDiv2A
98(a) | 3 | Part4BDiv3
98(a) | 4 | Part4BDiv4
98(a) | 4A | Part4BDiv4A
98(a) | 5A | Part4BDiv5A
98(a) | 2 | Part4BDiv2
98(a) | 2A | Part4BDiv2A
98(a) | 3 | Part4BDiv3
98(a) | 4 | Part4BDiv4
98(a) | 4A | Part4BDiv4A
98(a) | 5A | Part4BDiv5A
98(b) | 126 | 126
98(b) | 102(1)(b)(i) | 102(1)(b)(i)
98(b) | 99(2) | 99(2)
99(5) | (4) | 99(4)
99(5)(a) | 103 | 103
99(5)(a) | 105 | 105
99(5)(a) | 106 | 106
99(5)(a) | 107 | 107
99(6) | (5)(e) | 99(5)(e)
99(6) | 5C | Part4BDiv5C
100(1)(a) | 101 | 101
100(1)(a) | 109(1) | 109(1)
100(1)(b) | 103 | 103
100(1)(b) | 105 | 105
100(1)(b) | 106 | 106
100(1)(b) | 107 | 107
100(1)(e) | 101(1) | 101(1)
100(1)(e) | 109(1) | 109(1)
100(1)(e) | 109(2) | 109(2)
100(1)(f) | (a) | 100(1)(a)
100(1)(f) | (e) | 100(1)(e)
101(1)(f) | 5C | Part4BDiv5C
101(1)(g) | 115(9) | 115(9)
101(1)(i) | 126 | 126
101(2) | (1) | 101(1)
101(3) | (1) | 101(1)
101(3)(a) | 4 | Part4BDiv4
101(3)(a) | 4A | Part4BDiv4A
101(3)(c) | 126 | 126
101(4) | (1)(h) | 101(1)(h)
101(4)(b) | 4 | Part4BDiv4
101(4)(b) | 4A | Part4BDiv4A
101(5) | (1) | 101(1)
102(1) | 101 | 101
102(1)(b) | 104 | 104
102(1)(b) | 126 | 126
102(1)(b)(i) | 126 | 126
102(1)(b)(ii) | 126 | 126
102(1)(b)(iii) | 126 | 126
102(2) | (1) | 102(1)
102(2) | 104 | 104
102(2) | 126 | 126
102(2) | 104 | 104
102(3) | (1) | 102(1)
102(3) | (2) | 102(2)
102(4) | (1) | 102(1)
102(4) | (2) | 102(2)
103(1) | 102(1)(a) | 102(1)(a)
104(1) | 102(1)(b) | 102(1)(b)
104(1) | (2) | 102(2)
104(1) | 126 | 126
104(2) | (1)(b) | 104(1)(b)
104(2) | (3) | 104(3)
104(2) | (4) | 104(4)
104(2) | (5) | 104(5)
104(3)(d) | 126 | 126
104(4)(a)(v) | (iv) | 104(4)(a)(iv)
104(4)(a)(vi) | 126 | 126
104(4)(b)(i) | (a)(i) | 104(4)(a)(i)
104(4)(b)(i) | (ii) | 104(4)(a)(ii)
104(4)(b)(i) | (iii) | 104(4)(a)(iii)
104(4)(b)(ii) | 126 | 126
104(5)(d) | 126 | 126
104(6)(d) | 126 | 126
104(7) | (3) | 104(3)
104(7) | (5) | 104(5)
104(7) | (6) | 104(6)
104(8) | (3) | 104(3)
104(8) | (4) | 104(4)
104(8) | (5) | 104(5)
104(8) | (6) | 104(6)
104(8) | 105 | 105
104(8) | 106 | 106
105(1) | 104(3) | 104(3)
105(1) | (5) | 104(5)
105(1) | (6) | 104(6)
105(3) | (2) | 105(2)
105(3)(a) | 126 | 126
105(3)(b) | (a) | 105(3)(a)
105(4) | (3) | 105(3)
106(1) | 104(4) | 104(4)
106(3) | (2) | 106(2)
106(4) | (2)(b) | 106(2)(b)
106(4)(a) | 126 | 126
106(4)(b) | (a) | 106(4)(a)
106(5)(a) | (2)(c) | 106(2)(c)
106(6) | (4) | 106(4)
107(1) | 104(3) | 104(3)
107(1) | (5) | 104(5)
107(1) | (6) | 104(6)
107(1) | 105(3) | 105(3)
107(2) | 106(2) | 106(2)
107(2) | 106(4) | 106(4)
107(5) | 105 | 105
107(6) | (5) | 107(5)
108(1) | 104(3) | 104(3)
108(1) | (5) | 104(5)
108(1) | (6) | 104(6)
108(2) | (3) | 108(3)
108(2) | (4) | 108(4)
108(3) | (2) | 108(2)
108(3) | (4) | 108(4)
108(4) | (3) | 108(3)
108(4) | (3)(a) | 108(3)(a)
108(4) | (b) | 108(3)(b)
108(4) | (c) | 108(3)(c)
108(4) | (d) | 108(3)(d)
108(5) | (3) | 108(3)
108(6) | (2) | 108(2)
108(6) | (5) | 108(5)
109(1)(a) | 23(7A) | 23(7A)
109(2) | 126 | 126
109(2)(a) | 101(1) | 101(1)
109(2)(a) | (1) | 109(1)
110(a) | 103 | 103
110(b) | 104 | 104
110(b) | 105 | 105
110(b) | 106 | 106
110(b) | 106(2) | 106(2)
111(1) | 126 | 126
111(2) | (1) | 111(1)
111(2) | 104 | 104
111(2) | 105 | 105
111(2) | 106 | 106
111(2) | 107 | 107
111(2)(b) | (a) | 111(2)(a)
111(2)(f) | 104 | 104
112 | 60 | 60
112 | 5C | Part4BDiv5C
112 | 5C | Part4BDiv5C
112 | 126 | 126
112 | 5C | Part4BDiv5C
112 | 5C | Part4BDiv5C
112 | 5C | Part4BDiv5C
112 | 5C | Part4BDiv5C
112 | 5C | Part4BDiv5C
112 | 5C | Part4BDiv5C
112 | 86 | 86
112(a) | 58 | 58
112(b) | 67 | 67
112(c) | 70 | 70
112(d) | 75 | 75
112(e) | 95 | 95
112(e) | 95(2) | 95(2)
112(e) | 5C | Part4BDiv5C
112(a) | 5C | Part4BDiv5C
112(a) | 58 | 58
112(a) | 67 | 67
112(a) | 70 | 70
112(a) | 75 | 75
112(b) | 5C | Part4BDiv5C
112(b) | (a) | 112(a)
112(b) | (d) | 112(d)
112(c) | 5C | Part4BDiv5C
112(c) | (e) | 112(e)
112(d) | 5C | Part4BDiv5C
112(d) | (a) | 112(a)
112(d) | (d) | 112(d)
112(d) | (e) | 112(e)
112(d)(ii) | 56 | 56
112(d)(ii) | 116(3) | 116(3)
112(d)(ii) | 115 | 115
113(1) | 5C | Part4BDiv5C
113(1) | (2) | 113(2)
113(1) | 5C | Part4BDiv5C
113(1) | 5C | Part4BDiv5C
113(2) | (1) | 113(1)
113(2)(b) | 62 | 62
113(2)(c) | 64 | 64
113(3) | 5C | Part4BDiv5C
113(3)(a) | 58 | 58
113(3)(a) | 5C | Part4BDiv5C
113(3)(b) | 58 | 58
113(3)(b) | 5C | Part4BDiv5C
113(3)(b) | 58 | 58
113(3)(c) | 58 | 58
113(3)(c) | 64 | 64
113(3)(c) | 5C | Part4BDiv5C
113(3)(d) | 5C | Part4BDiv5C
113(3)(d) | 4A | Part4BDiv4A
113(3)(e) | 5C | Part4BDiv5C
113(3)(e) | 5A | Part4BDiv5A
114(1) | 5C | Part4BDiv5C
114(1) | (2) | 114(2)
114(2)(a) | 5C | Part4BDiv5C
114(2)(b)(i) | 113(2) | 113(2)
114(3) | 120 | 120
114(3) | 5B | Part4BDiv5B
114(3) | 5C | Part4BDiv5C
114(3) | (2) | 114(2)
114(4) | 126 | 126
115(1) | 5C | Part4BDiv5C
115(1) | 5C | Part4BDiv5C
115(2) | 5C | Part4BDiv5C
115(2) | 116 | 116
115(2) | 5C | Part4BDiv5C
115(3) | 126 | 126
115(5) | (3) | 115(3)
115(5) | (4) | 115(4)
115(6) | (5) | 115(5)
115(7) | (6) | 115(6)
115(9) | 5B | Part4BDiv5B
115(9) | 5C | Part4BDiv5C
116(1) | 5C | Part4BDiv5C
116(1) | 5C | Part4BDiv5C
116(1) | 126 | 126
116(2) | 5C | Part4BDiv5C
116(2) | 5C | Part4BDiv5C
116(2)(a) | 5C | Part4BDiv5C
116(2)(b)(i) | 113(2) | 113(2)
116(3) | 5C | Part4BDiv5C
116(3)(a) | 5C | Part4BDiv5C
116(4) | 126 | 126
117(1) | 5C | Part4BDiv5C
117(2) | (1) | 117(1)
117(2) | 5C | Part4BDiv5C
117(2) | (1)(b) | 117(1)(b)
117(2) | (d) | 117(1)(d)
117(3) | 5C | Part4BDiv5C
117(3) | (1) | 117(1)
117(4) | 5C | Part4BDiv5C
117(4) | (1)(b) | 117(1)(b)
117(4) | (d) | 117(1)(d)
117(4) | (2) | 117(2)
117(4) | (1) | 117(1)
117(5) | 5C | Part4BDiv5C
117(5) | (1)(b) | 117(1)(b)
117(5) | (d) | 117(1)(d)
117(5) | (1) | 117(1)
117(5) | (2) | 117(2)
118(3) | 116(5) | 116(5)
118(3) | 119 | 119
118(4) | (1) | 118(1)
118(4) | (3) | 118(3)
118(5) | (1) | 118(1)
118(5) | (2) | 118(2)
118(5) | (3) | 118(3)
118(6) | (1) | 118(1)
118(6) | (2) | 118(2)
118(6) | (3) | 118(3)
118(7) | (6) | 118(6)
119(1) | 5C | Part4BDiv5C
119(1) | 5C | Part4BDiv5C
119(1) | 5C | Part4BDiv5C
119(1) | 5C | Part4BDiv5C
119(3) | 5C | Part4BDiv5C
119(3) | 5C | Part4BDiv5C
119(4) | (2) | 119(2)
119(4) | (3) | 119(3)
120(4) | 5B | Part4BDiv5B
120(4) | 5C | Part4BDiv5C
120(4) | 109(2) | 109(2)
121(2) | (1) | 121(1)
121(3) | (1) | 121(1)
121(4) | (2) | 121(2)
121(5)(b) | the Schedule | Sch
122(a) | 58 | 58
122(a) | 64 | 64
122(a) | 62 | 62
123(1)(b) | 115 | 115
123(1)(b) | 5C | Part4BDiv5C
123(2)(a) | (1) | 123(1)
123(2)(b) | (1) | 123(1)
123(3) | (1) | 123(1)
123(3) | (2) | 123(2)
124(1) | 121 | 121
124(2) | 121 | 121
125(1) | 59(1) | 59(1)
125(1) | (2) | 59(2)
125(1) | 67(13) | 67(13)
125(1) | 70(13) | 70(13)
125(1) | 77 | 77
125(1) | 4A | Part4BDiv4A
126(2) | (1) | 126(1)
126(2)(a) | 56 | 56
126(2)(a) | 2 | Part4BDiv2
126(2)(c)(i) | (b)(i) | 126(2)(b)(i)
126(2)(c)(i) | (ii) | 126(2)(b)(ii)
126(2)(c)(ia) | (b)(i) | 126(2)(b)(i)
126(2)(c)(ia) | (ii) | 126(2)(b)(ii)
126(2)(c)(ii) | (b)(i) | 126(2)(b)(i)
126(2)(c)(iii) | (b)(ii) | 126(2)(b)(ii)
126(2)(g) | 83 | 83
126(2)(g) | 84 | 84
126(3) | 49 | 49
126(4) | 49 | 49
127(3) | 128 | 128
128(3)(c) | 129(3) | 129(3)
129(2) | (1) | 129(1)
129(3) | (2) | 129(2)
132(2) | (1)(a) | 132(1)(a)
132(3) | (1)(b) | 132(1)(b)
132(4) | (1)(a) | 132(1)(a)
132(4) | (1)(b) | 132(1)(b)
135(2) | (1) | 135(1)
136(1) | 135 | 135
136(2)(a) | 135 | 135
136(2)(b) | 135 | 135
136(4) | 135 | 135
136(5) | 135 | 135
138(2) | (1) | 138(1)
139(1) | (2) | 139(2)
139(1) | 144 | 144
140(1) | 141 | 141
140(1)(a) | 144 | 144
140(1)(b)(ii) | 144 | 144
140(2) | (1) | 140(1)
141(2) | (1) | 141(1)
144(2) | (1) | 144(1)
145(1)(a) | 142 | 142
145(1)(b) | 141 | 141
145(2)(b) | (1) | 145(1)
145(3) | (2) | 145(2)
145(4) | (1) | 145(1)
145(4)(a) | (3) | 145(3)
145(4)(b) | 151 | 151
145(4)(b) | (1) | 145(1)
145(6)(b) | 146 | 146
145(7) | (1) | 145(1)
146(2) | (1) | 146(1)
146(3) | (4) | 146(4)
146(3) | (5) | 146(5)
146(3) | (6) | 146(6)
146(5) | (4)(c) | 146(4)(c)
146(6) | (4)(c) | 146(4)(c)
147(2) | (1) | 147(1)
147(2)(a) | 145(1) | 145(1)
147(4) | (1) | 147(1)
148(1)(b) | 147 | 147
148(1)(h) | 151 | 151
148(1)(i) | 145(1) | 145(1)
148(3) | 147 | 147
148(3) | (2) | 148(2)
148(4) | (3) | 148(3)
148(5) | (1) | 148(1)
148(5) | (2) | 148(2)
148(5) | (3) | 148(3)
148(6) | (1) | 148(1)
148(6) | (2) | 148(2)
148(6) | (3) | 148(3)
148(7) | (8) | 148(8)
148(7) | (9) | 148(9)
148(7) | (1) | 148(1)
148(7) | (2) | 148(2)
148(7) | (3) | 148(3)
148(9) | (2) | 148(2)
148(10) | (3) | 148(3)
149(1)(a) | 146 | 146
149(1)(b) | 147 | 147
149(1)(c) | 148(1) | 148(1)
149(1)(c) | (2) | 148(2)
149(1)(c) | (3) | 148(3)
149(2)(a) | 148 | 148
149(3) | (4) | 149(4)
150(1) | 145(1) | 145(1)
150(1)(a) | 146 | 146
150(1)(b) | 147 | 147
150(2)(a) | 145(1) | 145(1)
150(2)(b) | (a) | 150(2)(a)
150(2)(c)(ii) | (4) | 150(4)
150(6) | (2) | 150(2)
150(6) | (5) | 150(5)
151(2) | (1) | 151(1)
152(1)(b) | 27A(6) | 27A(6)
152(1)(b) | 27A(7) | 27A(7)
152(1)(l) | 179 | 179
152(2)(b) | (a)(i) | 152(2)(a)(i)
154(1) | 155 | 155
154(2) | (1)(c) | 154(1)(c)
154(2) | (d) | 154(1)(d)
154(2) | (e) | 154(1)(e)
154(2) | (f) | 154(1)(f)
154(3) | 155 | 155
154(3)(a) | 27A | 27A
154(3)(a) | 27B | 27B
155(3) | (2)(a) | 155(2)(a)
156 | 157 | 157
157(3) | (2) | 157(2)
158(1)(a) | 155(2)(a) | 155(2)(a)
158(1)(a) | 157(2) | 157(2)
158(1)(b) | 155(5) | 155(5)
158(1)(b) | 157(5) | 157(5)
158(1)(c) | 155(2)(a) | 155(2)(a)
158(1)(c) | 157(2) | 157(2)
158(1)(c) | 155(5) | 155(5)
158(1)(c) | 157(5) | 157(5)
158(2) | (1)(a) | 158(1)(a)
158(2) | (b) | 158(1)(b)
158(3) | (1)(c) | 158(1)(c)
159(1)(a) | 155(2)(a) | 155(2)(a)
159(1)(a) | 157(2) | 157(2)
159(1)(a) | 155(5) | 155(5)
159(1)(a) | 157(5) | 157(5)
159(1)(b) | 155(2)(a) | 155(2)(a)
159(1)(b) | 157(2) | 157(2)
159(1)(b) | 155(5) | 155(5)
159(1)(b) | 157(5) | 157(5)
159(2) | 155(2)(a) | 155(2)(a)
159(2) | 157(2) | 157(2)
159(2) | 155(5) | 155(5)
159(2) | 157(5) | 157(5)
161(1)(c) | (3) | 161(3)
161(2) | (1) | 161(1)
161(4) | (1) | 161(1)
161(4) | 162 | 162
161(4) | 163 | 163
161(5) | (4) | 161(4)
162(1) | 161 | 161
162(1) | (2) | 162(2)
162(3) | (1) | 162(1)
162(4) | (1) | 162(1)
162(5) | (3) | 162(3)
162(5) | (1) | 162(1)
162(6) | (1) | 162(1)
162(6) | (3) | 162(3)
163(1) | (2) | 163(2)
163(1) | 161 | 161
163(3) | (2)(d) | 163(2)(d)
163(4) | (1) | 163(1)
163(4) | (3) | 163(3)
163(5) | (1) | 163(1)
163(5) | (3) | 163(3)
163(6) | (1) | 163(1)
163(7) | (6) | 163(6)
164(2) | (1) | 164(1)
164(3) | (1) | 164(1)
176(2) | (1) | 176(1)
176(2) | (1A) | 176(1A)
176(4) | (1) | 176(1)
176(4) | (1A) | 176(1A)
177(a) | 29 | 29
177(a) | 29A | 29A
177(b)(i) | 33(2) | 33(2)
177(b)(ii) | 33(2) | 33(2)
177(b)(iii) | 13B | 13B
177(b)(iii) | 33 | 33
177(b)(iv) | 4A | Part4A
177(b)(iv) | 4B | Part4B
178(1) | 4A | Part4A
178(1) | 5A | Part5A
178(1) | 5B | Part5B
178(1) | 27A | 27A
178(1) | 27B | 27B
178(1) | 28A | 28A
178(1) | 41 | 41
178(1) | 51 | 51
178(1) | 144 | 144
178(1) | 151 | 151
178(2)(a) | 4A | Part4A
178(2)(a) | 5A | Part5A
178(2)(a) | 5B | Part5B
178(2)(a) | 27A | 27A
178(2)(a) | 27B | 27B
178(2)(a) | 28A | 28A
178(2)(a) | 41 | 41
178(2)(a) | 51 | 51
178(2)(a) | 144 | 144
178(2)(a) | 151 | 151
178(3) | (2) | 178(2)
178(4) | (2) | 178(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2 | 4(1) | 4(1)
23(1)(o) | 6 | 6
30(d) | 6 | 6
31(4) | 4(1) | 4(1)
40A(2) | 210 | 210
40A(2)(b) | 210 | 210
40A(3)(a) | 210 | 210
40A(3)(a) | 212(1) | 212(1)
40A(3)(b) | 212(1) | 212(1)
40A(4)(a) | 210 | 210
40A(4)(a) | 212(1) | 212(1)
40A(4)(b) | 212(1) | 212(1)
56 | 4(1) | 4(1)
121(5) | 4(1) | 4(1)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Currency Act 1967. -/
noncomputable def toCurrencyAct : Tree Ref := refs% "
6A(1) | 21 | 21"

theorem toCurrencyAct_checked : Checked provisions CurrencyAct.provisions toCurrencyAct .nil :=
  checked CurrencyAct.sorted (by decide +kernel)

/-- To Personal Data Protection Act 2012. -/
noncomputable def toPersonalDataProtectionAct : Tree Ref := refs% "
14(b) | 2(1) | 2(1)
14C(4) | Eleventh | Sch11"

theorem toPersonalDataProtectionAct_checked : Checked provisions PersonalDataProtectionAct.provisions toPersonalDataProtectionAct .nil :=
  checked PersonalDataProtectionAct.sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
16(2) | 20 | 20"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

/-- To Corruption, Drug Trafficking and Other Serious Crimes (Confiscation of Benefits) Act 1992. -/
noncomputable def toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct : Tree Ref := refs% "
23(10) | 77 | 77
23(11) | 2(1) | 2(1)"

theorem toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct_checked : Checked provisions CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.provisions toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct .nil :=
  checked CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.sorted (by decide +kernel)

/-- To Securities and Futures Act 2001. -/
noncomputable def toSecuritiesAndFuturesAct : Tree Ref := refs% "
27A(6)(j) | 286 | 286
40(1)(g) | 101A | 101A
40(1)(g) | 123ZZC | 123ZZC
49(b) | 139 | 139
49(b) | 321(1) | 321(1)
82 | 2(1) | 2(1)
174(a) | 232 | 232"

theorem toSecuritiesAndFuturesAct_checked : Checked provisions SecuritiesAndFuturesAct.provisions toSecuritiesAndFuturesAct .nil :=
  checked SecuritiesAndFuturesAct.sorted (by decide +kernel)

/-- To Payment and Settlement Systems (Finality and Netting) Act 2002. -/
noncomputable def toPaymentAndSettlementSystemsFinalityAndNettingAct : Tree Ref := refs% "
29A(6) | 3 | 3"

theorem toPaymentAndSettlementSystemsFinalityAndNettingAct_checked : Checked provisions PaymentAndSettlementSystemsFinalityAndNettingAct.provisions toPaymentAndSettlementSystemsFinalityAndNettingAct .nil :=
  checked PaymentAndSettlementSystemsFinalityAndNettingAct.sorted (by decide +kernel)

/-- To Banking Act 1970. -/
noncomputable def toBankingAct : Tree Ref := refs% "
29A(7) | 59A | 59A
57(1)(c)(i)(A) | 62 | 62
57(1)(c)(i)(B) | 62 | 62
66(1)(c)(i)(A) | 62 | 62
66(1)(c)(i)(B) | 62 | 62
69(2)(c)(i)(A) | 62 | 62
69(2)(c)(i)(B) | 62 | 62
82 | 2(1) | 2(1)
161(5)(a) | 47(1) | 47(1)
161(5)(a) | 2(1) | 2(1)
161(5)(b) | 47(1) | 47(1)
161(5)(b) | 55ZI(1) | 55ZI(1)
161(5)(b) | 2(1) | 2(1)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toBankingActMissing : Tree Ref := refs% "
29A(7) | 59A | 59A | old law on purpose"

theorem toBankingAct_checked : Checked provisions BankingAct.provisions toBankingAct toBankingActMissing :=
  checked BankingAct.sorted (by decide +kernel)

/-- To Electronic Transactions Act 2010. -/
noncomputable def toElectronicTransactionsAct : Tree Ref := refs% "
29A(8)(b) | Third | Sch3
29A(8)(b) | Third | Sch3"

theorem toElectronicTransactionsAct_checked : Checked provisions ElectronicTransactionsAct.provisions toElectronicTransactionsAct .nil :=
  checked ElectronicTransactionsAct.sorted (by decide +kernel)

/-- To Registration of Criminals Act 1949. -/
noncomputable def toRegistrationOfCriminalsAct : Tree Ref := refs% "
40(1)(c)(iii) | Third | Sch3"

theorem toRegistrationOfCriminalsAct_checked : Checked provisions RegistrationOfCriminalsAct.provisions toRegistrationOfCriminalsAct .nil :=
  checked RegistrationOfCriminalsAct.sorted (by decide +kernel)

/-- To Financial Advisers Act 2001. -/
noncomputable def toFinancialAdvisersAct : Tree Ref := refs% "
40(1)(g) | 68 | 68"

theorem toFinancialAdvisersAct_checked : Checked provisions FinancialAdvisersAct.provisions toFinancialAdvisersAct .nil :=
  checked FinancialAdvisersAct.sorted (by decide +kernel)

/-- To Insurance Act 1966. -/
noncomputable def toInsuranceAct : Tree Ref := refs% "
40(1)(g) | 74 | 74
56 | 2 | 2
57(1)(c)(iia)(A) | 123 | 123
57(1)(c)(iia)(B) | 123 | 123
66(1)(c)(iia)(A) | 123 | 123
66(1)(c)(iia)(B) | 123 | 123
69(2)(c)(iia)(A) | 123 | 123
69(2)(c)(iia)(B) | 123 | 123
152(1) | 3(1)(b) | 3(1)(b)
152(1)(b) | 2 | 2
152(1)(b) | First | Sch1"

theorem toInsuranceAct_checked : Checked provisions InsuranceAct.provisions toInsuranceAct .nil :=
  checked InsuranceAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
40A(2) | 71 | 71
40A(3)(a) | 71 | 71
40A(4)(a) | 71 | 71
53(2)(b) | 7 | Part7
54(1) | 125(1) | 125(1)
54(2) | 246(1) | 246(1)
54(3) | 125(2) | 125(2)
54(3) | 246(2) | 246(2)
54(3) | 125(1)(e) | 125(1)(e)
54(3) | 246(1)(c)(ii) | 246(1)(c)(ii)
54(5) | 134(a) | 134(a)
54(5) | (d) | 134(d)
54(5) | (e) | 134(e)
54(9) | 245 | 245
58(11) | 130(1) | 130(1)
59(1) | 7 | Part7
67(8) | 130(1) | 130(1)
67(13)(h) | 7 | Part7
70(13)(b) | 7 | Part7
77(1)(b) | 7 | Part7
110(b) | 203(1) | 203(1)"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Deposit Insurance and Policy Owners’ Protection Schemes Act 2011. -/
noncomputable def toDepositInsuranceAndPolicyOwnersProtectionSchemesAct : Tree Ref := refs% "
49(b) | 56 | 56
49(b) | 34 | 34
86 | 56 | 56
98 | 56 | 56
98 | 9 | 9
99(5)(e) | 29A | 29A
109(1)(b) | 29A | 29A"

theorem toDepositInsuranceAndPolicyOwnersProtectionSchemesAct_checked : Checked provisions DepositInsuranceAndPolicyOwnersProtectionSchemesAct.provisions toDepositInsuranceAndPolicyOwnersProtectionSchemesAct .nil :=
  checked DepositInsuranceAndPolicyOwnersProtectionSchemesAct.sorted (by decide +kernel)

/-- To Finance Companies Act 1967. -/
noncomputable def toFinanceCompaniesAct : Tree Ref := refs% "
57(1)(c)(ii)(A) | 44A | 44A
57(1)(c)(ii)(B) | 44A | 44A
66(1)(c)(ii)(A) | 44A | 44A
66(1)(c)(ii)(B) | 44A | 44A
69(2)(c)(ii)(A) | 44A | 44A
69(2)(c)(ii)(B) | 44A | 44A"

theorem toFinanceCompaniesAct_checked : Checked provisions FinanceCompaniesAct.provisions toFinanceCompaniesAct .nil :=
  checked FinanceCompaniesAct.sorted (by decide +kernel)

/-- To Employment Act 1968. -/
noncomputable def toEmploymentAct : Tree Ref := refs% "
58(8B) | 18A | 18A
62(9) | 18A | 18A
64(9) | 18A | 18A"

theorem toEmploymentAct_checked : Checked provisions EmploymentAct.provisions toEmploymentAct .nil :=
  checked EmploymentAct.sorted (by decide +kernel)

/-- To Payment Services Act 2019. -/
noncomputable def toPaymentServicesAct : Tree Ref := refs% "
82 | 2(1) | 2(1)
82(c) | 2(1) | 2(1)"

theorem toPaymentServicesAct_checked : Checked provisions PaymentServicesAct.provisions toPaymentServicesAct .nil :=
  checked PaymentServicesAct.sorted (by decide +kernel)

/-- To Evidence Act 1893. -/
noncomputable def toEvidenceAct : Tree Ref := refs% "
89(3) | 128A | 128A
89(4) | 128A | 128A
155(4) | 128A | 128A
155(5) | 128A | 128A
157(4) | 128A | 128A
157(5) | 128A | 128A"

theorem toEvidenceAct_checked : Checked provisions EvidenceAct.provisions toEvidenceAct .nil :=
  checked EvidenceAct.sorted (by decide +kernel)

/-- To Exchanges (Demutualisation and Merger) Act 1999. -/
noncomputable def toExchangesDemutualisationAndMergerAct : Tree Ref := refs% "
127(2)(a) | 10 | 10"

theorem toExchangesDemutualisationAndMergerAct_checked : Checked provisions ExchangesDemutualisationAndMergerAct.provisions toExchangesDemutualisationAndMergerAct .nil :=
  checked ExchangesDemutualisationAndMergerAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
129(1) | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Government Securities Act 1992. -/
noncomputable def toGovernmentSecuritiesAct : Tree Ref := refs% "
145(6) | 29A | 29A
145(6)(b) | 29A | 29A"

theorem toGovernmentSecuritiesAct_checked : Checked provisions GovernmentSecuritiesAct.provisions toGovernmentSecuritiesAct .nil :=
  checked GovernmentSecuritiesAct.sorted (by decide +kernel)

/-- To Trust Companies Act 2005. -/
noncomputable def toTrustCompaniesAct : Tree Ref := refs% "
161(5)(c) | 49(1) | 49(1)
161(5)(c) | 2 | 2"

theorem toTrustCompaniesAct_checked : Checked provisions TrustCompaniesAct.provisions toTrustCompaniesAct .nil :=
  checked TrustCompaniesAct.sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
166(1) | 22B | 22B"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
6A(1) | 21(1) | earlierVersion
113(3)(b) | 62 | earlierVersion
113(3)(b) | 5C | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨2216, 1277, 1, 3, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCompaniesAct.size + toCurrencyAct.size + toPersonalDataProtectionAct.size + toFinancialProcedureAct.size + toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.size + toSecuritiesAndFuturesAct.size + toPaymentAndSettlementSystemsFinalityAndNettingAct.size + toBankingAct.size + toElectronicTransactionsAct.size + toRegistrationOfCriminalsAct.size + toFinancialAdvisersAct.size + toInsuranceAct.size + toInsolvencyRestructuringAndDissolutionAct.size + toDepositInsuranceAndPolicyOwnersProtectionSchemesAct.size + toFinanceCompaniesAct.size + toEmploymentAct.size + toPaymentServicesAct.size + toEvidenceAct.size + toExchangesDemutualisationAndMergerAct.size + toInterpretationAct.size + toGovernmentSecuritiesAct.size + toTrustCompaniesAct.size + toConstitutionOfTheRepublicOfSingapore.size, toBankingActMissing.size, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCompaniesAct_checked
#print axioms toCurrencyAct_checked
#print axioms toPersonalDataProtectionAct_checked
#print axioms toFinancialProcedureAct_checked
#print axioms toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct_checked
#print axioms toSecuritiesAndFuturesAct_checked
#print axioms toPaymentAndSettlementSystemsFinalityAndNettingAct_checked
#print axioms toBankingAct_checked
#print axioms toElectronicTransactionsAct_checked
#print axioms toRegistrationOfCriminalsAct_checked
#print axioms toFinancialAdvisersAct_checked
#print axioms toInsuranceAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toDepositInsuranceAndPolicyOwnersProtectionSchemesAct_checked
#print axioms toFinanceCompaniesAct_checked
#print axioms toEmploymentAct_checked
#print axioms toPaymentServicesAct_checked
#print axioms toEvidenceAct_checked
#print axioms toExchangesDemutualisationAndMergerAct_checked
#print axioms toInterpretationAct_checked
#print axioms toGovernmentSecuritiesAct_checked
#print axioms toTrustCompaniesAct_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked

end Law.MonetaryAuthorityOfSingaporeAct
