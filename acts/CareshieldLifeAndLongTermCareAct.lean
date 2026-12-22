import Law
import Tables.CareshieldLifeAndLongTermCareAct
import Tables.CentralProvidentFundAct
import Tables.InlandRevenueAuthorityOfSingaporeAct
import Tables.IncomeTaxAct
import Tables.GoodsAndServicesTaxAct
import Tables.MentalCapacityAct
import Tables.InsuranceAct
import Tables.ConveyancingAndLawOfPropertyAct
import Tables.InterpretationAct
import Tables.FinancialProcedureAct
import Tables.PenalCode
import Tables.LimitedLiabilityPartnershipsAct
import Tables.NationalRegistrationAct
/-! Careshield Life and Long-Term Care Act 2019. 2020 Revised Edition. 294 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CareshieldLifeAndLongTermCareAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2(1) | 2(1)
Sch1 | 63(1) | 63(1)
Sch2 | 5(2) | 5(2)
Sch2 | (3) | 5(3)
Sch2 | 6 | 6
Sch2 | 7 | 7
Sch2 | 14 | 14
Sch2 | 15 | 15
Sch2 | 18 | 18
Sch2 | 16 | 16
Sch2 | 18 | 18
Sch3 | 11(2) | 11(2)
Sch3 | (3) | 11(3)
Sch3 | 14 | 14
Sch3 | 15 | 15
Sch3 | 18 | 18
Sch3 | 16 | 16
Sch3 | 18 | 18
2(1)(a) | 5(3) | 5(3)
2(1)(b) | 11(3) | 11(3)
2(1)(b) | 17(1) | 17(1)
2(1)(b) | 16(1) | 16(1)
2(1)(b) | 37 | 37
2(1)(b) | 5 | 5
2(1)(b) | 35 | 35
2(1)(c) | 46(1) | 46(1)
2(1)(c) | (2) | 46(2)
2(1)(c) | 38 | 38
2(1)(e) | 23(1)(a) | 23(1)(a)
2(1)(e) | 29 | 29
2(1)(e) | 8 | Part8
2(1)(e) | 8 | Part8
2(1)(b) | 36(2) | 36(2)
2(1)(b) | 30 | 30
2(1)(b) | 64 | 64
2(1)(b) | First | Sch1
2(1)(b) | 8 | 8
2(2)(b) | (a) | 2(2)(a)
3(2) | (1) | 3(1)
5(2) | 1 | Sch2:Part1
5(2) | Second | Sch2
5(3) | 2 | Sch2:Part2
5(3) | Second | Sch2
6(1)(d) | (a) | 6(1)(a)
6(1)(d) | (b) | 6(1)(b)
6(1)(d) | (c) | 6(1)(c)
6(1)(d)(i) | 7 | 7
6(1)(d)(ii) | 7 | 7
6(2) | (1)(b) | 6(1)(b)
6(2) | (c) | 6(1)(c)
6(3) | (1)(c)(i) | 6(1)(c)(i)
6(3) | (iii) | 6(1)(c)(iii)
6(3) | (iv) | 6(1)(c)(iv)
6(4) | (1) | 6(1)
6(5) | (1)(c)(ii) | 6(1)(c)(ii)
10 | 8 | 8
11(2) | 1 | Sch3:Part1
11(2) | Third | Sch3
11(3) | 2 | Sch3:Part2
11(3) | Third | Sch3
12(2) | (3) | 12(3)
12(2)(b) | 16 | 16
14(4) | 23 | 23
14(4) | 29 | 29
15(2) | (1)(a) | 15(1)(a)
15(3)(b) | (a) | 15(3)(a)
15(4) | (3) | 15(3)
15(4) | (3)(a) | 15(3)(a)
15(5)(a) | (3) | 15(3)
15(5)(b) | (3) | 15(3)
16(1) | (2) | 16(2)
16(4)(c) | (3) | 16(3)
18(1) | 16 | 16
18(1)(a) | 16(1)(a) | 16(1)(a)
18(1)(b) | 16(1)(b) | 16(1)(b)
18(2) | (1) | 18(1)
18(2)(c) | (3) | 18(3)
18(2)(c) | (4) | 18(4)
18(3) | (1) | 18(1)
18(4) | (1) | 18(1)
18(5) | (1) | 18(1)
18(6) | (5) | 18(5)
18(6)(b) | (1)(a)(ii) | 18(1)(a)(ii)
18(6)(b) | (b)(ii) | 18(1)(b)(ii)
18(6)(b) | 50 | 50
18(7) | 12(3)(b) | 12(3)(b)
18(7) | 12(3)(b) | 12(3)(b)
18(7) | 21 | 21
18(8) | (1) | 18(1)
18(9) | (3) | 18(3)
18(9) | (8) | 18(8)
19(1) | 18 | 18
19(2) | (1) | 19(1)
19(3) | (1) | 19(1)
20(1)(b) | (2) | 20(2)
20(2) | (1)(b) | 20(1)(b)
21(2) | (1) | 21(1)
21(3) | (2) | 21(2)
21(4)(a) | (3) | 21(3)
21(4)(b) | (3) | 21(3)
22(1)(b) | 14(4)(b) | 14(4)(b)
22(3) | (1) | 22(1)
22(4) | 14(4) | 14(4)
22(4) | 23 | 23
22(4) | 30 | 30
22(4) | 35 | 35
22(4) | 59(2) | 59(2)
22(4) | 64(2)(g) | 64(2)(g)
23(1)(a) | 29 | 29
23(1)(b) | 24 | 24
23(1)(b) | 25 | 25
23(1)(b) | 26 | 26
23(1)(b) | 27 | 27
23(1)(b) | 28 | 28
23(2)(a) | (1)(a) | 23(1)(a)
23(2)(a) | 29 | 29
23(2)(b) | 24 | 24
23(2)(b) | 25 | 25
23(2)(b) | 26 | 26
23(2)(b) | 27 | 27
23(2)(b) | 28 | 28
23(3)(b) | (1)(a) | 23(1)(a)
23(3)(b) | 29 | 29
24(2) | (1) | 24(1)
24(2)(a) | (1) | 24(1)
24(2)(b) | (1) | 24(1)
24(3) | (2)(a) | 24(2)(a)
24(4) | (1) | 24(1)
24(5) | (4) | 24(4)
24(6) | (4) | 24(4)
24(6) | (5) | 24(5)
24(7) | (2) | 24(2)
24(7) | 27 | 27
24(9) | 25 | 25
25(1) | 24(2) | 24(2)
25(2)(a) | 24(1) | 24(1)
25(2)(a) | 24(1) | 24(1)
25(2)(b) | (3) | 25(3)
25(2)(c) | (6) | 25(6)
25(2)(c) | (7) | 25(7)
25(2)(c) | 24(1) | 24(1)
25(3) | 24(1) | 24(1)
25(4) | (3) | 25(3)
25(4) | (2)(a) | 25(2)(a)
25(5) | (4) | 25(4)
25(5)(b) | (2)(b) | 25(2)(b)
25(5)(b) | (6) | 25(6)
25(6) | (4) | 25(4)
25(7) | (6) | 25(6)
25(8) | (6) | 25(6)
25(8) | (7) | 25(7)
25(8) | (5)(b) | 25(5)(b)
26(1)(a) | 24 | 24
26(1)(a) | 25 | 25
26(1)(b)(i) | (c) | 26(1)(c)
26(1)(b)(ii) | (c) | 26(1)(c)
26(1)(b)(ii) | 24(10) | 24(10)
26(1)(c) | (b) | 26(1)(b)
26(1)(c) | (a) | 26(1)(a)
26(1)(c) | (b) | 26(1)(b)
26(1)(c) | (a) | 26(1)(a)
26(2) | (1) | 26(1)
26(2) | (1)(a) | 26(1)(a)
26(2)(b) | (1)(b) | 26(1)(b)
28(2) | (1) | 28(1)
28(3) | (2) | 28(2)
28(4) | 61 | 61
28(4) | (1) | 28(1)
29(1) | (3) | 29(3)
29(1) | 23(1)(a) | 23(1)(a)
29(2) | (3) | 29(3)
29(2) | 23(1)(a) | 23(1)(a)
29(3) | 23(1)(a) | 23(1)(a)
29(5) | (1) | 29(1)
31(2) | (1) | 31(1)
31(2)(a) | (1) | 31(1)
31(3) | (1)(a) | 31(1)(a)
31(3)(a) | (1)(a) | 31(1)(a)
31(3)(b) | (1)(a) | 31(1)(a)
31(4) | (2)(a) | 31(2)(a)
31(4) | (2)(b) | 31(2)(b)
31(4) | (c) | 31(2)(c)
31(4) | (2)(a) | 31(2)(a)
31(4) | (2)(b) | 31(2)(b)
31(5) | (1) | 31(1)
31(5) | (1)(a) | 31(1)(a)
31(5) | (b) | 31(1)(b)
31(5) | (2)(a) | 31(2)(a)
31(5) | (b) | 31(2)(b)
31(5) | (c) | 31(2)(c)
32(1)(b) | (a) | 32(1)(a)
32(5) | 64(2)(l) | 64(2)(l)
32(7)(b) | (6) | 32(6)
33(1) | (2) | 33(2)
33(1) | (3) | 33(3)
33(1) | (4) | 33(4)
33(1) | 31 | 31
33(1) | 32 | 32
33(2)(a) | 31(1) | 31(1)
33(2)(a) | 32(1)(a) | 32(1)(a)
33(2)(b) | 31 | 31
33(2)(b) | 32 | 32
33(2)(c) | 31 | 31
33(2)(c) | 32 | 32
33(2)(c) | 34(1) | 34(1)
33(2)(d)(i) | 31 | 31
33(2)(d)(i) | 32 | 32
33(3) | 31 | 31
33(3) | 32 | 32
33(3) | (2) | 33(2)
33(4) | 31 | 31
33(4) | 32 | 32
34(1) | 31(2)(b) | 31(2)(b)
34(1) | (c)(iii) | 31(2)(c)(iii)
34(1) | 32(2)(b) | 32(2)(b)
34(1) | (3) | 32(3)
34(1) | (4) | 32(4)
34(1) | (6) | 32(6)
34(1) | 33(2)(d) | 33(2)(d)
34(1) | 32(1)(a) | 32(1)(a)
35(a) | 23(1)(a) | 23(1)(a)
35(a) | 27(3) | 27(3)
35(a) | 29 | 29
35(e) | 36(4) | 36(4)
36(1) | (2) | 36(2)
36(3)(b) | (a) | 36(3)(a)
37(2) | (1)(b) | 37(1)(b)
38(2) | (1)(d) | 38(1)(d)
44(2) | (1) | 44(1)
46(3)(a) | (1) | 46(1)
47(2)(a) | (1)(b)(ii) | 47(1)(b)(ii)
47(2)(b) | (1)(c) | 47(1)(c)
47(3) | (1)(c) | 47(1)(c)
47(4) | (1)(b) | 47(1)(b)
48(2) | (1) | 48(1)
48(3) | (1) | 48(1)
49(2) | (1) | 49(1)
50(2) | (1) | 50(1)
50(3) | (2) | 50(2)
50(4) | (1) | 50(1)
52(3) | (2) | 52(2)
52(5) | (2) | 52(2)
53(3) | (2) | 53(2)
53(5) | (2) | 53(2)
57(1) | 37(5) | 37(5)
57(6) | 8 | Part8
58(1) | (2) | 58(2)
58(2) | (1) | 58(1)
59(2) | 27 | 27
60(b) | 37 | 37
61(5) | (2) | 61(2)
61(5) | (3) | 61(3)
61(5) | (4) | 61(4)
63(1) | First | Sch1
63(2) | (1) | 63(1)
63(3) | (1) | 63(1)
64(2) | (1) | 64(1)
64(2)(a) | 6(1)(c) | 6(1)(c)
64(2)(d) | 6(1) | 6(1)
64(2)(d) | 11(1) | 11(1)
64(2)(f) | 23 | 23
64(2)(f) | 29 | 29
64(2)(g) | 23 | 23
64(2)(g) | 29 | 29
64(2)(g) | 14(4) | 14(4)
64(2)(i) | 23 | 23
64(2)(i) | 29 | 29
64(2)(m)(ii) | (ii) | 64(2)(m)(ii)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Central Provident Fund Act 1953. -/
noncomputable def toCentralProvidentFundAct : Tree Ref := refs% "
2(1)(b) | 3 | 3
2(1)(b) | 2(1) | 2(1)
2(1)(e) | 13 | 13
32(5) | 77(1)(k) | 77(1)(k)
32(5) | 77(1)(k) | 77(1)(k)
64(2)(m)(ii) | 77(1)(k) | 77(1)(k)"

theorem toCentralProvidentFundAct_checked : Checked provisions CentralProvidentFundAct.provisions toCentralProvidentFundAct .nil :=
  checked CentralProvidentFundAct.sorted (by decide +kernel)

/-- To Inland Revenue Authority of Singapore Act 1992. -/
noncomputable def toInlandRevenueAuthorityOfSingaporeAct : Tree Ref := refs% "
2(1)(c) | 3 | 3
32(6) | 6 | 6"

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

/-- To Mental Capacity Act 2008. -/
noncomputable def toMentalCapacityAct : Tree Ref := refs% "
2(4) | 4 | 4"

theorem toMentalCapacityAct_checked : Checked provisions MentalCapacityAct.provisions toMentalCapacityAct .nil :=
  checked MentalCapacityAct.sorted (by decide +kernel)

/-- To Insurance Act 1966. -/
noncomputable def toInsuranceAct : Tree Ref := refs% "
10 | 116 | 116
10 | 117 | 117
10 | 118 | 118
10 | 119 | 119
13(3) | 132 | 132"

theorem toInsuranceAct_checked : Checked provisions InsuranceAct.provisions toInsuranceAct .nil :=
  checked InsuranceAct.sorted (by decide +kernel)

/-- To Conveyancing and Law of Property Act 1886. -/
noncomputable def toConveyancingAndLawOfPropertyAct : Tree Ref := refs% "
13(3) | 73 | 73"

theorem toConveyancingAndLawOfPropertyAct_checked : Checked provisions ConveyancingAndLawOfPropertyAct.provisions toConveyancingAndLawOfPropertyAct .nil :=
  checked ConveyancingAndLawOfPropertyAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
36(4) | 33A | 33A
57(6) | 36 | 36"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
41(2) | 13 | 13"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
52(4)(a) | 5 | Chap5
52(4)(a) | 5A | Chap5A
53(4)(a) | 5 | Chap5
53(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
52(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To National Registration Act 1965. -/
noncomputable def toNationalRegistrationAct : Tree Ref := refs% "
58(2) | 10 | 10"

theorem toNationalRegistrationAct_checked : Checked provisions NationalRegistrationAct.provisions toNationalRegistrationAct .nil :=
  checked NationalRegistrationAct.sorted (by decide +kernel)

def counts : Counts := ⟨633, 294, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCentralProvidentFundAct.size + toInlandRevenueAuthorityOfSingaporeAct.size + toIncomeTaxAct.size + toGoodsAndServicesTaxAct.size + toMentalCapacityAct.size + toInsuranceAct.size + toConveyancingAndLawOfPropertyAct.size + toInterpretationAct.size + toFinancialProcedureAct.size + toPenalCode.size + toLimitedLiabilityPartnershipsAct.size + toNationalRegistrationAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCentralProvidentFundAct_checked
#print axioms toInlandRevenueAuthorityOfSingaporeAct_checked
#print axioms toIncomeTaxAct_checked
#print axioms toGoodsAndServicesTaxAct_checked
#print axioms toMentalCapacityAct_checked
#print axioms toInsuranceAct_checked
#print axioms toConveyancingAndLawOfPropertyAct_checked
#print axioms toInterpretationAct_checked
#print axioms toFinancialProcedureAct_checked
#print axioms toPenalCode_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toNationalRegistrationAct_checked

end Law.CareshieldLifeAndLongTermCareAct
