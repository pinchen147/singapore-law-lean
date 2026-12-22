import Law
import Tables.PublicTransportCouncilAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.RoadTrafficAct
import Tables.PublicSectorGovernanceAct
import Tables.InterpretationAct
import Tables.FinancialProcedureAct
import Tables.RapidTransitSystemsAct
import Tables.CompetitionAct
import Tables.CompaniesAct
/-! Public Transport Council Act 1987. 2020 Revised Edition. 278 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PublicTransportCouncilAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 3 | 3
Sch3 | 49(1) | 49(1)
Sch3 | (2) | 49(2)
Sch3:2 | 1(d) | Sch3:1(d)
Sch3:2(a)(ii) | (i) | Sch3:2(a)(i)
Sch3:2(b)(ii) | (i) | Sch3:2(b)(i)
Sch3:2(c) | (a)(i) | Sch3:2(a)(i)
Sch3:2(c) | (ii) | Sch3:2(a)(ii)
Sch3:2(d) | (b)(i) | Sch3:2(b)(i)
Sch3:2(d) | (ii) | Sch3:2(b)(ii)
Sch3:2(e)(ii) | (i) | Sch3:2(e)(i)
Sch3:2(f)(ii) | (i) | Sch3:2(f)(i)
Sch3:2(g) | (e)(i) | Sch3:2(e)(i)
Sch3:2(g) | (ii) | Sch3:2(e)(ii)
Sch3:2(h) | (f)(i) | Sch3:2(f)(i)
Sch3:2(h) | (ii) | Sch3:2(f)(ii)
Sch3:3 | 2(a) | Sch3:2(a)
Sch3:3 | (d) | Sch3:2(d)
Sch3:4 | 2(e) | Sch3:2(e)
Sch3:4 | (f) | Sch3:2(f)
2(b) | 3 | 3
2(b) | 53 | 53
2(b) | (a) | 2(a)
2(c) | 4 | Part4
2(c) | 51 | 51
2(b) | 5 | Part5
3(2) | First | Sch1
8(2)(b) | (1) | 8(1)
8(3) | (2) | 8(2)
8(3) | 8 | Part8
8(4) | (2) | 8(2)
10(2) | (1) | 10(1)
18(1)(b) | 50(1) | 50(1)
18(3) | (1)(d) | 18(1)(d)
19(1) | 25 | 25
19(1)(c) | 20 | 20
19(2) | (1)(b) | 19(1)(b)
20(2)(b) | 18(1)(c) | 18(1)(c)
20(2)(c) | 27 | 27
23(3) | (1) | 23(1)
24(1)(b) | (a) | 24(1)(a)
24(2) | (1) | 24(1)
26(1)(b) | 27 | 27
26(2)(a) | 19(1)(a) | 19(1)(a)
26(2)(c) | (b) | 26(2)(b)
26(3) | (2) | 26(2)
28(3) | 34 | 34
28(3) | (2) | 28(2)
29 | 28 | 28
30(1) | 28(3) | 28(3)
30(1)(j)(iii) | 36 | 36
30(1)(j)(iv) | 37 | 37
30(1)(j)(v) | (e) | 30(1)(e)
30(2) | (1)(j) | 30(1)(j)
32(2) | (1) | 32(1)
32(4) | (3) | 32(3)
33(1) | 32(1) | 32(1)
33(1) | 32(1) | 32(1)
33(1) | (2) | 32(2)
33(1) | 32(4) | 32(4)
33(2) | (1) | 33(1)
33(2)(a) | 32(1) | 32(1)
33(3) | 40 | 40
33(4) | (1) | 33(1)
34(1) | 5 | Part5
34(2) | 5 | Part5
34(3) | 5 | Part5
34(5) | 5 | Part5
35(1) | 5 | Part5
35(5) | (4) | 35(4)
36(2) | (1) | 36(1)
37(2) | (1) | 37(1)
37(3) | (1) | 37(1)
37(3)(b) | (a)(ii) | 37(3)(a)(ii)
38(2) | (1) | 38(1)
38(3) | (2)(b) | 38(2)(b)
38(4)(a) | (3)(a) | 38(3)(a)
38(4)(b) | (3)(b) | 38(3)(b)
38(5)(a) | 40(1) | 40(1)
38(6) | (2)(b) | 38(2)(b)
38(6) | (2) | 38(2)
39(1) | (2) | 39(2)
39(1)(e) | 36 | 36
39(1)(f) | 37 | 37
39(2) | (1)(i) | 39(1)(i)
39(2) | (1)(b) | 39(1)(b)
40(1)(a) | 28(3) | 28(3)
40(1)(b) | 30(1)(e) | 30(1)(e)
40(1)(c) | 32(4) | 32(4)
40(1)(c) | 33(1) | 33(1)
40(1)(c) | 39(1)(g) | 39(1)(g)
40(1)(c) | (h) | 39(1)(h)
40(1)(c) | (i) | 39(1)(i)
40(1)(d) | 36 | 36
40(1)(e) | 37 | 37
40(1)(e) | 38(4) | 38(4)
41(1)(a) | 47 | 47
41(1)(a) | 48 | 48
41(1)(b) | 47 | 47
41(1)(b) | 48 | 48
41(2)(a) | 47 | 47
41(2)(a) | 48 | 48
41(2)(b) | 47 | 47
41(2)(b) | 48 | 48
41(3)(a) | 43 | 43
41(4)(a) | 45 | 45
41(5)(a) | 43 | 43
41(5)(b) | 45 | 45
41(7) | (1) | 41(1)
41(7) | (2) | 41(2)
41(7) | (3) | 41(3)
41(7) | (4) | 41(4)
41(9) | 47(5) | 47(5)
41(10) | (1) | 41(1)
41(10) | (7) | 41(7)
41(10)(c) | (b) | 41(10)(b)
42(2)(a) | 43 | 43
42(2)(a) | 45 | 45
42(2)(a) | 47 | 47
42(2)(a) | 48 | 48
42(3) | (2) | 42(2)
42(4) | (2) | 42(2)
42(5) | (2) | 42(2)
42(7) | (6) | 42(6)
43(1) | (4) | 43(4)
43(1) | (8) | 43(8)
43(5) | (1) | 43(1)
43(6) | (1) | 43(1)
43(7) | (6) | 43(6)
43(7) | (1) | 43(1)
43(8) | (1) | 43(1)
44(3) | (2)(b) | 44(2)(b)
45(1) | (5) | 45(5)
45(1) | (9) | 45(9)
45(2) | (1) | 45(1)
45(6) | (1) | 45(1)
45(7) | (1) | 45(1)
45(8) | (7) | 45(7)
45(8) | (1) | 45(1)
45(9) | (1) | 45(1)
46(3) | (2)(b) | 46(2)(b)
47(2)(b) | 49 | 49
47(3) | (1) | 47(1)
47(3)(b) | 48(5)(b) | 48(5)(b)
47(3)(b) | (c) | 48(5)(c)
47(3)(b) | (d) | 48(5)(d)
47(4) | (3) | 47(3)
47(4) | 48 | 48
47(5) | (7) | 47(7)
47(5) | (3)(b) | 47(3)(b)
47(5) | 48 | 48
47(5)(a) | (3)(b) | 47(3)(b)
47(5)(a) | 48(5) | 48(5)
47(5)(e) | (6)(b) | 47(6)(b)
47(5)(e) | (3)(b) | 47(3)(b)
47(5)(e) | 50 | 50
47(6) | (7) | 47(7)
47(6) | (3)(b) | 47(3)(b)
47(7) | (5) | 47(5)
47(7) | (6) | 47(6)
47(7)(b) | (5) | 47(5)
47(7)(b) | (6) | 47(6)
47(8)(b) | (5) | 47(5)
47(9) | (5) | 47(5)
47(9) | (6) | 47(6)
48(1)(a)(ii) | 47 | 47
48(1)(a)(iii) | 47 | 47
48(2) | 47(2) | 47(2)
48(2) | 49 | 49
48(3) | (1) | 48(1)
48(4) | (1) | 48(1)
48(4)(a)(i) | 47(3) | 47(3)
48(4)(a)(ii) | 47(3) | 47(3)
48(5) | (4) | 48(4)
48(6) | (5) | 48(5)
48(6)(a) | (7) | 48(7)
49(1) | 47 | 47
49(1) | 48 | 48
49(1) | Third | Sch3
49(2) | 47 | 47
49(2) | 48 | 48
49(2) | Third | Sch3
49(3) | (2) | 49(2)
49(3) | (2)(b) | 49(2)(b)
49(3) | 47 | 47
50(1)(a) | 47 | 47
50(1)(b) | 48 | 48
50(2) | (1) | 50(1)
50(2) | 47 | 47
50(2) | 48 | 48
50(3)(a) | 47 | 47
50(3)(a) | 48 | 48
50(4) | (1) | 50(1)
50(4) | 47 | 47
50(4) | 48 | 48
50(5) | 73(2)(d) | 73(2)(d)
50(6) | (1) | 50(1)
51(3) | (5) | 51(5)
51(4) | (5) | 51(5)
51(4) | (3) | 51(3)
51(5) | 53 | 53
53(2) | 51(5) | 51(5)
53(3) | (1) | 53(1)
53(4) | (3) | 53(3)
53(5)(b) | (4)(a) | 53(4)(a)
53(5)(b) | (3) | 53(3)
53(6) | (5) | 53(5)
53(7) | (5) | 53(5)
53(8) | (5) | 53(5)
53(8) | 54 | 54
53(8) | 67 | 67
54(2) | (1) | 54(1)
54(3) | (2) | 54(2)
54(3)(a) | (1) | 54(1)
54(4) | 53 | 53
54(5) | 53 | 53
55(1) | 54 | 54
55(3)(e) | 54 | 54
55(4) | (10) | 55(10)
55(4) | (3) | 55(3)
55(4) | 54 | 54
55(5) | (10) | 55(10)
55(5) | 54 | 54
55(5) | (3) | 55(3)
55(6) | (10) | 55(10)
55(6) | 54 | 54
55(6) | (4) | 55(4)
55(7)(b) | 54 | 54
55(8) | (10) | 55(10)
55(8) | 54 | 54
55(8) | (7) | 55(7)
55(8)(b) | (7)(a) | 55(7)(a)
55(8)(c) | (7)(b) | 55(7)(b)
55(9) | 54 | 54
55(10) | 54 | 54
55(10)(a) | (3) | 55(3)
55(10)(a) | (7) | 55(7)
55(10)(c) | (4) | 55(4)
56(3) | (1) | 56(1)
56(3) | (2) | 56(2)
56(4) | (1) | 56(1)
56(4)(a) | (1) | 56(1)
56(5) | (2) | 56(2)
56(5)(a) | (2) | 56(2)
57(2) | (1) | 57(1)
58(2) | (1) | 58(1)
58(3) | (2) | 58(2)
59(5)(b)(i) | (a) | 59(5)(a)
59(5)(d) | (c) | 59(5)(c)
60(5) | (4) | 60(4)
60(7) | (4) | 60(4)
60(9) | (8) | 60(8)
60(10) | (8) | 60(8)
60(12) | (8) | 60(8)
63(2) | (1) | 63(1)
64 | 28(1) | 28(1)
65(2) | (1) | 65(1)
71(2) | (1) | 71(1)
72(1) | Third | Sch3
72(2) | (1) | 72(1)
73(2) | (1) | 73(1)
73(2)(d) | 50 | 50
73(2)(e) | 50 | 50
73(2)(i) | 67 | 67
73(2)(j) | 55 | 55"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
2(d) | 4(1) | 4(1)
2(b) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Road Traffic Act 1961. -/
noncomputable def toRoadTrafficAct : Tree Ref := refs% "
2(b)(ii) | Second | Sch2"

theorem toRoadTrafficAct_checked : Checked provisions RoadTrafficAct.provisions toRoadTrafficAct .nil :=
  checked RoadTrafficAct.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
7 | 5 | 5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
16 | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
21(2) | 13 | 13"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

/-- To Rapid Transit Systems Act 1995. -/
noncomputable def toRapidTransitSystemsAct : Tree Ref := refs% "
32(1) | 3 | Part3"

theorem toRapidTransitSystemsAct_checked : Checked provisions RapidTransitSystemsAct.provisions toRapidTransitSystemsAct .nil :=
  checked RapidTransitSystemsAct.sorted (by decide +kernel)

/-- To Competition Act 2004. -/
noncomputable def toCompetitionAct : Tree Ref := refs% "
44(7) | Third | Sch3
46(6) | Third | Sch3"

theorem toCompetitionAct_checked : Checked provisions CompetitionAct.provisions toCompetitionAct .nil :=
  checked CompetitionAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
60(1) | 6 | 6"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
54(3)(b) | 24C(5) | earlierVersion
56(4)(b) | 24D | earlierVersion
56(5)(b) | 24D | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨795, 275, 0, 3, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toLimitedLiabilityPartnershipsAct.size + toRoadTrafficAct.size + toPublicSectorGovernanceAct.size + toInterpretationAct.size + toFinancialProcedureAct.size + toRapidTransitSystemsAct.size + toCompetitionAct.size + toCompaniesAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toRoadTrafficAct_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toInterpretationAct_checked
#print axioms toFinancialProcedureAct_checked
#print axioms toRapidTransitSystemsAct_checked
#print axioms toCompetitionAct_checked
#print axioms toCompaniesAct_checked

end Law.PublicTransportCouncilAct
