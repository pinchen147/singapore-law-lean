import Law
import Tables.CorporateServiceProvidersAct2024
import Tables.AccountantsAct
import Tables.BusinessNamesRegistrationAct
import Tables.AccountingAndCorporateRegulatoryAuthorityAct
import Tables.CompaniesAct
import Tables.SecuritiesAndFuturesAct
import Tables.VariableCapitalCompaniesAct
import Tables.CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct
import Tables.TerrorismSuppressionOfFinancingAct
import Tables.PenalCode
import Tables.LimitedLiabilityPartnershipsAct
import Tables.InterpretationAct
/-! Corporate Service Providers Act 2024. Act 22 of 2024. 367 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CorporateServiceProvidersAct2024

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1)(d) | 5(2)(b) | 5(2)(b)
2(1)(f)(ii) | 7(2) | 7(2)
2(1)(f)(ii) | 8 | 8
2(1)(f)(ii) | 15(3) | 15(3)
2(1)(f)(ii) | 10 | 10
2(1)(f)(ii) | 5(2)(b) | 5(2)(b)
2(1)(e) | (a) | 2(1)(a)
2(1)(e) | (b) | 2(1)(b)
2(1)(e) | (c) | 2(1)(c)
2(1)(e) | (d) | 2(1)(d)
2(1)(b) | 42(3) | 42(3)
2(1)(b) | 8 | 8
2(1)(b) | 44(1) | 44(1)
2(1)(b) | 10 | 10
2(1)(b) | 5(2)(a) | 5(2)(a)
2(1)(b) | 35 | 35
2(2) | (1) | 2(1)
2(3)(a) | 19(2) | 19(2)
2(3)(a) | (3) | 19(3)
2(3)(b) | 21(2) | 21(2)
2(3)(b) | (3) | 21(3)
3(2) | (1) | 3(1)
3(3) | (1) | 3(1)
7(2) | 8 | 8
7(2) | 18(2) | 18(2)
7(2) | 19(2) | 19(2)
7(2) | (3) | 19(3)
7(3) | 18(2) | 18(2)
7(3) | 19(2) | 19(2)
7(3) | (3) | 19(3)
7(4) | (1) | 7(1)
8(6) | (3)(a) | 8(3)(a)
9(1)(f) | 19(2) | 19(2)
9(2) | (1)(c) | 9(1)(c)
10(5) | (3)(a) | 10(3)(a)
11(1)(c) | 21(2) | 21(2)
11(2) | (1)(b) | 11(1)(b)
12(1)(a) | 8(1) | 8(1)
12(1)(a) | 10(1) | 10(1)
12(1)(b) | (a) | 12(1)(a)
12(2) | (1) | 12(1)
13(3) | (2)(b) | 13(2)(b)
13(4)(a) | (3)(a) | 13(3)(a)
13(4)(b) | (3)(b) | 13(3)(b)
13(4)(c) | (2)(b) | 13(2)(b)
13(4)(c) | (2) | 13(2)
13(4)(c) | (3)(b) | 13(3)(b)
13(5) | (2) | 13(2)
13(6) | (5) | 13(5)
14(2) | (1)(b) | 14(1)(b)
15(1) | (2) | 15(2)
15(2) | (1) | 15(1)
15(2)(b) | (1) | 15(1)
15(3) | (2)(a) | 15(2)(a)
15(3) | (1) | 15(1)
15(3)(a) | 10 | 10
15(3)(b) | 20(2) | 20(2)
15(3)(b) | 21(2) | 21(2)
15(3)(b) | (3) | 21(3)
15(4)(b) | (e) | 2(1)(e)
15(4)(b) | 2(1) | 2(1)
15(5) | (2) | 15(2)
15(5) | (1) | 15(1)
16(2) | (1) | 16(1)
16(3) | (1) | 16(1)
17(3) | (2) | 17(2)
17(4)(d) | (c) | 17(4)(c)
17(6)(d) | (a) | 17(6)(a)
17(6)(d) | (b) | 17(6)(b)
17(6)(d) | (c) | 17(6)(c)
17(7) | (1) | 17(1)
17(7) | (2) | 17(2)
17(7) | (4) | 17(4)
17(7) | (5) | 17(5)
17(7) | (6) | 17(6)
18(1)(a) | 9(1)(a) | 9(1)(a)
18(3) | (1)(e) | 18(1)(e)
18(3) | (2)(d) | 18(2)(d)
18(3) | (4) | 18(4)
18(4) | (3) | 18(3)
18(4)(b)(ii) | 19 | 19
18(4)(b)(iii) | 19 | 19
19(3) | (2)(d) | 19(2)(d)
19(3) | 28 | 28
20(2)(b) | 18(2) | 18(2)
20(2)(b) | 19(2) | 19(2)
20(2)(b) | (3) | 19(3)
20(3) | (1)(d) | 20(1)(d)
20(3) | (2)(d) | 20(2)(d)
20(3) | (4) | 20(4)
20(4) | (3) | 20(3)
20(4)(b)(ii) | 21 | 21
20(4)(b)(iii) | 21 | 21
21(3) | (2)(d) | 21(2)(d)
21(3) | 28 | 28
22(1) | 18(1) | 18(1)
22(1) | 18(1)(a) | 18(1)(a)
22(1) | (b) | 18(1)(b)
22(1) | (c) | 18(1)(c)
22(1) | (d) | 18(1)(d)
22(1) | 18(2) | 18(2)
22(1) | 18(2)(a) | 18(2)(a)
22(1) | (b) | 18(2)(b)
22(1) | (c) | 18(2)(c)
22(1) | 19(2) | 19(2)
22(1) | (3) | 19(3)
22(1) | 20(1) | 20(1)
22(1) | 20(1)(a) | 20(1)(a)
22(1) | (b) | 20(1)(b)
22(1) | (c) | 20(1)(c)
22(1) | 20(2) | 20(2)
22(1) | 20(2)(a) | 20(2)(a)
22(1) | (b) | 20(2)(b)
22(1) | (c) | 20(2)(c)
22(1) | 21(2) | 21(2)
22(1) | (3) | 21(3)
22(1)(b) | 18(1) | 18(1)
22(1)(b) | (2) | 18(2)
22(1)(b) | 19(2) | 19(2)
22(1)(b) | (3) | 19(3)
22(1)(b) | 20(1) | 20(1)
22(1)(b) | (2) | 20(2)
22(1)(b) | 21(2) | 21(2)
22(1)(b) | (3) | 21(3)
22(2) | (1)(c) | 22(1)(c)
22(2) | 18(1) | 18(1)
22(2) | (2) | 18(2)
22(2) | 19(2) | 19(2)
22(2) | (3) | 19(3)
22(2) | 20(1) | 20(1)
22(2) | (2) | 20(2)
22(2) | 21(2) | 21(2)
22(2) | (3) | 21(3)
22(3) | (2) | 22(2)
22(4) | 18(1) | 18(1)
22(4) | (2) | 18(2)
22(4) | 19(2) | 19(2)
22(4) | (3) | 19(3)
22(4) | 20(1) | 20(1)
22(4) | (2) | 20(2)
22(4) | 21(2) | 21(2)
22(4) | (3) | 21(3)
23(1)(a) | 8 | 8
23(1)(b) | 10 | 10
23(1)(c) | 13 | 13
23(1)(d) | 18(1) | 18(1)
23(1)(d) | (2) | 18(2)
23(1)(d) | 19(2) | 19(2)
23(1)(d) | (3) | 19(3)
23(1)(d) | 20(1) | 20(1)
23(1)(d) | (2) | 20(2)
23(1)(d) | 21(2) | 21(2)
23(1)(d) | (3) | 21(3)
23(1)(e) | 18(1)(e) | 18(1)(e)
23(1)(e) | (2)(d) | 18(2)(d)
23(1)(e) | 20(1)(d) | 20(1)(d)
23(1)(e) | (2)(d) | 20(2)(d)
23(5) | (3) | 23(3)
24 | 23 | 23
25 | 8(1) | 8(1)
25 | 10(1) | 10(1)
28(1) | 19(2) | 19(2)
28(1) | 21(2) | 21(2)
28(1) | 23 | 23
28(3)(b) | 23 | 23
29(3) | (2) | 29(2)
29(5) | (2) | 29(2)
30(3) | (2) | 30(2)
30(5) | (2) | 30(2)
30(6)(b) | 29(6) | 29(6)
30(6)(b) | (2) | 30(2)
30(6)(b) | 29(6) | 29(6)
35(2) | (1) | 35(1)
35(2)(e) | 32 | 32
35(4) | (2)(d) | 35(2)(d)
36(b) | 2(1) | 2(1)
36(e) | (f)(i) | 2(1)(f)(i)
36(e) | 2(1) | 2(1)
36(f) | (f)(ii) | 2(1)(f)(ii)
36(f) | 2(1) | 2(1)
37(c) | 2(1) | 2(1)
38(a) | 2(1) | 2(1)
38(b) | 38(b) | 38(b)
39(a) | 2(1) | 2(1)
40 | 2(1) | 2(1)
41 | 36 | 36
41 | 7 | 7
41 | 7 | 7
41 | 10 | 10
41 | 10 | 10
41 | 36 | 36
41 | 36 | 36
42(1)(a) | 7 | 7
42(1)(c) | 7(1) | 7(1)
42(1)(c) | 7 | 7
42(1)(c) | (2) | 42(2)
42(2) | (1) | 42(1)
42(2)(a) | 7 | 7
42(2)(b) | (a) | 42(2)(a)
42(3) | 7 | 7
42(3) | 8 | 8
42(3) | (f)(i) | 2(1)(f)(i)
42(3) | 2(1) | 2(1)
42(4) | (3) | 42(3)
42(4) | 8(3) | 8(3)
42(5)(a) | 36 | 36
42(5)(b) | 8 | 8
42(5)(b) | (f)(i) | 2(1)(f)(i)
42(5)(b) | 2(1) | 2(1)
43(1)(a) | 36 | 36
43(1)(b) | 36 | 36
43(2) | (3) | 43(3)
43(2)(a)(i) | 36 | 36
43(2)(a)(ii) | (1) | 43(1)
43(2)(a)(ii) | 36 | 36
43(2)(c) | 18(1) | 18(1)
43(2)(c) | 19(2) | 19(2)
43(2)(c) | (3) | 19(3)
43(3)(a)(i) | 36 | 36
43(3)(a)(ii) | (1) | 43(1)
43(3)(a)(ii) | 36 | 36
43(3)(c) | 19(2) | 19(2)
43(3)(c) | (3) | 19(3)
43(4)(a) | 36 | 36
43(4)(a) | 36 | 36
43(5)(a) | 36 | 36
43(5)(b) | 36 | 36
44(1) | 10 | 10
44(1) | 10 | 10
44(2) | (1) | 44(1)
44(2) | 10(3) | 10(3)
44(3)(a) | 36 | 36
44(3)(b) | 10 | 10
45(1)(a) | 36 | 36
45(1)(b) | 36 | 36
45(2) | (3) | 45(3)
45(2)(a)(i) | 36 | 36
45(2)(a)(ii) | (1) | 45(1)
45(2)(a)(ii) | 36 | 36
45(2)(c) | 20(1) | 20(1)
45(2)(c) | 21(2) | 21(2)
45(2)(c) | (3) | 21(3)
45(3)(a)(i) | 36 | 36
45(3)(a)(ii) | (1) | 45(1)
45(3)(a)(ii) | 36 | 36
45(3)(c) | 21(2) | 21(2)
45(3)(c) | (3) | 21(3)
45(4)(a) | 36 | 36
45(5)(a) | 36 | 36
45(5)(b) | 36 | 36"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Accountants Act 2004. -/
noncomputable def toAccountantsAct : Tree Ref := refs% "
2(1) | 2(1) | 2(1)
2(1)(b) | 2(1) | 2(1)"

theorem toAccountantsAct_checked : Checked provisions AccountantsAct.provisions toAccountantsAct .nil :=
  checked AccountantsAct.sorted (by decide +kernel)

/-- To Business Names Registration Act 2014. -/
noncomputable def toBusinessNamesRegistrationAct : Tree Ref := refs% "
2(1)(d) | 8 | 8
37 | 6(3) | 6(3)
37(a) | (f) | 6(3)(f)"

theorem toBusinessNamesRegistrationAct_checked : Checked provisions BusinessNamesRegistrationAct.provisions toBusinessNamesRegistrationAct .nil :=
  checked BusinessNamesRegistrationAct.sorted (by decide +kernel)

/-- To Accounting and Corporate Regulatory Authority Act 2004. -/
noncomputable def toAccountingAndCorporateRegulatoryAuthorityAct : Tree Ref := refs% "
2(1)(d) | Fifth | Sch5
2(1)(b) | Fifth | Sch5
2(1)(b) | Second | Sch2
2(1)(d) | 3 | 3
2(1)(e) | 27(1) | 27(1)
36(a) | 26 | 26
36(b) | 26 | 26
36(c) | 27(1)(d) | 27(1)(d)
36(d) | 27(1) | 27(1)
36(d) | (e) | 27(1)(e)
36(e) | 28(2) | 28(2)
36(f) | 28 | 28
36(f) | (3) | 28(3)
36(g) | 28(4) | 28(4)
36(h) | 31 | 31
36(h) | 34 | 34
36(i) | 35(2) | 35(2)
36(i) | (a) | 35(2)(a)
36(j) | 35(2) | 35(2)
36(j) | (b) | 35(2)(b)
36(j) | 28(2) | 28(2)
36(j) | (3) | 28(3)
36(k) | 35(2) | 35(2)
36(k) | (c) | 35(2)(c)
36(k) | (f) | 35(2)(f)
36(l) | 35(2)(h) | 35(2)(h)
36(l) | 31(9) | 31(9)
36(l) | 32(9) | 32(9)
36(m) | 39 | 39
36(m) | (5) | 39(5)
36(n) | Second | Sch2
37(a) | 31 | 31
41 | 2(1) | 2(1)
42(4) | 31 | 31"

theorem toAccountingAndCorporateRegulatoryAuthorityAct_checked : Checked provisions AccountingAndCorporateRegulatoryAuthorityAct.provisions toAccountingAndCorporateRegulatoryAuthorityAct .nil :=
  checked AccountingAndCorporateRegulatoryAuthorityAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2(1)(d) | 4(1) | 4(1)
2(1)(e) | 4(1) | 4(1)
38(a) | 4(1) | 4(1)
38(b) | 145 | 145
38(b) | 6 | 6
38(c) | 386AB | 386AB
38(d) | 386AG(4) | 386AG(4)
38(d) | 386AH(4) | 386AH(4)
38(d) | 386AI(4) | 386AI(4)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Securities and Futures Act 2001. -/
noncomputable def toSecuritiesAndFuturesAct : Tree Ref := refs% "
2(1)(d) | 2(1) | 2(1)"

theorem toSecuritiesAndFuturesAct_checked : Checked provisions SecuritiesAndFuturesAct.provisions toSecuritiesAndFuturesAct .nil :=
  checked SecuritiesAndFuturesAct.sorted (by decide +kernel)

/-- To Variable Capital Companies Act 2018. -/
noncomputable def toVariableCapitalCompaniesAct : Tree Ref := refs% "
2(1)(b) | 2(1) | 2(1)
40 | 2(1) | 2(1)"

theorem toVariableCapitalCompaniesAct_checked : Checked provisions VariableCapitalCompaniesAct.provisions toVariableCapitalCompaniesAct .nil :=
  checked VariableCapitalCompaniesAct.sorted (by decide +kernel)

/-- To Corruption, Drug Trafficking and Other Serious Crimes (Confiscation of Benefits) Act 1992. -/
noncomputable def toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct : Tree Ref := refs% "
17(4)(c) | 45 | 45"

theorem toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct_checked : Checked provisions CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.provisions toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct .nil :=
  checked CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.sorted (by decide +kernel)

/-- To Terrorism (Suppression of Financing) Act 2002. -/
noncomputable def toTerrorismSuppressionOfFinancingAct : Tree Ref := refs% "
17(4)(c) | 8 | 8
17(4)(c) | 10 | 10"

theorem toTerrorismSuppressionOfFinancingAct_checked : Checked provisions TerrorismSuppressionOfFinancingAct.provisions toTerrorismSuppressionOfFinancingAct .nil :=
  checked TerrorismSuppressionOfFinancingAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
29(4)(a) | 5 | Chap5
29(4)(a) | 5A | Chap5A
30(4)(a) | 5 | Chap5
30(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
39(a) | 43 | 43
39(b) | 48(4) | 48(4)
39(b) | 49(4) | 49(4)
39(b) | 50(4) | 50(4)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
46(2) | 16 | 16"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
41 | 32 | earlierVersion
41 | 31 | earlierVersion
42(1)(b) | 31 | earlierVersion
42(3) | 31 | earlierVersion
43(1)(a) | 31(15) | earlierVersion
43(1)(a) | 31(10)(a) | earlierVersion
43(1)(a) | (b) | earlierVersion
43(1)(a) | (c) | earlierVersion
43(1)(a) | (13) | earlierVersion
43(1)(a) | (14) | earlierVersion
43(1)(b) | 31(10)(a) | earlierVersion
43(1)(b) | (b) | earlierVersion
43(1)(b) | (c) | earlierVersion
43(1)(b) | (13) | earlierVersion
43(1)(b) | (14) | earlierVersion
43(2)(a)(i) | 31(10)(a) | earlierVersion
43(2)(a)(i) | (b) | earlierVersion
43(2)(a)(i) | (c) | earlierVersion
43(2)(a)(i) | (13) | earlierVersion
43(2)(a)(i) | (14) | earlierVersion
43(3)(a)(i) | 31(13) | earlierVersion
43(3)(a)(i) | (14) | earlierVersion
43(5)(a) | 33(3) | earlierVersion
43(5)(b) | 33 | earlierVersion
44(1) | 32 | earlierVersion
44(1) | 32 | earlierVersion
44(2) | 32 | earlierVersion
45(1)(a) | 32(15) | earlierVersion
45(1)(a) | 32(10)(a) | earlierVersion
45(1)(a) | (b) | earlierVersion
45(1)(a) | (12) | earlierVersion
45(1)(a) | (13) | earlierVersion
45(1)(a) | (14) | earlierVersion
45(1)(b) | 32(10)(a) | earlierVersion
45(1)(b) | (b) | earlierVersion
45(1)(b) | (12) | earlierVersion
45(1)(b) | (13) | earlierVersion
45(1)(b) | (14) | earlierVersion
45(2)(a)(i) | 32(10)(a) | earlierVersion
45(2)(a)(i) | (b) | earlierVersion
45(2)(a)(i) | (12) | earlierVersion
45(2)(a)(i) | (13) | earlierVersion
45(2)(a)(i) | (14) | earlierVersion
45(3)(a)(i) | 32(12) | earlierVersion
45(3)(a)(i) | (13) | earlierVersion
45(3)(a)(i) | (14) | earlierVersion
45(5)(a) | 33(3) | earlierVersion
45(5)(b) | 33 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
36(g) | (2) | quotedText
36(m) | (1) | quotedText
37(b) | (b) | quotedText
38(b) | (2) | quotedText
38(b) | (1) | quotedText
38(b) | (1) | quotedText"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨528, 313, 0, 48, 6⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toAccountantsAct.size + toBusinessNamesRegistrationAct.size + toAccountingAndCorporateRegulatoryAuthorityAct.size + toCompaniesAct.size + toSecuritiesAndFuturesAct.size + toVariableCapitalCompaniesAct.size + toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.size + toTerrorismSuppressionOfFinancingAct.size + toPenalCode.size + toLimitedLiabilityPartnershipsAct.size + toInterpretationAct.size, 0, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toAccountantsAct_checked
#print axioms toBusinessNamesRegistrationAct_checked
#print axioms toAccountingAndCorporateRegulatoryAuthorityAct_checked
#print axioms toCompaniesAct_checked
#print axioms toSecuritiesAndFuturesAct_checked
#print axioms toVariableCapitalCompaniesAct_checked
#print axioms toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct_checked
#print axioms toTerrorismSuppressionOfFinancingAct_checked
#print axioms toPenalCode_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toInterpretationAct_checked

end Law.CorporateServiceProvidersAct2024
