import Law
import Tables.FinanceCompaniesAct
import Tables.MonetaryAuthorityOfSingaporeAct
import Tables.SecuritiesAndFuturesAct
import Tables.CompaniesAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.BankingAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.DepositInsuranceAndPolicyOwnersProtectionSchemesAct
import Tables.RegistrationOfCriminalsAct
import Tables.FinancialAdvisersAct
import Tables.InsuranceAct
/-! Finance Companies Act 1967. 2020 Revised Edition. 211 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.FinanceCompaniesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(b) | 6 | 6
3(2) | (1) | 3(1)
5(3) | (2) | 5(2)
5(4) | (3) | 5(3)
6(6) | (1) | 6(1)
6(8) | (3) | 6(3)
7(2) | (1)(a) | 7(1)(a)
7(3) | (4) | 7(4)
7(3) | (1)(a) | 7(1)(a)
7(4)(b) | (3) | 7(3)
7(6) | (2) | 7(2)
7(6) | (3) | 7(3)
7(6) | (4) | 7(4)
7(6) | (5) | 7(5)
7A(3) | (2) | 7A(2)
7A(3) | (1) | 7A(1)
8(2) | 33 | 33
8(3) | (2) | 8(2)
8(4) | (1) | 8(1)
10(1) | 11 | 11
10(1) | 12 | 12
10(2) | 9 | 9
10(4) | (2) | 10(2)
11(2)(c) | 10 | 10
11(3) | (1) | 11(1)
12(2)(b) | 10 | 10
12(3) | (1) | 12(1)
14(5) | (1) | 14(1)
14(5) | (4) | 14(4)
15(1)(c)(ii) | 35(2) | 35(2)
15(3) | (1) | 15(1)
16(1) | 15 | 15
16(2) | (1)(b) | 16(1)(b)
18(2) | (1) | 18(1)
20(3) | (2) | 20(2)
20(4) | (1) | 20(1)
20(4) | (2) | 20(2)
20(5) | (1) | 20(1)
20(5) | (2) | 20(2)
20(6) | (4) | 20(4)
21(3) | (1) | 21(1)
21A(1)(g) | 21B | 21B
21A(1)(g) | (a) | 21A(1)(a)
21A(1)(g) | (f) | 21A(1)(f)
21A(2) | (1) | 21A(1)
21B(2) | (1) | 21B(1)
21B(3) | (1) | 21B(1)
21B(5) | (4) | 21B(4)
21B(6) | (1) | 21B(1)
21B(6) | (4) | 21B(4)
21B(7) | (1) | 21B(1)
21B(7) | (4) | 21B(4)
23(2) | (1)(b) | 23(1)(b)
23(2) | (c) | 23(1)(c)
23(3) | (1)(d) | 23(1)(d)
23(3) | (e) | 23(1)(e)
23(4) | (1)(f) | 23(1)(f)
23(6)(b) | (5) | 23(5)
24(2) | (1) | 24(1)
26(2) | (1) | 26(1)
27(2) | (1) | 27(1)
28(3) | (1) | 28(1)
28(4) | (3) | 28(3)
28(6) | (1) | 28(1)
29(1) | 23 | 23
29(1) | 26 | 26
29(1) | 27 | 27
29(1) | 31 | 31
29(2) | (1) | 29(1)
30(2) | (1) | 30(1)
31(2) | (1) | 31(1)
31(3) | (1)(f) | 31(1)(f)
31(4) | (3) | 31(3)
31(4) | (1)(f) | 31(1)(f)
31(5) | (3) | 31(3)
31(5) | (4) | 31(4)
31(5) | (1)(f) | 31(1)(f)
32(1) | (4) | 32(4)
33(3) | (1) | 33(1)
33(3) | (2) | 33(2)
33(5) | (4) | 33(4)
33(6) | (4) | 33(4)
34(2) | (1) | 34(1)
34A | 35 | 35
34A | 39 | 39
34A(a) | 35 | 35
34A(b) | 35 | 35
34A(b) | 35 | 35
34A(b) | 35 | 35
35(1) | (2) | 35(2)
35(2) | (1) | 35(1)
35(4) | (2) | 35(2)
35(4) | 15(1)(c)(ii) | 15(1)(c)(ii)
35(4)(b) | (2) | 35(2)
35(6) | (2)(a) | 35(2)(a)
36(6) | (4) | 36(4)
36(6) | (5) | 36(5)
36(7) | (4) | 36(4)
36(7) | (6) | 36(6)
36(8) | (5) | 36(5)
36(9)(a)(i) | (ii) | 36(9)(a)(ii)
36(9)(a)(ii) | (i) | 36(9)(a)(i)
36(9)(a)(ii) | (ii) | 36(9)(a)(ii)
36(10) | (7) | 36(7)
36(10) | (8) | 36(8)
38(2)(a) | (1)(b) | 38(1)(b)
38(2)(b) | (1)(b) | 38(1)(b)
39(b) | 42 | 42
39B(2) | (1) | 39B(1)
39B(3) | (1)(a) | 39B(1)(a)
39B(5) | (4) | 39B(4)
39B(6) | (4) | 39B(4)
39B(8)(a) | (7) | 39B(7)
39B(8)(b) | (7) | 39B(7)
39B(9) | (7) | 39B(7)
39B(9) | (8) | 39B(8)
39C(2) | (1) | 39C(1)
39C(2)(b) | 39B(1)(a) | 39B(1)(a)
39C(2)(d) | (a) | 39C(2)(a)
39C(2)(e) | (a) | 39C(2)(a)
39C(2)(e) | (d) | 39C(2)(d)
39C(2)(f) | (a) | 39C(2)(a)
39C(2)(f) | (c) | 39C(2)(c)
39C(4) | 39B(1)(a) | 39B(1)(a)
39C(8) | (7) | 39C(7)
39C(9) | (10) | 39C(10)
39C(9) | (7) | 39C(7)
39C(10) | (7) | 39C(7)
39C(11) | (7) | 39C(7)
39C(13) | (12) | 39C(12)
41(3)(b) | (1) | 41(1)
41(4) | (1) | 41(1)
41(4) | (3) | 41(3)
41(5) | (4) | 41(4)
41(5)(d) | (b) | 41(5)(b)
41(5)(d) | (c) | 41(5)(c)
41(6) | (4) | 41(4)
41(6) | (5) | 41(5)
44(1) | 44A | 44A
44(2) | 44A | 44A
44A(2) | (1) | 44A(1)
46(1) | 23 | 23
46(1) | 27 | 27
46(2)(b) | 23 | 23
46(2)(b) | 27 | 27
46(3) | (2) | 46(2)
47(3) | (2)(c) | 47(2)(c)
47(4) | (2) | 47(2)
47(4)(b) | (a) | 47(4)(a)
47(5) | (4) | 47(4)
47(5)(a) | (4)(b) | 47(4)(b)
47(5)(b) | (2) | 47(2)
47(6) | (2) | 47(2)
47(7) | (1) | 47(1)
47(7) | (2) | 47(2)
48A(3) | (1) | 48A(1)
48A(3) | (2) | 48A(2)
48A(5) | (1) | 48A(1)
48A(5) | (2) | 48A(2)
48B(a) | 6(7) | 6(7)
48B(b)(i) | 35(2) | 35(2)
48B(b)(ii) | 35(2) | 35(2)
48B(b)(iii) | 42 | 42
48B(b)(iii) | 35 | 35
48B(b)(iv) | 6A | Part6A
49(2) | (1) | 49(1)
49(3) | (1) | 49(1)
53(2) | 3 | 3
57(2) | (1) | 57(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Monetary Authority of Singapore Act 1970. -/
noncomputable def toMonetaryAuthorityOfSingaporeAct : Tree Ref := refs% "
2 | 3 | 3
15(1)(c)(ii) | 2 | Part4BDiv2
15(1)(c)(ii) | 3 | Part4BDiv3
15(1)(c)(ii) | 4 | Part4BDiv4
15(1)(c)(ii) | 4A | Part4BDiv4A
15(1)(c)(ii) | 4B | Part4B
44A(1)(c) | 98 | 98
44A(1)(c) | 103 | 103
44A(1)(c) | 104 | 104
44A(1)(c) | 105 | 105
44A(1)(c) | 106 | 106
47(2)(b) | the Schedule | Sch
47(9) | the Schedule | Sch
54(1) | 4B | Part4B"

theorem toMonetaryAuthorityOfSingaporeAct_checked : Checked provisions MonetaryAuthorityOfSingaporeAct.provisions toMonetaryAuthorityOfSingaporeAct .nil :=
  checked MonetaryAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Securities and Futures Act 2001. -/
noncomputable def toSecuritiesAndFuturesAct : Tree Ref := refs% "
2(b) | 2(1) | 2(1)
2(c) | 2(1) | 2(1)
2(c) | 2(1) | 2(1)
2(c) | 2(1) | 2(1)
47(1)(e) | 101A | 101A
47(1)(e) | 123ZZC | 123ZZC"

theorem toSecuritiesAndFuturesAct_checked : Checked provisions SecuritiesAndFuturesAct.provisions toSecuritiesAndFuturesAct .nil :=
  checked SecuritiesAndFuturesAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2(b) | 6 | 6
7(7) | 81 | 81
10(3)(d) | 7(6) | 7(6)
10(3)(d) | (10) | 7(10)
12(2)(c) | 81 | 81
21A(3)(b) | 6 | 6
23(5)(e) | 6 | 6
29(2) | 6 | 6
33(3) | 205 | 205
39A | 4(1) | 4(1)
40 | 201(1) | 201(1)
40 | (2) | 201(2)
41(4) | 207 | 207"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
2(b) | 2(1) | 2(1)
2(c) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Banking Act 1970. -/
noncomputable def toBankingAct : Tree Ref := refs% "
43 | 60 | 60"

theorem toBankingAct_checked : Checked provisions BankingAct.provisions toBankingAct .nil :=
  checked BankingAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
44(2) | 203(1) | 203(1)
55(1)(b) | 141 | 141"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Deposit Insurance and Policy Owners’ Protection Schemes Act 2011. -/
noncomputable def toDepositInsuranceAndPolicyOwnersProtectionSchemesAct : Tree Ref := refs% "
44A(3) | 2(1) | 2(1)"

theorem toDepositInsuranceAndPolicyOwnersProtectionSchemesAct_checked : Checked provisions DepositInsuranceAndPolicyOwnersProtectionSchemesAct.provisions toDepositInsuranceAndPolicyOwnersProtectionSchemesAct .nil :=
  checked DepositInsuranceAndPolicyOwnersProtectionSchemesAct.sorted (by decide +kernel)

/-- To Registration of Criminals Act 1949. -/
noncomputable def toRegistrationOfCriminalsAct : Tree Ref := refs% "
47(1)(a)(iii) | Third | Sch3"

theorem toRegistrationOfCriminalsAct_checked : Checked provisions RegistrationOfCriminalsAct.provisions toRegistrationOfCriminalsAct .nil :=
  checked RegistrationOfCriminalsAct.sorted (by decide +kernel)

/-- To Financial Advisers Act 2001. -/
noncomputable def toFinancialAdvisersAct : Tree Ref := refs% "
47(1)(e) | 68 | 68"

theorem toFinancialAdvisersAct_checked : Checked provisions FinancialAdvisersAct.provisions toFinancialAdvisersAct .nil :=
  checked FinancialAdvisersAct.sorted (by decide +kernel)

/-- To Insurance Act 1966. -/
noncomputable def toInsuranceAct : Tree Ref := refs% "
47(1)(e) | 74 | 74"

theorem toInsuranceAct_checked : Checked provisions InsuranceAct.provisions toInsuranceAct .nil :=
  checked InsuranceAct.sorted (by decide +kernel)

def counts : Counts := ⟨581, 211, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toMonetaryAuthorityOfSingaporeAct.size + toSecuritiesAndFuturesAct.size + toCompaniesAct.size + toLimitedLiabilityPartnershipsAct.size + toBankingAct.size + toInsolvencyRestructuringAndDissolutionAct.size + toDepositInsuranceAndPolicyOwnersProtectionSchemesAct.size + toRegistrationOfCriminalsAct.size + toFinancialAdvisersAct.size + toInsuranceAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toMonetaryAuthorityOfSingaporeAct_checked
#print axioms toSecuritiesAndFuturesAct_checked
#print axioms toCompaniesAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toBankingAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toDepositInsuranceAndPolicyOwnersProtectionSchemesAct_checked
#print axioms toRegistrationOfCriminalsAct_checked
#print axioms toFinancialAdvisersAct_checked
#print axioms toInsuranceAct_checked

end Law.FinanceCompaniesAct
