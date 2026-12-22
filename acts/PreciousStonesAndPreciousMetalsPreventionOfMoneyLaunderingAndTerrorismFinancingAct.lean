import Law
import Tables.PreciousStonesAndPreciousMetalsPreventionOfMoneyLaunderingAndTerrorismFinancingAct
import Tables.CompaniesAct
import Tables.MonetaryAuthorityOfSingaporeAct
import Tables.CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct
import Tables.PawnbrokersAct
import Tables.HirePurchaseAct
import Tables.TerrorismSuppressionOfFinancingAct
import Tables.CriminalProcedureCode
import Tables.PenalCode
import Tables.LimitedLiabilityPartnershipsAct
/-! Precious Stones and Precious Metals (Prevention of Money Laundering and Terrorism Financing) Act 2019. 2020 Revised Edition. 128 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PreciousStonesAndPreciousMetalsPreventionOfMoneyLaunderingAndTerrorismFinancingAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
Sch | 37(1) | 37(1)
2(b) | 4(1) | 4(1)
2(b) | 4(2) | 4(2)
2(b) | 17 | 17
2(b) | 4(1) | 4(1)
2(a) | 2 | Part2
2(a) | 3 | Part3
2(a) | 5 | Part5
2(f) | 1 | Sch:Part1
2(f) | the Schedule | Sch
2(b) | 2 | Sch:Part2
2(b) | the Schedule | Sch
2(b) | 7 | 7
2(b) | 4(1) | 4(1)
2(b) | 7 | 7
5 | 4(2) | 4(2)
6(2) | (1) | 6(1)
8(3) | (2) | 8(2)
10(1)(e) | 8(1)(d) | 8(1)(d)
10(2) | (1) | 10(1)
10(3) | 13 | 13
11(1) | 10 | 10
11(1)(a) | 10 | 10
11(2)(a) | (1) | 11(1)
11(2)(b) | (1)(c) | 11(1)(c)
11(4) | (3) | 11(3)
11(4) | 13 | 13
12(1) | 11(3) | 11(3)
12(2) | 10 | 10
12(2) | (1) | 12(1)
13(1)(c) | 10 | 10
13(3) | (1) | 13(1)
13(4) | (3) | 13(3)
16(1) | (3) | 16(3)
16(1) | (4) | 16(4)
16(4) | (3) | 16(3)
16(5)(d) | (c) | 16(5)(c)
16(6) | (1) | 16(1)
16(6) | (3) | 16(3)
16(6) | (5) | 16(5)
17(2) | (1) | 17(1)
17(3) | (1) | 17(1)
17(4) | (1) | 17(1)
17(4) | (2) | 17(2)
17(4) | (3) | 17(3)
18(1)(a) | 16 | 16
18(1)(b) | 16 | 16
18(1)(c) | (b) | 18(1)(b)
18(2) | (1) | 18(1)
18(3) | (1) | 18(1)
18(4) | (1) | 18(1)
18(5) | (1) | 18(1)
18(5) | (3) | 18(3)
18(5) | (4) | 18(4)
19(2) | (1) | 19(1)
19(3) | (1) | 19(1)
20(2) | (1) | 20(1)
21(2) | (1) | 21(1)
21(3) | (2) | 21(2)
22(1) | (2) | 22(2)
22(2)(c) | (1)(a) | 22(1)(a)
22(2)(c) | (1)(b) | 22(1)(b)
22(3) | (1) | 22(1)
22(4) | (1) | 22(1)
23(1)(a) | 3 | Part3
23(1)(b) | 22 | 22
23(2)(c) | (1) | 23(1)
23(2)(d) | (1) | 23(1)
23(2)(e) | (c) | 23(2)(c)
23(2)(e) | (d) | 23(2)(d)
23(4) | (2) | 23(2)
24(1) | 23 | 23
24(1)(d) | (c) | 24(1)(c)
24(4) | (1)(a) | 24(1)(a)
25(2) | (1) | 25(1)
25(3) | (1) | 25(1)
25(4) | (1) | 25(1)
25(6) | (1) | 25(1)
26 | 25 | 25
27 | 3 | Part3
27 | 4 | Part4
28(a) | 23 | 23
28(b) | 24 | 24
28(c)(i) | 23 | 23
28(c)(i) | 24 | 24
28(c)(ii) | 23 | 23
28(c)(ii) | 24 | 24
28(d) | 25(6) | 25(6)
32(3) | (2) | 32(2)
32(5) | (2) | 32(2)
33(3) | (2) | 33(2)
33(5) | (2) | 33(2)
35(3) | (1) | 35(1)
35(4) | (3) | 35(3)
36(a)(iii) | 22 | 22
37(1) | the Schedule | Sch
37(2) | (1) | 37(1)
37(3) | (1) | 37(1)
39(2) | (1) | 39(1)
39(2)(c)(iii) | 19(1) | 19(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2(b) | 4(1) | 4(1)
2(e) | 81 | 81"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Monetary Authority of Singapore Act 1970. -/
noncomputable def toMonetaryAuthorityOfSingaporeAct : Tree Ref := refs% "
2(b) | 27A(6) | 27A(6)
2(b) | 27A(7) | 27A(7)"

theorem toMonetaryAuthorityOfSingaporeAct_checked : Checked provisions MonetaryAuthorityOfSingaporeAct.provisions toMonetaryAuthorityOfSingaporeAct .nil :=
  checked MonetaryAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Corruption, Drug Trafficking and Other Serious Crimes (Confiscation of Benefits) Act 1992. -/
noncomputable def toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct : Tree Ref := refs% "
2(b) | 50 | 50
2(b) | 57 | 57
2(e) | 2(1) | 2(1)
16(5)(c) | 45 | 45
21(1)(a) | 45(1) | 45(1)"

theorem toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct_checked : Checked provisions CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.provisions toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct .nil :=
  checked CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.sorted (by decide +kernel)

/-- To Pawnbrokers Act 2015. -/
noncomputable def toPawnbrokersAct : Tree Ref := refs% "
2(f) | 3 | 3"

theorem toPawnbrokersAct_checked : Checked provisions PawnbrokersAct.provisions toPawnbrokersAct .nil :=
  checked PawnbrokersAct.sorted (by decide +kernel)

/-- To Hire-Purchase Act 1969. -/
noncomputable def toHirePurchaseAct : Tree Ref := refs% "
2(e) | 2(1) | 2(1)"

theorem toHirePurchaseAct_checked : Checked provisions HirePurchaseAct.provisions toHirePurchaseAct .nil :=
  checked HirePurchaseAct.sorted (by decide +kernel)

/-- To Terrorism (Suppression of Financing) Act 2002. -/
noncomputable def toTerrorismSuppressionOfFinancingAct : Tree Ref := refs% "
16(5)(c) | 8 | 8
16(5)(c) | 10 | 10
21(1)(b) | 8 | 8
21(1)(b) | 10 | 10"

theorem toTerrorismSuppressionOfFinancingAct_checked : Checked provisions TerrorismSuppressionOfFinancingAct.provisions toTerrorismSuppressionOfFinancingAct .nil :=
  checked TerrorismSuppressionOfFinancingAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
26 | 370 | 370
26 | 371 | 371
26 | 372 | 372"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
32(4)(a) | 5 | Chap5
32(4)(a) | 5A | Chap5A
33(4)(a) | 5 | Chap5
33(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
32(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
40 | 48I | earlierVersion
40 | 48J | earlierVersion
40 | 48K | earlierVersion
40 | Regulations 2014 | subsidiary"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨343, 124, 0, 4, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCompaniesAct.size + toMonetaryAuthorityOfSingaporeAct.size + toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.size + toPawnbrokersAct.size + toHirePurchaseAct.size + toTerrorismSuppressionOfFinancingAct.size + toCriminalProcedureCode.size + toPenalCode.size + toLimitedLiabilityPartnershipsAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCompaniesAct_checked
#print axioms toMonetaryAuthorityOfSingaporeAct_checked
#print axioms toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct_checked
#print axioms toPawnbrokersAct_checked
#print axioms toHirePurchaseAct_checked
#print axioms toTerrorismSuppressionOfFinancingAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toPenalCode_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.PreciousStonesAndPreciousMetalsPreventionOfMoneyLaunderingAndTerrorismFinancingAct
