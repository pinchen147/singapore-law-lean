import Law
import Tables.PawnbrokersAct
import Tables.PreciousStonesAndPreciousMetalsPreventionOfMoneyLaunderingAndTerrorismFinancingAct
import Tables.CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct
import Tables.TerrorismSuppressionOfFinancingAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.MonetaryAuthorityOfSingaporeAct
import Tables.CompaniesAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.BankingAct
import Tables.CriminalProcedureCode
import Tables.PenalCode
/-! Pawnbrokers Act 2015. 2020 Revised Edition. 319 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PawnbrokersAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 3(4) | 3(4)
Sch1 | 82(1) | 82(1)
Sch2 | 50 | 50
Sch2 | 82(1) | 82(1)
Sch2:3 | 67 | 67
Sch2:4(a) | 66 | 66
Sch2:4(b) | 67 | 67
Sch3 | 74(4) | 74(4)
Sch3 | 75 | 75
Sch3 | 76(1) | 76(1)
Sch3 | 82(1) | 82(1)
Sch3:1(1)(d) | 80(5) | 80(5)
Sch3:2(1) | 3 | Sch3:3
Sch3:2(2) | (1)(a) | Sch3:2(1)(a)
Sch3:2(4)(d) | (c) | Sch3:2(4)(c)
Sch3:3(1) | 2(1) | Sch3:2(1)
Sch3:3(2) | 4 | Sch3:4
Sch3:3(2) | 5 | Sch3:5
Sch3:3(2) | 6 | Sch3:6
Sch3:3(2) | 7 | Sch3:7
Sch3:3(2) | 8 | Sch3:8
Sch3:3(5) | (2) | Sch3:3(2)
Sch3:3(5) | (3) | Sch3:3(3)
Sch3:3(5) | (4) | Sch3:3(4)
Sch3:3(6) | (2) | Sch3:3(2)
Sch3:3(6) | (3) | Sch3:3(3)
Sch3:3(6) | (4) | Sch3:3(4)
Sch3:3(6) | 9 | Sch3:9
Sch3:3(7) | (2) | Sch3:3(2)
Sch3:3(7) | (3) | Sch3:3(3)
Sch3:3(7) | (4) | Sch3:3(4)
Sch3:3(7) | 10 | Sch3:10
Sch3:4(3)(a) | 5 | Sch3:5
Sch3:4(3)(a) | 6 | Sch3:6
Sch3:6(3)(a)(iii) | (i) | Sch3:6(3)(a)(i)
Sch3:6(3)(a)(iii) | (ii) | Sch3:6(3)(a)(ii)
Sch3:6(3)(b)(ii) | (i) | Sch3:6(3)(b)(i)
Sch3:6(5) | (4) | Sch3:6(4)
Sch3:7 | 4 | Sch3:4
Sch3:7 | 5 | Sch3:5
Sch3:7 | 6 | Sch3:6
Sch3:8(1) | 4 | Sch3:4
Sch3:8(1) | 5 | Sch3:5
Sch3:8(1) | 6 | Sch3:6
Sch3:8(2) | (1) | Sch3:8(1)
Sch3:8(3) | (1) | Sch3:8(1)
Sch3:8(4) | 4 | Sch3:4
Sch3:8(4) | 5 | Sch3:5
Sch3:8(4) | 6 | Sch3:6
Sch3:9(1)(a) | 2(1)(a) | Sch3:2(1)(a)
Sch3:9(1)(d) | 2(1)(a) | Sch3:2(1)(a)
Sch3:9(3) | (1)(d) | Sch3:9(1)(d)
Sch3:9(3) | (2)(d) | Sch3:9(2)(d)
Sch3:10(1) | 3(2) | Sch3:3(2)
Sch3:10(1) | (3) | Sch3:3(3)
Sch3:10(1) | (4) | Sch3:3(4)
Sch3:10(2) | (1) | Sch3:10(1)
Sch3:10(2)(a)(i) | 9(1)(a) | Sch3:9(1)(a)
Sch3:10(2)(a)(i) | (d) | Sch3:9(1)(d)
Sch3:10(2)(a)(i) | 9(2)(a) | Sch3:9(2)(a)
Sch3:10(3) | (1) | Sch3:10(1)
Sch3:11 | 3 | Sch3:3
Sch3:11 | 4 | Sch3:4
Sch3:11 | 5 | Sch3:5
Sch3:11 | 6 | Sch3:6
Sch3:11 | 9 | Sch3:9
Sch3:11 | 10 | Sch3:10
Sch3:12(2) | (1) | Sch3:12(1)
Sch3:15(1) | 74A(1) | 74A(1)
Sch3:15(2) | 74A(2) | 74A(2)
2(1)(b)(vii) | 54(2) | 54(2)
2(1)(b)(vii) | (3) | 54(3)
2(1)(b)(vii) | 5 | 5
3(4) | First | Sch1
6(1) | (2) | 6(2)
6(2)(b) | 41 | 41
6(2)(c) | 43 | 43
6(2)(d) | 46 | 46
6(3) | (1) | 6(1)
6(4) | (3) | 6(3)
6(4) | (1) | 6(1)
12(1)(c) | (2)(c) | 12(2)(c)
12(2) | (1) | 12(1)
12(2)(c) | 16 | 16
12(3) | (2)(c) | 12(2)(c)
13 | 12(2)(a) | 12(2)(a)
13 | (b) | 12(2)(b)
13 | 12(2)(c) | 12(2)(c)
14(2) | (1) | 14(1)
14(3) | (1) | 14(1)
14(3)(b) | 16 | 16
15 | 14(3) | 14(3)
16(1) | 12(2)(c) | 12(2)(c)
16(1) | 14(3)(b) | 14(3)(b)
16(3) | (2)(b) | 16(2)(b)
16(3) | (2) | 16(2)
16(4) | (2)(b) | 16(2)(b)
16(5) | (2)(b) | 16(2)(b)
16(6) | (2)(b) | 16(2)(b)
16(7) | (6) | 16(6)
16(8) | 14(3)(b) | 14(3)(b)
17(a) | 12(2)(a) | 12(2)(a)
17(a) | (b) | 12(2)(b)
17(b) | 12(2)(c) | 12(2)(c)
17(c) | 14(3)(a) | 14(3)(a)
17(c) | 14(3)(b) | 14(3)(b)
18(2) | (1) | 18(1)
19(1) | 20 | 20
19(1) | 29 | 29
19(2) | 20 | 20
19(2) | 29 | 29
22(2) | 50 | 50
23(2) | (1) | 23(1)
24(2) | (1) | 24(1)
27(3) | 37(2)(a) | 37(2)(a)
29(1)(i) | (a) | 29(1)(a)
29(1)(i) | (h) | 29(1)(h)
29(2) | (1) | 29(1)
30(2) | (1) | 30(1)
30(4)(a) | (1) | 30(1)
30(4)(b) | (1) | 30(1)
31(2) | (1) | 31(1)
31(3) | (1) | 31(1)
31(4) | (1) | 31(1)
31(6) | (1) | 31(1)
31(7)(a) | (1) | 31(1)
31(7)(a) | (6) | 31(6)
31(7)(b) | (6) | 31(6)
32(1) | 31 | 31
32(2) | (1) | 32(1)
32(2) | 31 | 31
33(1) | (2) | 33(2)
33(2)(b) | (1) | 33(1)
34(3) | (1) | 34(1)
34(4) | (1) | 34(1)
35(3) | (2) | 35(2)
36(2) | (1) | 36(1)
37(2) | (1) | 37(1)
37(2) | 36(2) | 36(2)
37(2)(b) | (a) | 37(2)(a)
37(2)(b) | 27 | 27
38(1) | 36 | 36
38(1) | 37 | 37
38(3) | (2)(b) | 38(2)(b)
38(3) | (2) | 38(2)
38(4) | (2)(b) | 38(2)(b)
38(5) | (2)(b) | 38(2)(b)
38(6) | (2)(b) | 38(2)(b)
38(7) | (6) | 38(6)
39 | 36 | 36
39 | 37 | 37
41(1)(c) | 38(6) | 38(6)
41(1)(c) | 36(2)(b) | 36(2)(b)
41(3)(a)(iii) | (1) | 41(1)
41(3)(b)(i) | 3 | Part2Div3
41(3)(d) | 27(1) | 27(1)
41(4) | (1) | 41(1)
41(5) | (3)(a) | 41(3)(a)
41(5) | (b) | 41(3)(b)
41(6) | (3)(a) | 41(3)(a)
41(6) | (b) | 41(3)(b)
43(2) | (1)(a) | 43(1)(a)
43(3) | (1)(a) | 43(1)(a)
44 | 45 | 45
44 | 43(1)(a) | 43(1)(a)
45(1) | 44 | 44
45(1) | 43(1)(a) | 43(1)(a)
45(3) | (2)(b) | 45(2)(b)
45(3) | (2) | 45(2)
45(4) | (2)(b) | 45(2)(b)
45(5) | (2)(b) | 45(2)(b)
45(6) | (2)(b) | 45(2)(b)
45(7) | (6) | 45(6)
47 | 43(1)(a) | 43(1)(a)
47 | 46 | 46
48(2) | (1) | 48(1)
48(3) | (1) | 48(1)
49(5) | (1) | 49(1)
49(5) | (2) | 49(2)
49(5) | (3) | 49(3)
49(5) | (4) | 49(4)
50(1) | Second | Sch2
50(2) | Second | Sch2
50(3) | (1) | 50(1)
51(1) | 48 | 48
51(1) | 49 | 49
51(1) | 50 | 50
51(1) | (2) | 51(2)
51(1) | (5) | 51(5)
51(3) | 49(2) | 49(2)
51(5) | 48(1) | 48(1)
51(5) | 50(1) | 50(1)
54(2) | (3) | 54(3)
54(3) | (2) | 54(2)
54(3)(b) | (a) | 54(3)(a)
55(3) | 51 | 51
57(1) | 56 | 56
57(1) | (2) | 57(2)
57(2)(c) | 66 | 66
58(1) | (2) | 58(2)
58(1) | 57 | 57
58(2) | (1) | 58(1)
60(1)(a) | 57 | 57
60(4) | (3)(a) | 60(3)(a)
60(5) | 48(1) | 48(1)
61(1) | 62 | 62
61(1) | 63 | 63
62(2) | (1)(e) | 62(1)(e)
64(b) | 61 | 61
65(1) | 61 | 61
65(2) | (1) | 65(1)
65(2) | 48(1) | 48(1)
66(3)(c) | (b) | 66(3)(b)
66(5) | (4) | 66(4)
66(6) | (5) | 66(5)
67(3)(c) | (b) | 67(3)(b)
67(4)(b)(ii) | (i) | 67(4)(b)(i)
67(5) | (4) | 67(4)
67(6) | (4)(b) | 67(4)(b)
70(2) | (1)(a) | 70(1)(a)
70(2) | (b) | 70(1)(b)
73(3) | (2)(a) | 73(2)(a)
73(3) | (b) | 73(2)(b)
74(2)(b) | (a) | 74(2)(a)
74(2)(d) | (c) | 74(2)(c)
74(2)(e) | (c) | 74(2)(c)
74(2)(f) | (c) | 74(2)(c)
74(3) | (1) | 74(1)
74(3) | (2) | 74(2)
74(4)(b) | (2) | 74(2)
74(4)(e) | 2 | Sch3:Part2
74(4)(e) | Third | Sch3
74(5) | (4) | 74(4)
74(5)(b) | (a) | 74(5)(a)
74(6) | (1) | 74(1)
74(6) | (2) | 74(2)
74(6) | (4) | 74(4)
74(6) | (5) | 74(5)
74A(1) | 1 | Sch3:Part1
74A(1) | Third | Sch3
74A(1) | 2 | Sch3:Part2
74A(1) | Third | Sch3
74A(2) | (1) | 74A(1)
74A(2) | 2 | Sch3:Part2
74A(2) | Third | Sch3
74A(3) | (1) | 74A(1)
74A(4) | (1) | 74A(1)
74A(4) | (2) | 74A(2)
74A(4) | (3) | 74A(3)
75(1) | 2 | Sch3:Part2
75(1) | Third | Sch3
75(2) | 3 | Sch3:Part3
75(2) | Third | Sch3
75(3) | 4 | Sch3:Part4
75(3) | Third | Sch3
75(4) | (1) | 75(1)
75(4) | (2) | 75(2)
75(4) | (3) | 75(3)
76(1) | Third | Sch3
76(2) | (1) | 76(1)
76(3) | (1) | 76(1)
76(4) | (1) | 76(1)
76(4) | (2) | 76(2)
76(4) | (3) | 76(3)
76(5) | 23 | 23
78(2) | (3) | 78(3)
80(2) | (1) | 80(1)
82(1) | First | Sch1
82(1) | Second | Sch2
82(1) | Third | Sch3
82(2) | (1) | 82(1)
82(3) | (1) | 82(1)
84(3)(a) | (b) | 84(3)(b)
84(3)(b) | 55 | 55
84(3)(c) | (b) | 84(3)(b)
84(3)(c) | 55 | 55
84(3)(c)(ii)(A)(AB) | (AA) | 84(3)(c)(ii)(A)(AA)
84(3)(c)(ii)(B)(BB) | (C) | 84(3)(c)(ii)(C)
84(3)(c)(ii)(C) | (B) | 84(3)(c)(ii)(B)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Precious Stones and Precious Metals (Prevention of Money Laundering and Terrorism Financing) Act 2019. -/
noncomputable def toPreciousStonesAndPreciousMetalsPreventionOfMoneyLaunderingAndTerrorismFinancingAct : Tree Ref := refs% "
Sch3:1(1)(c) | 2 | 2"

theorem toPreciousStonesAndPreciousMetalsPreventionOfMoneyLaunderingAndTerrorismFinancingAct_checked : Checked provisions PreciousStonesAndPreciousMetalsPreventionOfMoneyLaunderingAndTerrorismFinancingAct.provisions toPreciousStonesAndPreciousMetalsPreventionOfMoneyLaunderingAndTerrorismFinancingAct .nil :=
  checked PreciousStonesAndPreciousMetalsPreventionOfMoneyLaunderingAndTerrorismFinancingAct.sorted (by decide +kernel)

/-- To Corruption, Drug Trafficking and Other Serious Crimes (Confiscation of Benefits) Act 1992. -/
noncomputable def toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct : Tree Ref := refs% "
Sch3:2(4)(c) | 45(1) | 45(1)
Sch3:14(1) | 45(1) | 45(1)
Sch3:14(1)(f) | 45(1) | 45(1)
2(2)(a)(iii) | 50 | 50
2(2)(a)(iii) | 57 | 57
2(2)(b)(iii) | 50 | 50
2(2)(b)(iii) | 57 | 57"

theorem toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct_checked : Checked provisions CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.provisions toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct .nil :=
  checked CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.sorted (by decide +kernel)

/-- To Terrorism (Suppression of Financing) Act 2002. -/
noncomputable def toTerrorismSuppressionOfFinancingAct : Tree Ref := refs% "
Sch3:2(4)(c) | 3 | Part3
Sch3:14(1) | 3 | Part3
Sch3:14(1)(f) | 3 | Part3
Sch3:18(1) | First | Sch1"

theorem toTerrorismSuppressionOfFinancingAct_checked : Checked provisions TerrorismSuppressionOfFinancingAct.provisions toTerrorismSuppressionOfFinancingAct .nil :=
  checked TerrorismSuppressionOfFinancingAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
2(1)(b)(vii) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Monetary Authority of Singapore Act 1970. -/
noncomputable def toMonetaryAuthorityOfSingaporeAct : Tree Ref := refs% "
2(1)(b)(vii) | 3 | 3"

theorem toMonetaryAuthorityOfSingaporeAct_checked : Checked provisions MonetaryAuthorityOfSingaporeAct.provisions toMonetaryAuthorityOfSingaporeAct .nil :=
  checked MonetaryAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2(1)(b)(vii) | 81 | 81"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
29(1)(d) | 71 | 71
29(1)(f) | 94(5)(a) | 94(5)(a)"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Banking Act 1970. -/
noncomputable def toBankingAct : Tree Ref := refs% "
30(2) | 40A | 40A"

theorem toBankingAct_checked : Checked provisions BankingAct.provisions toBankingAct .nil :=
  checked BankingAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
32(1) | 370 | 370
32(1) | 371 | 371
32(1) | 372 | 372"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
66(8) | 199 | 199
66(8) | 200 | 200
67(7) | 199 | 199
67(7) | 200 | 200"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
6(4) | 8(5) | earlierLaw
84(3)(a) | 17 | earlierLaw
84(3)(a) | 19 | earlierLaw
84(3)(b) | 17 | earlierLaw
84(3)(c) | 17 | earlierLaw
84(3)(c) | 19 | earlierLaw
84(3)(c)(i) | 18 | earlierLaw
84(3)(c)(ii)(A)(AA) | 20 | earlierLaw
84(3)(c)(ii)(B)(BA) | 23 | earlierLaw
84(3)(c)(ii)(B)(BA) | 24(1) | earlierLaw
84(3)(c)(ii)(B)(BA) | (2) | earlierLaw
84(3)(c)(ii)(B)(BA) | (3) | earlierLaw
84(3)(c)(ii)(B)(BA) | (5) | earlierLaw
84(3)(c)(ii)(B)(BA) | (6) | earlierLaw
84(3)(c)(ii)(C) | 24(2) | earlierLaw"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨836, 304, 0, 15, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPreciousStonesAndPreciousMetalsPreventionOfMoneyLaunderingAndTerrorismFinancingAct.size + toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.size + toTerrorismSuppressionOfFinancingAct.size + toLimitedLiabilityPartnershipsAct.size + toMonetaryAuthorityOfSingaporeAct.size + toCompaniesAct.size + toInsolvencyRestructuringAndDissolutionAct.size + toBankingAct.size + toCriminalProcedureCode.size + toPenalCode.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPreciousStonesAndPreciousMetalsPreventionOfMoneyLaunderingAndTerrorismFinancingAct_checked
#print axioms toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct_checked
#print axioms toTerrorismSuppressionOfFinancingAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toMonetaryAuthorityOfSingaporeAct_checked
#print axioms toCompaniesAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toBankingAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toPenalCode_checked

end Law.PawnbrokersAct
