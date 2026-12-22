import Law
import Tables.InfrastructureProtectionAct
import Tables.PrisonsAct
import Tables.ImmigrationAct
import Tables.PoliceForceAct
import Tables.PenalCode
import Tables.CivilDefenceAct
import Tables.SingaporeArmedForcesAct
import Tables.HousingAndDevelopmentAct
import Tables.PropertyTaxAct
import Tables.PrivateSecurityIndustryAct
import Tables.VisitingForcesAct
import Tables.CriminalProcedureCode
import Tables.BiologicalAgentsAndToxinsAct
import Tables.RadiationProtectionAct
import Tables.AirNavigationAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.InterpretationAct
/-! Infrastructure Protection Act 2017. 2020 Revised Edition. 338 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.InfrastructureProtectionAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1)(b) | 63 | 63
2(1)(h) | 6(1) | 6(1)
2(1)(b) | 5 | 5
2(1)(e) | 6 | Part6
2(1)(d) | 8 | 8
2(1)(d) | 11 | 11
2(1)(e) | 55 | 55
2(1)(e) | 58 | 58
2(1)(e) | 14 | 14
2(1)(e) | 17 | 17
2(1)(e) | 32 | 32
2(1)(e) | 34 | 34
2(1)(a) | 40 | 40
2(1)(b) | 41 | 41
2(1)(b) | 27 | 27
2(1)(b) | 28 | 28
3(1) | (2) | 3(2)
6(2) | (1) | 6(1)
6(4) | (1) | 6(1)
6(5) | (1) | 6(1)
6(5) | (4)(a) | 6(4)(a)
7 | 3 | Part3
8(3) | (2)(a) | 8(2)(a)
8(4)(a) | 9(1)(b) | 9(1)(b)
9(1)(c) | 27 | 27
9(1)(c) | 28 | 28
9(2) | (1)(d) | 9(1)(d)
9(2) | 12(1) | 12(1)
10(2) | (1) | 10(1)
10(3) | (1) | 10(1)
11(1)(c) | 27 | 27
11(1)(c) | 28 | 28
11(2) | (1) | 11(1)
11(3) | (2)(a) | 11(2)(a)
11(4)(b) | (a)(ii) | 11(4)(a)(ii)
11(6) | 9 | 9
11(6) | 10 | 10
12(2) | 11 | 11
12(3)(a) | (1) | 12(1)
12(3)(a) | (2) | 12(2)
12(4) | (3)(b) | 12(3)(b)
12(4) | (c) | 12(3)(c)
12(5) | (3) | 12(3)
13(2) | (1)(a) | 13(1)(a)
13(5) | 10 | 10
14(3) | (2)(a) | 14(2)(a)
14(4)(a) | 15(1)(b) | 15(1)(b)
15(1)(c) | 27 | 27
15(1)(c) | 28 | 28
15(2) | (1)(d) | 15(1)(d)
15(2) | 18(1) | 18(1)
16(2) | (1) | 16(1)
16(3) | (1) | 16(1)
17(1)(c) | 27 | 27
17(1)(c) | 28 | 28
17(2) | (1) | 17(1)
17(3) | (2)(a) | 17(2)(a)
17(4)(b) | (a)(ii) | 17(4)(a)(ii)
17(6) | 15 | 15
17(6) | 16 | 16
18(1)(b) | 20 | 20
18(2) | 17 | 17
18(2)(b) | 20 | 20
18(3)(a) | (1) | 18(1)
18(3)(a) | (2) | 18(2)
18(4) | (3)(b) | 18(3)(b)
18(4) | (c) | 18(3)(c)
18(5) | (3) | 18(3)
19(2) | (1)(a) | 19(1)(a)
19(5) | 16 | 16
20(2) | (1) | 20(1)
21(2) | (1) | 21(1)
21(3) | (1) | 21(1)
21(4) | (1) | 21(1)
21(6) | (4) | 21(4)
22(1) | (2) | 22(2)
22(1)(a) | 21(4) | 21(4)
22(1)(b) | 20(1) | 20(1)
22(1)(b) | 21(4) | 21(4)
23(1) | 22(2)(b) | 22(2)(b)
24 | 22(2)(b) | 22(2)(b)
25(2) | (1) | 25(1)
25(3) | (2) | 25(2)
26(1) | 27 | 27
26(1) | 28 | 28
26(2) | 27 | 27
26(2) | 28 | 28
27(2) | (1) | 27(1)
27(3) | (1) | 27(1)
27(3) | (2) | 27(2)
27(4) | (1) | 27(1)
27(4) | (2) | 27(2)
27(5) | (4) | 27(4)
28(2) | (1) | 28(1)
29(2) | (1) | 29(1)
29(3) | (2) | 29(2)
29(4) | (1) | 29(1)
29(4) | (3) | 29(3)
29(5) | 30 | 30
30(1) | (3) | 30(3)
30(2) | (1) | 30(1)
30(2)(a) | (3) | 30(3)
30(2)(b) | (3) | 30(3)
30(2)(c) | (3) | 30(3)
30(3)(c)(i) | (4) | 30(4)
30(3)(c)(i) | (5) | 30(5)
30(3)(c)(ii) | (4) | 30(4)
30(3)(c)(ii) | (5) | 30(5)
30(5) | (3) | 30(3)
30(6) | (4) | 30(4)
31(1) | 27 | 27
31(1) | 28 | 28
31(1) | 29 | 29
31(1) | 30 | 30
31(2) | (1) | 31(1)
32(2) | 40 | 40
32(3) | 41 | 41
34(2) | (1)(a) | 34(1)(a)
34(3) | (1)(a) | 34(1)(a)
34(4)(a) | (1)(a) | 34(1)(a)
34(4)(b) | (1)(b) | 34(1)(b)
34(6) | (1) | 34(1)
34(6) | (4) | 34(4)
35(2) | (1) | 35(1)
36(3) | (2)(b) | 36(2)(b)
36(3) | (2)(d) | 36(2)(d)
36(4) | (2)(c) | 36(2)(c)
37(2) | (1) | 37(1)
37(4) | (3) | 37(3)
37(5) | (4)(b) | 37(4)(b)
37(5) | (4)(c) | 37(4)(c)
37(6) | 36 | 36
37(7) | (2)(a) | 37(2)(a)
37(8) | 36(2)(c) | 36(2)(c)
38(1)(b) | 39 | 39
38(2) | (1)(a) | 38(1)(a)
38(2) | (b) | 38(1)(b)
38(3) | (1)(b) | 38(1)(b)
39(1) | 38(1)(a) | 38(1)(a)
39(2) | (3) | 39(3)
39(3)(c) | 38(1)(a) | 38(1)(a)
39(4) | (2)(b) | 39(2)(b)
40(1)(a) | 41(1)(a) | 41(1)(a)
40(2)(a) | 38(1)(b) | 38(1)(b)
40(3) | (2) | 40(2)
41(2) | (1) | 41(1)
41(3) | (1)(a) | 41(1)(a)
41(4) | (1)(a) | 41(1)(a)
41(5) | (1) | 41(1)
42(1) | 54(6) | 54(6)
42(1) | 58(5) | 58(5)
42(2) | (1) | 42(1)
43(3) | (2)(b) | 43(2)(b)
43(3) | (2)(d) | 43(2)(d)
43(4) | (2)(c) | 43(2)(c)
44(2) | (1) | 44(1)
44(4) | (3) | 44(3)
44(5) | (4)(b) | 44(4)(b)
44(5) | (4)(c) | 44(4)(c)
44(6) | 43 | 43
44(7) | (2)(a) | 44(2)(a)
44(8) | 43(2)(c) | 43(2)(c)
45(1)(b) | 46 | 46
45(2) | (1)(a) | 45(1)(a)
45(2) | (b) | 45(1)(b)
45(3) | (1)(b) | 45(1)(b)
46(1) | 45(1)(a) | 45(1)(a)
46(2) | (3) | 46(3)
46(3)(c) | 45(1)(a) | 45(1)(a)
46(4) | (2)(b) | 46(2)(b)
47(1)(a) | 45(1)(b) | 45(1)(b)
47(2) | (1) | 47(1)
48(1)(a) | 41(1)(a) | 41(1)(a)
48(1)(b) | 41(1)(b) | 41(1)(b)
49(1) | 12(1) | 12(1)
49(1) | (2) | 12(2)
49(1) | (3)(a) | 12(3)(a)
49(2)(a) | (1) | 49(1)
50(1) | 18(1) | 18(1)
50(1) | (2) | 18(2)
50(1) | (3)(a) | 18(3)(a)
50(2)(a) | (1) | 50(1)
51(1)(a) | 35(1) | 35(1)
51(1)(b) | 42(1) | 42(1)
51(2)(a)(ii) | (1) | 51(1)
52(1)(a) | 39(1) | 39(1)
52(1)(b) | 40(2)(a) | 40(2)(a)
52(1)(b) | 46(1) | 46(1)
52(1)(b) | 47(1)(a) | 47(1)(a)
52(2)(a)(ii) | (1) | 52(1)
53(1) | 40(2)(b) | 40(2)(b)
53(1) | 47(1)(b) | 47(1)(b)
53(2)(a) | (1) | 53(1)
54(4) | (2) | 54(2)
54(6) | 42(1) | 42(1)
55(3) | (2)(a) | 55(2)(a)
55(6) | (2) | 55(2)
56(2) | 54(5) | 54(5)
56(3) | (1) | 56(1)
56(3)(a) | 55 | 55
56(4) | (2) | 56(2)
58(2) | (1)(a) | 58(1)(a)
58(4) | (1) | 58(1)
58(5) | 42(1) | 42(1)
60(3) | (1) | 60(1)
61(1) | 58 | 58
61(1) | 59 | 59
61(2) | (1) | 61(1)
62(1)(a) | 36(2)(d) | 36(2)(d)
62(1)(a) | 37(4)(c) | 37(4)(c)
62(1)(b) | 43(2)(d) | 43(2)(d)
62(1)(b) | 44(4)(c) | 44(4)(c)
62(1)(c) | 5 | Part5
62(3) | (2) | 62(2)
62(7)(a) | (1)(a) | 62(1)(a)
62(7)(a) | (b) | 62(1)(b)
62(7)(b) | (1)(c) | 62(1)(c)
63(1) | 62 | 62
63(3) | (2) | 63(2)
64(1) | 62 | 62
64(2) | 62 | 62
64(2) | 63(1) | 63(1)
64(2) | (2) | 63(2)
64(2) | (3) | 63(3)
64(2) | (1) | 64(1)
65(1) | 58 | 58
65(1) | 59 | 59
65(2) | 67 | 67
65(3) | 67 | 67
66(2) | (1)(a) | 66(1)(a)
66(3) | (1)(a) | 66(1)(a)
66(3) | (b) | 66(1)(b)
66(3) | 67 | 67
66(4) | (1)(c) | 66(1)(c)
67 | 65 | 65
67 | 66 | 66
68(2) | (1)(c) | 68(1)(c)
68(3) | (1)(c) | 68(1)(c)
68(4) | (1)(b) | 68(1)(b)
68(5) | (1)(a) | 68(1)(a)
69(1) | 65 | 65
69(1) | 66 | 66
69(1) | 67 | 67
69(1) | 68 | 68
69(2) | (1) | 69(1)
71(2) | (1) | 71(1)
72(3) | (2) | 72(2)
72(5) | (2) | 72(2)
73(3) | (2) | 73(2)
73(5) | (2) | 73(2)
75(2) | 20(2) | 20(2)
75(2) | 21(6) | 21(6)
75(2) | 27(5) | 27(5)
75(2) | 28(2) | 28(2)
75(2) | 29(4) | 29(4)
75(2) | 30(4) | 30(4)
75(2) | (5) | 30(5)
75(2) | 37(7) | 37(7)
75(2) | 44(7) | 44(7)
75(2) | 56(3) | 56(3)
75(2) | (4) | 56(4)
75(2) | 60(3) | 60(3)
77(2) | (1) | 77(1)
77(6) | (4) | 77(4)
77(6) | (5) | 77(5)
77(7)(c) | 5 | Part5
77(7)(d) | 6 | Part6
77(7)(e) | 62 | 62
79(3) | (1) | 79(1)
79(3)(a) | 85(1) | 85(1)
79(3)(b) | 85(2) | 85(2)
79(3)(b) | 8(1) | 8(1)
79(3)(c) | 85(3) | 85(3)
79(3)(c) | 14(1) | 14(1)
79(3)(d) | 85(4) | 85(4)
79(3)(d) | 20(1)(a) | 20(1)(a)
79(3)(e) | 85(5) | 85(5)
79(3)(e) | 25(1) | 25(1)
80(1) | (2) | 80(2)
80(2) | (1) | 80(1)
80(2)(c) | 55(1)(c) | 55(1)(c)
80(2)(d) | 6 | Part6
80(3) | 6 | Part6
80(3) | 58 | 58
80(3) | 59 | 59
83(2) | (1) | 83(1)
83(2)(a) | 3 | Part3
83(2)(e) | (d) | 83(2)(d)
85(1)(a) | 8(1) | 8(1)
85(1)(b) | 8(1) | 8(1)
85(1)(c) | 9(1) | 9(1)
85(1)(d) | 12 | 12
85(2)(a) | 14(1) | 14(1)
85(2)(b) | 14(1) | 14(1)
85(2)(c) | 15(1) | 15(1)
85(2)(d) | 18 | 18
85(3) | 20(1)(a) | 20(1)(a)
85(4) | 25(1) | 25(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Prisons Act 1933. -/
noncomputable def toPrisonsAct : Tree Ref := refs% "
2(1)(e) | 2 | 2"

theorem toPrisonsAct_checked : Checked provisions PrisonsAct.provisions toPrisonsAct .nil :=
  checked PrisonsAct.sorted (by decide +kernel)

/-- To Immigration Act 1959. -/
noncomputable def toImmigrationAct : Tree Ref := refs% "
2(1)(f) | 2 | 2"

theorem toImmigrationAct_checked : Checked provisions ImmigrationAct.provisions toImmigrationAct .nil :=
  checked ImmigrationAct.sorted (by decide +kernel)

/-- To Police Force Act 2004. -/
noncomputable def toPoliceForceAct : Tree Ref := refs% "
2(1)(b) | 2(1) | 2(1)
2(1)(b) | 6(1) | 6(1)
2(1)(d) | 2(1) | 2(1)"

theorem toPoliceForceAct_checked : Checked provisions PoliceForceAct.provisions toPoliceForceAct .nil :=
  checked PoliceForceAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
2(1)(b) | 29 | 29
72(4)(a) | 5 | Chap5
72(4)(a) | 5A | Chap5A
73(4)(a) | 5 | Chap5
73(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Civil Defence Act 1986. -/
noncomputable def toCivilDefenceAct : Tree Ref := refs% "
2(1)(d) | 2 | 2"

theorem toCivilDefenceAct_checked : Checked provisions CivilDefenceAct.provisions toCivilDefenceAct .nil :=
  checked CivilDefenceAct.sorted (by decide +kernel)

/-- To Singapore Armed Forces Act 1972. -/
noncomputable def toSingaporeArmedForcesAct : Tree Ref := refs% "
2(1)(e) | 2(1) | 2(1)
2(1)(e) | 2(1) | 2(1)
4(2)(b) | 201D | 201D"

theorem toSingaporeArmedForcesAct_checked : Checked provisions SingaporeArmedForcesAct.provisions toSingaporeArmedForcesAct .nil :=
  checked SingaporeArmedForcesAct.sorted (by decide +kernel)

/-- To Housing and Development Act 1959. -/
noncomputable def toHousingAndDevelopmentAct : Tree Ref := refs% "
2(1)(c) | 4 | Part4"

theorem toHousingAndDevelopmentAct_checked : Checked provisions HousingAndDevelopmentAct.provisions toHousingAndDevelopmentAct .nil :=
  checked HousingAndDevelopmentAct.sorted (by decide +kernel)

/-- To Property Tax Act 1960. -/
noncomputable def toPropertyTaxAct : Tree Ref := refs% "
2(1)(d) | 10 | 10"

theorem toPropertyTaxAct_checked : Checked provisions PropertyTaxAct.provisions toPropertyTaxAct .nil :=
  checked PropertyTaxAct.sorted (by decide +kernel)

/-- To Private Security Industry Act 2007. -/
noncomputable def toPrivateSecurityIndustryAct : Tree Ref := refs% "
2(1)(e) | 13 | 13"

theorem toPrivateSecurityIndustryAct_checked : Checked provisions PrivateSecurityIndustryAct.provisions toPrivateSecurityIndustryAct .nil :=
  checked PrivateSecurityIndustryAct.sorted (by decide +kernel)

/-- To Visiting Forces Act 1960. -/
noncomputable def toVisitingForcesAct : Tree Ref := refs% "
2(1)(b)(iii) | 2(1) | 2(1)"

theorem toVisitingForcesAct_checked : Checked provisions VisitingForcesAct.provisions toVisitingForcesAct .nil :=
  checked VisitingForcesAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
24(b) | 66(3) | 66(3)
24(b) | (4) | 66(4)
24(b) | (5) | 66(5)
24(b) | 66(2) | 66(2)"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Biological Agents and Toxins Act 2005. -/
noncomputable def toBiologicalAgentsAndToxinsAct : Tree Ref := refs% "
28(3)(b) | 2 | 2"

theorem toBiologicalAgentsAndToxinsAct_checked : Checked provisions BiologicalAgentsAndToxinsAct.provisions toBiologicalAgentsAndToxinsAct .nil :=
  checked BiologicalAgentsAndToxinsAct.sorted (by decide +kernel)

/-- To Radiation Protection Act 2007. -/
noncomputable def toRadiationProtectionAct : Tree Ref := refs% "
28(3)(c) | 2(1) | 2(1)"

theorem toRadiationProtectionAct_checked : Checked provisions RadiationProtectionAct.provisions toRadiationProtectionAct .nil :=
  checked RadiationProtectionAct.sorted (by decide +kernel)

/-- To Air Navigation Act 1966. -/
noncomputable def toAirNavigationAct : Tree Ref := refs% "
30(7)(b) | 2(1) | 2(1)"

theorem toAirNavigationAct_checked : Checked provisions AirNavigationAct.provisions toAirNavigationAct .nil :=
  checked AirNavigationAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
72(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
85(5) | 16 | 16"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
79(3)(a) | 3 | earlierLaw
79(3)(b) | 4(1) | earlierLaw
79(3)(c) | 5(1) | earlierLaw
79(3)(d) | 5(1) | earlierLaw
79(3)(e) | 10(1) | earlierLaw
85(1) | 4(1) | earlierLaw
85(1)(b) | 4(1) | earlierLaw
85(1)(c) | 4(1) | earlierLaw
85(2) | 5(1) | earlierLaw
85(2)(b) | 5(1) | earlierLaw
85(2)(c) | 5(1) | earlierLaw
85(3) | 5(1) | earlierLaw
85(4) | 10(1) | earlierLaw"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨805, 325, 0, 13, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPrisonsAct.size + toImmigrationAct.size + toPoliceForceAct.size + toPenalCode.size + toCivilDefenceAct.size + toSingaporeArmedForcesAct.size + toHousingAndDevelopmentAct.size + toPropertyTaxAct.size + toPrivateSecurityIndustryAct.size + toVisitingForcesAct.size + toCriminalProcedureCode.size + toBiologicalAgentsAndToxinsAct.size + toRadiationProtectionAct.size + toAirNavigationAct.size + toLimitedLiabilityPartnershipsAct.size + toInterpretationAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPrisonsAct_checked
#print axioms toImmigrationAct_checked
#print axioms toPoliceForceAct_checked
#print axioms toPenalCode_checked
#print axioms toCivilDefenceAct_checked
#print axioms toSingaporeArmedForcesAct_checked
#print axioms toHousingAndDevelopmentAct_checked
#print axioms toPropertyTaxAct_checked
#print axioms toPrivateSecurityIndustryAct_checked
#print axioms toVisitingForcesAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toBiologicalAgentsAndToxinsAct_checked
#print axioms toRadiationProtectionAct_checked
#print axioms toAirNavigationAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toInterpretationAct_checked

end Law.InfrastructureProtectionAct
