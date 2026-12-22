import Law
import Tables.ConsumerProtectionFairTradingAct
import Tables.LimitationAct
import Tables.CompetitionAct
import Tables.RoadTrafficAct
import Tables.StateCourtsAct
import Tables.PropertyTaxAct
import Tables.SmallClaimsTribunalsAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.CompaniesAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.UnfairContractTermsAct
import Tables.SaleOfGoodsAct
import Tables.SupplyOfGoodsAct
import Tables.HirePurchaseAct
import Tables.PoliceForceAct
import Tables.PenalCode
import Tables.FinancialProcedureAct
import Tables.EvidenceAct
/-! Consumer Protection (Fair Trading) Act 2003. 2020 Revised Edition. 345 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ConsumerProtectionFairTradingAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2(1) | 2(1)
Sch1 | 42 | 42
Sch2 | 4(d) | 4(d)
Sch2 | 42 | 42
Sch2:26 | 25 | Sch2:25
Sch2:26 | 1 | Sch2:Part1
Sch2:26 | 26 | Sch2:26
Sch2:26 | 1 | Sch2:Part1
Sch2:26 | 1 | Sch2:Part1
Sch4 | 12(9) | 12(9)
Sch4 | 42 | 42
Sch4:1 | 6 | 6
Sch4:1 | 6 | 6
Sch4:2 | 8(6) | 8(6)
Sch4:2 | 8(6) | 8(6)
Sch4:3 | 11 | 11
Sch4:3 | 11 | 11
Sch5 | 9(15) | 9(15)
Sch5 | 42 | 42
2(1)(b) | First | Sch1
2(1)(d) | 8(10) | 8(10)
2(1)(d) | 7(11) | 7(11)
2(1)(d) | 43(2)(k) | 43(2)(k)
2(1)(d) | 4 | 4
2(2) | (1) | 2(1)
2(3) | (1) | 2(1)
4(d) | (a) | 4(a)
4(d) | (b) | 4(b)
4(d) | (c) | 4(c)
4(d) | Second | Sch2
6(2) | (1) | 6(1)
6(3) | (2)(a) | 6(2)(a)
6(4) | (2)(b) | 6(2)(b)
6(4)(b) | (a) | 6(4)(a)
6(5) | (1) | 6(1)
6(7) | (1) | 6(1)
6(7) | 9 | 9
6(8) | (7) | 6(7)
6(8) | 9 | 9
6(8) | (1) | 6(1)
7(1)(a) | 6(1) | 6(1)
7(1)(b) | 8(6) | 8(6)
7(1)(b) | (7) | 8(7)
7(1)(b) | (8) | 8(8)
7(1)(c) | 11 | 11
7(1)(d) | 43(2)(j) | 43(2)(j)
7(2) | (1) | 7(1)
7(3) | (1) | 7(1)
7(4) | 6(1) | 6(1)
7(6) | 6(1) | 6(1)
7(7) | (5) | 7(5)
7(7) | (6) | 7(6)
7(7) | 6(1) | 6(1)
7(8) | (7) | 7(7)
7(9) | (7) | 7(7)
7(9) | (8) | 7(8)
7(9) | 39 | 39
7(10) | 6(1) | 6(1)
7(11) | (10)(b) | 7(10)(b)
8(3) | (5) | 8(5)
8(4) | (5) | 8(5)
8(4)(b) | (3) | 8(3)
8(5) | (3)(a) | 8(3)(a)
8(6) | (3)(a) | 8(3)(a)
8(7) | (3)(b) | 8(3)(b)
8(8) | (3)(c) | 8(3)(c)
8(9) | (6) | 8(6)
8(9) | (7) | 8(7)
9(1)(c) | (a) | 9(1)(a)
9(1)(c) | (b) | 9(1)(b)
9(1)(c) | (4) | 9(4)
9(2) | (1) | 9(1)
9(3) | (1) | 9(1)
9(4) | (1)(c) | 9(1)(c)
9(4)(b)(ii) | (i) | 9(4)(b)(i)
9(4)(g)(i) | (1) | 9(1)
9(4)(g)(ii) | (3) | 9(3)
9(4)(g)(iii) | (1) | 9(1)
9(5) | (4)(a) | 9(4)(a)
9(5) | (g)(ii) | 9(4)(g)(ii)
9(5) | (iii) | 9(4)(g)(iii)
9(6) | (4)(a) | 9(4)(a)
9(6) | (b) | 9(4)(b)
9(6) | (c) | 9(4)(c)
9(6) | (d) | 9(4)(d)
9(7) | (8) | 9(8)
9(7) | (9) | 9(9)
9(7) | (10) | 9(10)
9(7) | (11) | 9(11)
9(7) | (4) | 9(4)
9(8) | (4)(a) | 9(4)(a)
9(8) | (b) | 9(4)(b)
9(8) | (c) | 9(4)(c)
9(8) | (1) | 9(1)
9(8) | (10) | 9(10)
9(9) | (4)(e) | 9(4)(e)
9(9) | (1) | 9(1)
9(9) | (10) | 9(10)
9(10) | (8) | 9(8)
9(10) | (9) | 9(9)
9(10) | (4) | 9(4)
9(11) | (7) | 9(7)
9(11) | (10) | 9(10)
9(11) | (1) | 9(1)
9(11) | (8) | 9(8)
9(12) | (8) | 9(8)
9(12) | (4)(b) | 9(4)(b)
9(12) | 43(2)(m) | 43(2)(m)
9(13) | (8) | 9(8)
9(13) | (9) | 9(9)
9(13) | (12) | 9(12)
9(15) | 10 | 10
9(15) | Fifth | Sch5
10(2) | (1)(a) | 10(1)(a)
10(3) | (1)(b) | 10(1)(b)
10(4) | (1) | 10(1)
10(5) | (4) | 10(4)
10(6) | (1) | 10(1)
10(6)(b)(ii) | (4) | 10(4)
10(6)(b)(iii) | (1) | 10(1)
10(7) | (6)(b)(ii) | 10(6)(b)(ii)
10(7) | (iii) | 10(6)(b)(iii)
10(8) | (9) | 10(9)
10(8) | (6)(c) | 10(6)(c)
10(9) | (6)(c) | 10(6)(c)
10(9) | (6)(c) | 10(6)(c)
10(10) | (8) | 10(8)
10(10) | (9) | 10(9)
10(10) | (1) | 10(1)
10(11) | (9) | 10(9)
12(1) | 6 | 6
12(1)(b)(i) | 4(a) | 4(a)
12(1)(b)(i) | (b) | 4(b)
12(1)(b)(ii) | 4(c) | 4(c)
12(2) | 8(6) | 8(6)
12(2) | (7) | 8(7)
12(2) | (8) | 8(8)
12(3) | 9 | 9
12(3)(b) | (1)(b) | 12(1)(b)
12(4) | 10 | 10
12(5) | 11 | 11
12(6) | (1)(b) | 12(1)(b)
12(7) | (1)(b) | 12(1)(b)
12(8) | (7) | 12(7)
12(9) | Fourth | Sch4
13(1)(b) | (4) | 13(4)
13(5)(a) | 2(1) | 2(1)
13(5)(b) | 2(2) | 2(2)
13(5)(c) | 4 | Part4
14(2)(a) | 15 | 15
14(2)(b) | 16 | 16
14(3) | (1)(b) | 14(1)(b)
14(4) | (3) | 14(3)
15(1) | 14 | 14
15(3)(c) | (a) | 15(3)(a)
15(3)(c) | (b) | 16(1)(b)
15(3)(c) | 16(1) | 16(1)
16(1) | 14 | 14
16(1)(b) | (2) | 16(2)
16(2)(a) | 15(3) | 15(3)
16(2)(b) | 15(2)(a) | 15(2)(a)
17(1) | (2) | 17(2)
18(2) | 15 | 15
18(3) | (4) | 18(4)
18(3)(a) | 15 | 15
18(3)(a) | 16 | 16
18(3)(a) | 16 | 16
18(3)(b) | 15 | 15
18(3)(b) | 16 | 16
18(4)(b) | 16 | 16
19(4) | (3) | 19(3)
20(1) | 19(1)(a) | 19(1)(a)
20(1) | 19(1)(b) | 19(1)(b)
20(1) | 19(1) | 19(1)
20(2) | (1) | 20(1)
20(2)(b) | 27 | 27
20(2)(b) | 28 | 28
20(2)(b) | 29 | 29
20(2)(b) | 30 | 30
20(4)(b) | (a)(ii) | 20(4)(a)(ii)
20(5) | (1) | 20(1)
21(1) | 19(1) | 19(1)
21(2)(c) | 27 | 27
21(2)(c) | 28 | 28
21(2)(c) | 29 | 29
21(2)(c) | 30 | 30
21(3) | (2) | 21(2)
21(4) | (3) | 21(3)
21(4) | (1) | 21(1)
21(4)(b) | (2)(b) | 21(2)(b)
21(4)(b) | (c) | 21(2)(c)
22(1) | (3) | 22(3)
22(1) | (2) | 22(2)
22(2)(a) | 20 | 20
22(2)(a) | 21(5)(e) | 21(5)(e)
22(2)(b)(i) | 20 | 20
22(2)(c)(i) | 21 | 21
22(2)(c)(ii) | 21(2) | 21(2)
22(2)(d) | 21 | 21
22(3) | (2)(a) | 22(2)(a)
22(3) | (b) | 22(2)(b)
22(3) | (c) | 22(2)(c)
22(3) | (d) | 22(2)(d)
22(3)(h) | (g)(i) | 22(3)(g)(i)
22(4) | (2)(b) | 22(2)(b)
22(4) | (c) | 22(2)(c)
22(5) | (3)(k) | 22(3)(k)
22(6)(b) | 27 | 27
22(6)(b) | 28 | 28
22(6)(b) | 29 | 29
22(6)(b) | 30 | 30
22(11) | (1) | 22(1)
22(11) | (1) | 22(1)
23(1) | (2) | 23(2)
23(1)(a) | 21 | 21
23(1)(a) | 21(5) | 21(5)
23(1)(b) | 21 | 21
23(1)(b) | 21(5) | 21(5)
23(1)(c) | 22 | 22
23(1)(c) | 22(3) | 22(3)
23(1)(c) | (4) | 22(4)
23(1)(d) | 22 | 22
23(1)(d) | 22(3) | 22(3)
23(1)(d) | (4) | 22(4)
23(2) | (1) | 23(1)
23(2)(d) | 9 | 9
23(2)(d) | 10 | 10
25(1) | 19(1) | 19(1)
25(1)(a)(i) | 9 | 9
25(1)(a)(i) | 10 | 10
25(1)(a)(ii) | 9 | 9
25(1)(a)(ii) | 10 | 10
25(2) | (1)(b) | 25(1)(b)
26(1) | 21 | 21
26(1) | 22 | 22
26(2) | (1) | 26(1)
26(2) | 21 | 21
26(2) | 22 | 22
26(2)(a) | 3B | Part3B
26(4) | (3) | 26(3)
27(1) | 20 | 20
27(1) | 21 | 21
27(1) | 22 | 22
27(1) | 24 | 24
27(1) | 25 | 25
27(2) | (1) | 27(1)
27(3) | (1) | 27(1)
27(4) | 20 | 20
27(4) | 21 | 21
27(4) | 22 | 22
27(4) | 24 | 24
27(4) | 25 | 25
28 | 20 | 20
28 | 21 | 21
28 | 22 | 22
28 | 24 | 24
29(1) | 21 | 21
29(1) | 22 | 22
29(1) | 19(1) | 19(1)
29(2)(a) | 21 | 21
29(2)(a) | 22 | 22
29(3) | (1) | 29(1)
29(3) | (2) | 29(2)
30(b) | 21 | 21
30(b) | 22 | 22
32(3) | (2) | 32(2)
32(5) | (2) | 32(2)
33(3) | (2) | 33(2)
33(5) | (2) | 33(2)
35(3) | (1) | 35(1)
35(3) | (2) | 35(2)
37(1) | (2) | 37(2)
37(2) | (1) | 37(1)
37(2) | 11 | 11
37(2) | 43 | 43
39(2) | (1) | 39(1)
41(2) | (1) | 41(1)
43(2) | (1) | 43(1)
43(2)(j) | 7(1)(d) | 7(1)(d)
43(2)(k) | 7(11) | 7(11)
43(2)(l) | 6(2) | 6(2)
43(2)(l) | 6(1) | 6(1)
43(2)(m)(i) | 9(12) | 9(12)
43(2)(m)(ii) | 9(12) | 9(12)
43(2)(m)(iii) | 9(12) | 9(12)
43(2)(n) | 34 | 34
44(1) | 9 | 9
44(1) | 10 | 10
44(2) | 9 | 9
44(2) | 10 | 10
44(3) | 3A | Part3A"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Limitation Act 1959. -/
noncomputable def toLimitationAct : Tree Ref := refs% "
Sch4:1 | (1) | 24(1)
Sch4:1 | 24 | 24
Sch4:2 | (1) | 24(1)
Sch4:2 | 24 | 24
Sch4:3 | (1) | 24(1)
Sch4:3 | 24 | 24
Sch4:4 | 24A | 24A
Sch4:4 | 24B | 24B
Sch4:4 | 24C | 24C
12(9) | 2 | Part2"

theorem toLimitationAct_checked : Checked provisions LimitationAct.provisions toLimitationAct .nil :=
  checked LimitationAct.sorted (by decide +kernel)

/-- To Competition Act 2004. -/
noncomputable def toCompetitionAct : Tree Ref := refs% "
2(1) | 3 | 3"

theorem toCompetitionAct_checked : Checked provisions CompetitionAct.provisions toCompetitionAct .nil :=
  checked CompetitionAct.sorted (by decide +kernel)

/-- To Road Traffic Act 1961. -/
noncomputable def toRoadTrafficAct : Tree Ref := refs% "
2(1)(c) | 2 | 2"

theorem toRoadTrafficAct_checked : Checked provisions RoadTrafficAct.provisions toRoadTrafficAct .nil :=
  checked RoadTrafficAct.sorted (by decide +kernel)

/-- To State Courts Act 1970. -/
noncomputable def toStateCourtsAct : Tree Ref := refs% "
2(1)(d) | 4 | 4"

theorem toStateCourtsAct_checked : Checked provisions StateCourtsAct.provisions toStateCourtsAct .nil :=
  checked StateCourtsAct.sorted (by decide +kernel)

/-- To Property Tax Act 1960. -/
noncomputable def toPropertyTaxAct : Tree Ref := refs% "
6(4)(a) | 10 | 10"

theorem toPropertyTaxAct_checked : Checked provisions PropertyTaxAct.provisions toPropertyTaxAct .nil :=
  checked PropertyTaxAct.sorted (by decide +kernel)

/-- To Small Claims Tribunals Act 1984. -/
noncomputable def toSmallClaimsTribunalsAct : Tree Ref := refs% "
7(1) | 5(1)(a) | 5(1)(a)
7(2) | 1(a) | Sch:1(a)
7(2) | (c) | Sch:1(c)
7(2) | the Schedule | Sch
7(3) | (1)(b) | 5(1)(b)
7(3) | (2) | 5(2)
7(3) | (5) | 5(5)
7(3) | 5 | 5
18(7) | 5 | 5"

theorem toSmallClaimsTribunalsAct_checked : Checked provisions SmallClaimsTribunalsAct.provisions toSmallClaimsTribunalsAct .nil :=
  checked SmallClaimsTribunalsAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
9(4)(d)(iii) | 26 | 26
9(4)(d)(iii) | 27 | 27
32(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
9(4)(d)(iv) | 7 | Part7"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
9(4)(d)(v) | 71 | 71
9(4)(d)(vi) | 6 | Part6
9(4)(d)(vii) | 7 | Part7
9(4)(d)(viii) | 8 | Part8"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Unfair Contract Terms Act 1977. -/
noncomputable def toUnfairContractTermsAct : Tree Ref := refs% "
13(2) | 1 | Part1"

theorem toUnfairContractTermsAct_checked : Checked provisions UnfairContractTermsAct.provisions toUnfairContractTermsAct .nil :=
  checked UnfairContractTermsAct.sorted (by decide +kernel)

/-- To Sale of Goods Act 1979. -/
noncomputable def toSaleOfGoodsAct : Tree Ref := refs% "
13(4)(a) | 13 | 13
13(4)(a) | 14 | 14
13(4)(a) | 15 | 15"

theorem toSaleOfGoodsAct_checked : Checked provisions SaleOfGoodsAct.provisions toSaleOfGoodsAct .nil :=
  checked SaleOfGoodsAct.sorted (by decide +kernel)

/-- To Supply of Goods Act 1982. -/
noncomputable def toSupplyOfGoodsAct : Tree Ref := refs% "
13(4)(b) | 3 | 3
13(4)(b) | 4 | 4
13(4)(b) | 5 | 5"

theorem toSupplyOfGoodsAct_checked : Checked provisions SupplyOfGoodsAct.provisions toSupplyOfGoodsAct .nil :=
  checked SupplyOfGoodsAct.sorted (by decide +kernel)

/-- To Hire-Purchase Act 1969. -/
noncomputable def toHirePurchaseAct : Tree Ref := refs% "
13(4)(c) | 6A | 6A
13(4)(c) | 6B | 6B
13(4)(c) | 6C | 6C"

theorem toHirePurchaseAct_checked : Checked provisions HirePurchaseAct.provisions toHirePurchaseAct .nil :=
  checked HirePurchaseAct.sorted (by decide +kernel)

/-- To Police Force Act 2004. -/
noncomputable def toPoliceForceAct : Tree Ref := refs% "
19(5) | 9 | Part9"

theorem toPoliceForceAct_checked : Checked provisions PoliceForceAct.provisions toPoliceForceAct .nil :=
  checked PoliceForceAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
32(4)(a) | 5 | Chap5
32(4)(a) | 5A | Chap5A
33(4)(a) | 5 | Chap5
33(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
34(4) | 20 | 20"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

/-- To Evidence Act 1893. -/
noncomputable def toEvidenceAct : Tree Ref := refs% "
39(1) | 93 | 93
39(1) | 94 | 94"

theorem toEvidenceAct_checked : Checked provisions EvidenceAct.provisions toEvidenceAct .nil :=
  checked EvidenceAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
44(4) | 3 | notHeld"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
Sch2:26 | 1(a) | quotedText
Sch2:26 | 1(b) | quotedText
Sch2:26 | 27 | quotedText
Sch2:26 | (1)(b) | quotedText"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨578, 340, 0, 1, 4⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toLimitationAct.size + toCompetitionAct.size + toRoadTrafficAct.size + toStateCourtsAct.size + toPropertyTaxAct.size + toSmallClaimsTribunalsAct.size + toLimitedLiabilityPartnershipsAct.size + toCompaniesAct.size + toInsolvencyRestructuringAndDissolutionAct.size + toUnfairContractTermsAct.size + toSaleOfGoodsAct.size + toSupplyOfGoodsAct.size + toHirePurchaseAct.size + toPoliceForceAct.size + toPenalCode.size + toFinancialProcedureAct.size + toEvidenceAct.size, 0, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toLimitationAct_checked
#print axioms toCompetitionAct_checked
#print axioms toRoadTrafficAct_checked
#print axioms toStateCourtsAct_checked
#print axioms toPropertyTaxAct_checked
#print axioms toSmallClaimsTribunalsAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toCompaniesAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toUnfairContractTermsAct_checked
#print axioms toSaleOfGoodsAct_checked
#print axioms toSupplyOfGoodsAct_checked
#print axioms toHirePurchaseAct_checked
#print axioms toPoliceForceAct_checked
#print axioms toPenalCode_checked
#print axioms toFinancialProcedureAct_checked
#print axioms toEvidenceAct_checked

end Law.ConsumerProtectionFairTradingAct
