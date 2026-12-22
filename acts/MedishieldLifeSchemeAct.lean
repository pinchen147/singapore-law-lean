import Law
import Tables.MedishieldLifeSchemeAct
import Tables.CentralProvidentFundAct
import Tables.InlandRevenueAuthorityOfSingaporeAct
import Tables.IncomeTaxAct
import Tables.GoodsAndServicesTaxAct
import Tables.InterpretationAct
import Tables.ConveyancingAndLawOfPropertyAct
import Tables.InsuranceAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.NationalRegistrationAct
/-! Medishield Life Scheme Act 2015. 2020 Revised Edition. 212 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MedishieldLifeSchemeAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1) | 3 | 3
2(1) | 3 | 3
2(1)(a) | 27 | 27
2(1)(a) | 27(1) | 27(1)
2(1)(a) | 27(1)(a) | 27(1)(a)
2(1)(a) | (b) | 27(1)(b)
2(1)(b) | 28 | 28
2(1)(b) | 28(1) | 28(1)
2(1)(b) | 8 | 8
2(1)(b) | 7 | 7
2(1)(b) | 5 | Part5
2(1)(b) | 20(1) | 20(1)
2(1)(b) | 20(2) | 20(2)
2(1)(e) | 11(1)(a) | 11(1)(a)
2(1)(e) | 17 | 17
2(1)(e) | 5 | Part5
2(1)(b) | 18(1) | 18(1)
2(1)(b) | 3 | 3
4(2) | 11(1)(a) | 11(1)(a)
4(2) | 17 | 17
4(2)(a) | (1)(c)(i) | 4(1)(c)(i)
4(2)(a) | (ii) | 4(1)(c)(ii)
4(3) | (1) | 4(1)
5(3)(b) | (a) | 5(3)(a)
5(4) | (3) | 5(3)
5(4) | (3)(a) | 5(3)(a)
5(5)(a) | (3) | 5(3)
5(5)(b) | (3) | 5(3)
6(1)(a) | 4(1)(c)(i) | 4(1)(c)(i)
6(1)(a) | (ii) | 4(1)(c)(ii)
6(1)(b) | 4(2)(b) | 4(2)(b)
6(3) | (1) | 6(1)
6(4) | 4(2) | 4(2)
6(4) | 7(2) | 7(2)
6(4) | 32(2) | 32(2)
6(4) | 34(2)(e) | 34(2)(e)
6(4) | 3 | Part3
7(2)(a) | 11(1)(a) | 11(1)(a)
7(2)(a) | 15(3) | 15(3)
7(2)(a) | 17 | 17
7(2)(e) | (5) | 7(5)
7(2)(f) | 24 | 24
9(1) | 8(4) | 8(4)
9(5) | 5 | Part5
11(1)(a) | 17 | 17
11(1)(b) | 12 | 12
11(1)(b) | 16 | 16
11(2)(a) | (1)(a) | 11(1)(a)
11(2)(a) | 17 | 17
11(2)(b) | 12 | 12
11(2)(b) | 13 | 13
11(2)(b) | 14 | 14
11(2)(b) | 15 | 15
11(2)(b) | 16 | 16
11(3)(b) | (1)(a) | 11(1)(a)
11(3)(b) | 17 | 17
12(2) | (1) | 12(1)
12(3) | (2)(a) | 12(2)(a)
12(4) | (1) | 12(1)
12(6) | (4) | 12(4)
12(6) | (5) | 12(5)
12(7) | (2) | 12(2)
12(7) | 15 | 15
12(10) | 13 | 13
13(1) | 12(2) | 12(2)
13(2)(a) | 12(2) | 12(2)
13(2)(a) | 12(1) | 12(1)
13(2)(b) | (3) | 13(3)
13(2)(c) | (6) | 13(6)
13(2)(c) | (7) | 13(7)
13(2)(c) | 12(2) | 12(2)
13(3) | 12(2) | 12(2)
13(4) | (3) | 13(3)
13(4) | (2)(a) | 13(2)(a)
13(5) | (4) | 13(4)
13(5)(b) | (2)(b) | 13(2)(b)
13(5)(b) | (6) | 13(6)
13(6) | (4) | 13(4)
13(7) | (6) | 13(6)
13(8) | (6) | 13(6)
13(8) | (7) | 13(7)
13(8) | (5)(b) | 13(5)(b)
14(1)(a) | 12 | 12
14(1)(a) | 13 | 13
14(1)(b)(i) | (c) | 14(1)(c)
14(1)(b)(i) | (c) | 14(1)(c)
14(1)(b)(ii) | (c) | 14(1)(c)
14(1)(b)(ii) | (c) | 14(1)(c)
14(1)(b)(ii) | 12(9) | 12(9)
14(1)(c) | (b) | 14(1)(b)
14(1)(c) | (a) | 14(1)(a)
14(1)(c) | (b) | 14(1)(b)
14(1)(c) | (a) | 14(1)(a)
14(2) | (1) | 14(1)
14(2) | (1)(a) | 14(1)(a)
14(2)(b) | (1)(b) | 14(1)(b)
16(2) | (1) | 16(1)
16(3) | (2) | 16(2)
16(4) | (1) | 16(1)
17(1) | (3) | 17(3)
17(1) | 11(1)(a) | 11(1)(a)
17(2) | (3) | 17(3)
17(2) | 11(1)(a) | 11(1)(a)
17(3) | 11(1)(a) | 11(1)(a)
17(5) | (1) | 17(1)
19(2) | (1) | 19(1)
19(3) | (1) | 19(1)
21(2)(a) | (1)(b)(ii) | 21(1)(b)(ii)
21(2)(b) | (1)(c) | 21(1)(c)
21(3) | (1)(c) | 21(1)(c)
21(4) | (1)(b) | 21(1)(b)
23(2) | (1) | 23(1)
26(1)(b) | (a) | 26(1)(a)
26(4) | 34(2)(j) | 34(2)(j)
26(5) | (1) | 26(1)
26(5) | (2) | 26(2)
26(5) | (3) | 26(3)
27(2) | (1) | 27(1)
27(2)(a) | (1) | 27(1)
27(2)(b) | 34(2)(j) | 34(2)(j)
27(3) | (1)(a) | 27(1)(a)
27(3)(a) | (1)(a) | 27(1)(a)
27(3)(b) | (1)(a) | 27(1)(a)
27(4) | (1)(a) | 27(1)(a)
27(4)(b) | 4(1)(c)(ii) | 4(1)(c)(ii)
28(2) | (1) | 28(1)
28(3) | (1) | 28(1)
28(4) | (1) | 28(1)
28(4)(a) | (1) | 28(1)
28(4)(b) | (1) | 28(1)
28(5) | (3) | 28(3)
28(5) | (3) | 28(3)
28(6) | (1) | 28(1)
28(6) | (3) | 28(3)
28(6)(b) | 4(1)(c)(ii) | 4(1)(c)(ii)
29(1) | (2) | 29(2)
29(1) | (3) | 29(3)
29(1) | (4) | 29(4)
29(1) | 26 | 26
29(1) | 27 | 27
29(1) | 28 | 28
29(2)(a) | 26(1)(a) | 26(1)(a)
29(2)(a) | 27(1) | 27(1)
29(2)(a) | 28(1) | 28(1)
29(2)(b) | 26 | 26
29(2)(b) | 27 | 27
29(2)(b) | 28 | 28
29(2)(c) | 26 | 26
29(2)(c) | 27 | 27
29(2)(c) | 28 | 28
29(2)(c) | 30(1) | 30(1)
29(2)(d)(i) | 26 | 26
29(2)(d)(i) | 27 | 27
29(2)(d)(i) | 28 | 28
29(3) | 26 | 26
29(3) | 27 | 27
29(3) | 28 | 28
29(3) | (2) | 29(2)
29(4) | 26 | 26
29(4) | 27 | 27
29(4) | 28 | 28
30(1) | 26(2)(b) | 26(2)(b)
30(1) | (3) | 26(3)
30(1) | 27(2)(b)(i) | 27(2)(b)(i)
30(1) | 28(1)(b) | 28(1)(b)
30(1) | (3)(c) | 28(3)(c)
30(1) | (8) | 28(8)
30(1) | 29(2)(d) | 29(2)(d)
30(1) | 26(1)(a) | 26(1)(a)
31(1) | (2) | 31(2)
31(1) | 4(1)(c)(i) | 4(1)(c)(i)
31(1) | (ii) | 4(1)(c)(ii)
31(2) | (1) | 31(1)
32(2) | 15 | 15
33 | 8(4) | 8(4)
34(2) | (1) | 34(1)
34(2)(a) | 3(3) | 3(3)
34(2)(c)(i) | 8(4) | 8(4)
34(2)(d) | 11(1)(a) | 11(1)(a)
34(2)(d) | 17 | 17
34(2)(e) | 11(1)(a) | 11(1)(a)
34(2)(e) | 17 | 17
34(2)(e) | 4(2)(b) | 4(2)(b)
34(2)(g) | 11(1)(a) | 11(1)(a)
34(2)(g) | 17 | 17
34(2)(k)(ii) | 31 | 31
34(2)(l) | 35(1) | 35(1)
34(2)(m) | 35(1) | 35(1)
35(2) | (1) | 35(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Central Provident Fund Act 1953. -/
noncomputable def toCentralProvidentFundAct : Tree Ref := refs% "
2(1)(b) | 3 | 3
2(1)(b) | 6 | 6
2(1)(b) | 2(1) | 2(1)
2(1)(e) | 13 | 13
26(4) | 77(1)(k) | 77(1)(k)
26(4) | 77(1)(k) | 77(1)(k)
27(2)(b) | 77(1)(k) | 77(1)(k)
34(2)(j)(v) | 77(1)(k) | 77(1)(k)"

theorem toCentralProvidentFundAct_checked : Checked provisions CentralProvidentFundAct.provisions toCentralProvidentFundAct .nil :=
  checked CentralProvidentFundAct.sorted (by decide +kernel)

/-- To Inland Revenue Authority of Singapore Act 1992. -/
noncomputable def toInlandRevenueAuthorityOfSingaporeAct : Tree Ref := refs% "
2(1)(b) | 3 | 3
28(8) | 6 | 6"

theorem toInlandRevenueAuthorityOfSingaporeAct_checked : Checked provisions InlandRevenueAuthorityOfSingaporeAct.provisions toInlandRevenueAuthorityOfSingaporeAct .nil :=
  checked InlandRevenueAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Income Tax Act 1947. -/
noncomputable def toIncomeTaxAct : Tree Ref := refs% "
2(1)(a) | 6 | 6"

theorem toIncomeTaxAct_checked : Checked provisions IncomeTaxAct.provisions toIncomeTaxAct .nil :=
  checked IncomeTaxAct.sorted (by decide +kernel)

/-- To Goods and Services Tax Act 1993. -/
noncomputable def toGoodsAndServicesTaxAct : Tree Ref := refs% "
2(1)(b) | 6 | 6"

theorem toGoodsAndServicesTaxAct_checked : Checked provisions GoodsAndServicesTaxAct.provisions toGoodsAndServicesTaxAct .nil :=
  checked GoodsAndServicesTaxAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
7(5) | 33A | 33A
9(5) | 36 | 36"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Conveyancing and Law of Property Act 1886. -/
noncomputable def toConveyancingAndLawOfPropertyAct : Tree Ref := refs% "
10(3) | 73 | 73"

theorem toConveyancingAndLawOfPropertyAct_checked : Checked provisions ConveyancingAndLawOfPropertyAct.provisions toConveyancingAndLawOfPropertyAct .nil :=
  checked ConveyancingAndLawOfPropertyAct.sorted (by decide +kernel)

/-- To Insurance Act 1966. -/
noncomputable def toInsuranceAct : Tree Ref := refs% "
10(3) | 132 | 132"

theorem toInsuranceAct_checked : Checked provisions InsuranceAct.provisions toInsuranceAct .nil :=
  checked InsuranceAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
23(5) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To National Registration Act 1965. -/
noncomputable def toNationalRegistrationAct : Tree Ref := refs% "
31(2) | 10 | 10"

theorem toNationalRegistrationAct_checked : Checked provisions NationalRegistrationAct.provisions toNationalRegistrationAct .nil :=
  checked NationalRegistrationAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
2(1)(e) | 56 | earlierVersion
2(1)(e) | 53 | earlierVersion
35(3) | 13(1)(b) | earlierVersion
35(4) | 16A | earlierVersion
35(5) | 53A | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨370, 207, 0, 5, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCentralProvidentFundAct.size + toInlandRevenueAuthorityOfSingaporeAct.size + toIncomeTaxAct.size + toGoodsAndServicesTaxAct.size + toInterpretationAct.size + toConveyancingAndLawOfPropertyAct.size + toInsuranceAct.size + toLimitedLiabilityPartnershipsAct.size + toNationalRegistrationAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCentralProvidentFundAct_checked
#print axioms toInlandRevenueAuthorityOfSingaporeAct_checked
#print axioms toIncomeTaxAct_checked
#print axioms toGoodsAndServicesTaxAct_checked
#print axioms toInterpretationAct_checked
#print axioms toConveyancingAndLawOfPropertyAct_checked
#print axioms toInsuranceAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toNationalRegistrationAct_checked

end Law.MedishieldLifeSchemeAct
