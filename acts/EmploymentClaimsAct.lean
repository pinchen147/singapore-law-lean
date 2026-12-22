import Law
import Tables.EmploymentClaimsAct
import Tables.ChildDevelopmentCoSavingsAct
import Tables.EmploymentAct
import Tables.RetirementAndReEmploymentAct
import Tables.IndustrialRelationsAct
import Tables.StateCourtsAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.LegalProfessionAct
import Tables.SupremeCourtOfJudicatureAct
/-! Employment Claims Act 2016. 2020 Revised Edition. 358 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.EmploymentClaimsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2(1) | 2(1)
Sch1 | 12(2)(c) | 12(2)(c)
Sch1 | 16(3) | 16(3)
Sch1 | (4) | 16(4)
Sch1 | 32(1) | 32(1)
Sch2 | 2(1) | 2(1)
Sch2 | 12(2)(c) | 12(2)(c)
Sch2 | 16(3) | 16(3)
Sch2 | (4) | 16(4)
Sch2 | 32(1) | 32(1)
Sch3 | 2(1) | 2(1)
Sch3 | 32(1) | 32(1)
Sch4 | 21(2) | 21(2)
Sch4 | 32(1) | 32(1)
2(1)(a) | 2 | Part2
2(1)(a) | 6(2) | 6(2)
2(1)(a) | 7(7)(a) | 7(7)(a)
2(1)(b) | 2 | Part2
2(1)(c) | 2 | Part2
2(1)(c) | 10(1) | 10(1)
2(1)(c) | 2 | Part2
2(1)(c) | First | Sch1
2(1)(c) | Second | Sch2
2(1)(c) | 9(1)(a) | 9(1)(a)
2(1)(c) | 9(5) | 9(5)
2(1)(c) | 35 | 35
2(1)(c) | Third | Sch3
3(2)(f) | (a) | 3(2)(a)
3(2)(f) | (b) | 3(2)(b)
3(2)(f) | (c) | 3(2)(c)
3(2)(f) | (d) | 3(2)(d)
3(2)(f) | (e) | 3(2)(e)
3(3)(a) | (b) | 3(3)(b)
3(3)(a) | (c) | 3(3)(c)
3(3)(a)(i) | 12(2) | 12(2)
3(3)(a)(i) | (3) | 12(3)
3(3)(a)(i) | (4) | 12(4)
3(3)(a)(ii) | (2) | 3(2)
3(3)(b)(i) | (a) | 3(3)(a)
3(3)(c)(ii) | 16 | 16
3(4)(a)(i) | (2) | 3(2)
3(4)(a)(i) | (3) | 3(3)
3(4)(a)(ii) | 12(7) | 12(7)
3(4)(b) | (3)(d) | 3(3)(d)
3(4)(c) | (3)(d) | 3(3)(d)
3(6) | 34 | 34
3(6)(c) | (3)(b)(ii) | 3(3)(b)(ii)
3(6)(d) | (3)(d) | 3(3)(d)
3(6)(e) | (4)(c) | 3(4)(c)
3(6)(f) | (4)(a) | 3(4)(a)
3(6)(f) | (b) | 3(4)(b)
3(7)(a) | (2)(f) | 3(2)(f)
3(7)(b) | (2)(g) | 3(2)(g)
3(7)(c) | (3)(a)(ii) | 3(3)(a)(ii)
4(1) | 3(5) | 3(5)
4(1) | 7(5)(b)(ii) | 7(5)(b)(ii)
4(1) | 22(8) | 22(8)
4(2) | (1) | 4(1)
4(4) | (3) | 4(3)
4(4)(a) | (5)(a) | 4(5)(a)
4(4)(a) | (b) | 4(5)(b)
4(4)(a) | (c) | 4(5)(c)
4(4)(b) | (5)(a) | 4(5)(a)
4(4)(b) | (b) | 4(5)(b)
4(4)(b) | (c) | 4(5)(c)
4(5) | (4) | 4(4)
4(6) | 34 | 34
5(1) | (2) | 5(2)
5(1) | (3) | 5(3)
5(2)(e) | 34 | 34
5(3) | 34 | 34
5(4) | (2)(e) | 5(2)(e)
5(4) | (3) | 5(3)
5(4) | 34 | 34
6(3) | (2) | 6(2)
7(1)(a) | 33 | 33
7(1)(b) | 12(7)(a) | 12(7)(a)
7(1)(c) | 12(7)(b) | 12(7)(b)
7(2) | 33 | 33
7(4) | 33 | 33
7(5) | (4) | 7(4)
7(5) | (6) | 7(6)
7(6) | (5) | 7(5)
7(7) | (5)(b)(i) | 7(5)(b)(i)
7(7) | (5)(b)(ii) | 7(5)(b)(ii)
7(7)(b) | (a) | 7(7)(a)
7(8) | (7) | 7(7)
7(9) | (5)(b)(i) | 7(5)(b)(i)
7(9) | (5)(b)(ii) | 7(5)(b)(ii)
9(1)(b) | (5) | 9(5)
9(2) | (1)(a) | 9(1)(a)
9(3) | (1)(a) | 9(1)(a)
9(4) | (3) | 9(3)
9(4) | (1)(a) | 9(1)(a)
9(6) | (1)(a) | 9(1)(a)
9(6) | (5) | 9(5)
11(3) | 33 | 33
12(1) | (2) | 12(2)
12(1) | (7) | 12(7)
12(2)(c)(i) | First | Sch1
12(2)(c)(i) | Second | Sch2
12(2)(c)(ii) | First | Sch1
12(2)(c)(ii) | Second | Sch2
12(8) | 34 | 34
12(8)(c) | (2)(c)(ii) | 12(2)(c)(ii)
12(8)(d) | (6) | 12(6)
12(8)(e) | (7)(a) | 12(7)(a)
12(8)(e) | (b) | 12(7)(b)
13(2)(a)(i) | 33 | 33
13(2)(b)(ii)(A) | 33 | 33
13(2)(b)(iii) | 33 | 33
15(1)(a) | 12(7)(a) | 12(7)(a)
15(1)(b) | 12(7)(b) | 12(7)(b)
15(2)(a) | 12(7) | 12(7)
16(3) | First | Sch1
16(3) | Second | Sch2
16(4) | First | Sch1
16(4) | Second | Sch2
16(9) | 2 | Part2
17(2) | (1) | 17(1)
17(2) | 33 | 33
17(3) | (1) | 17(1)
17(4) | (1) | 17(1)
18(1) | (2) | 18(2)
18(1) | (3) | 18(3)
18(1) | (4) | 18(4)
18(1) | (5) | 18(5)
18(2) | 33 | 33
18(5) | 34 | 34
18(5) | (4) | 18(4)
18(6) | (1) | 18(1)
19(1) | (2) | 19(2)
19(1) | (3) | 19(3)
19(2)(e) | 34 | 34
19(3) | 34 | 34
19(4) | (2)(e) | 19(2)(e)
19(4) | (3) | 19(3)
19(4) | 34 | 34
20(7)(b) | 34(1) | 34(1)
21(2) | Fourth | Sch4
21(3) | (4) | 21(4)
21(6) | (5) | 21(5)
22(2) | (1)(c) | 22(1)(c)
22(2)(b) | 2 | Part2
22(3) | (1) | 22(1)
22(4) | (1)(a) | 22(1)(a)
22(4) | 12(7)(a) | 12(7)(a)
22(5) | (1)(a) | 22(1)(a)
22(5) | 12(7)(b) | 12(7)(b)
22(6)(a) | (1)(a) | 22(1)(a)
22(6)(a) | (1)(c) | 22(1)(c)
22(6)(b) | (1)(a) | 22(1)(a)
22(6)(b) | (1)(c) | 22(1)(c)
22(6)(b) | (1)(a) | 22(1)(a)
22(6)(b) | (1)(c) | 22(1)(c)
22(8) | (1) | 22(1)
22(8) | 2 | Part2
22(8) | 2 | Part2
22(9) | (8) | 22(8)
22(9) | 2 | Part2
22(11) | (10) | 22(10)
22(12) | (1) | 22(1)
23(1) | 22(1) | 22(1)
23(3) | 22(1) | 22(1)
23(3) | 22(10)(a) | 22(10)(a)
23(3) | (d) | 22(10)(d)
23(3)(a) | 22(10) | 22(10)
23(3)(b) | 22(10) | 22(10)
23(3)(b) | 22(10) | 22(10)
23(4)(a) | (2) | 23(2)
23(4)(b) | (3)(a) | 23(3)(a)
23(4)(b) | 22(10) | 22(10)
23(4)(c) | (3)(b) | 23(3)(b)
24(1) | 22(1) | 22(1)
24(4) | (2) | 24(2)
24(4)(a) | 23(2) | 23(2)
25(4)(b) | 34(1) | 34(1)
29(1) | 4 | 4
29(1) | 18 | 18
29(1) | 2 | Part2
29(1)(f) | 34 | 34
29(2) | 18 | 18
29(3)(b) | 34 | 34
32(2) | (1) | 32(1)
33(1)(a)(i)(A) | 7(2) | 7(2)
33(1)(a)(i)(A) | 7(1) | 7(1)
33(1)(a)(i)(B) | 7(4) | 7(4)
33(1)(a)(i)(B) | 7(1) | 7(1)
33(1)(a)(i)(D) | 17(1) | 17(1)
33(1)(a)(i)(E) | 23 | 23
33(1)(a)(i)(E) | 22(1) | 22(1)
33(1)(a)(i)(F) | 23(2) | 23(2)
33(1)(a)(i)(F) | 22(1) | 22(1)
33(1)(a)(i)(G) | 24 | 24
33(1)(a)(i)(G) | 22(1) | 22(1)
33(1)(c) | (a) | 33(1)(a)
33(2) | (1) | 33(1)
33(2)(r) | 22(2) | 22(2)
34(1)(e) | 3 | Part3
34(1)(e) | 33 | 33
34(2) | 33 | 33
35(2) | 20(7) | 20(7)
35(2) | 25(4) | 25(4)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Child Development Co-Savings Act 2001. -/
noncomputable def toChildDevelopmentCoSavingsAct : Tree Ref := refs% "
Sch2:1 | 9(1) | 9(1)
Sch2:1 | (1A) | 9(1A)
Sch2:1 | (1B) | 9(1B)
Sch2:1 | (2) | 9(2)
Sch2:2 | 12AA(1) | 12AA(1)
Sch2:2 | (2) | 12AA(2)
Sch2:2 | (4) | 12AA(4)
Sch2:3 | 12B(1) | 12B(1)
Sch2:3 | (9) | 12B(9)
Sch2:4 | 12B(1A) | 12B(1A)
Sch2:4 | (9) | 12B(9)
Sch2:5 | 12E(1) | 12E(1)
Sch2:5 | (2) | 12E(2)
Sch2:6 | 12H(1) | 12H(1)
Sch2:6 | (2) | 12H(2)
Sch3:3 | 12(1) | 12(1)
27(2)(d) | 12(1) | 12(1)"

theorem toChildDevelopmentCoSavingsAct_checked : Checked provisions ChildDevelopmentCoSavingsAct.provisions toChildDevelopmentCoSavingsAct .nil :=
  checked ChildDevelopmentCoSavingsAct.sorted (by decide +kernel)

/-- To Employment Act 1968. -/
noncomputable def toEmploymentAct : Tree Ref := refs% "
Sch2:13 | 11(1) | 11(1)
Sch2:14 | 11(1) | 11(1)
Sch2:15 | 16 | 16
Sch2:15 | 13(1) | 13(1)
Sch2:16 | 16 | 16
Sch2:16 | 13(2) | 13(2)
Sch2:17 | 21 | 21
Sch2:17 | 22 | 22
Sch2:17 | 23 | 23
Sch2:18 | 26 | 26
Sch2:19 | 37(2) | 37(2)
Sch2:20 | 37(3) | 37(3)
Sch2:21 | 38(4) | 38(4)
Sch2:22 | 40 | 40
Sch2:22 | 40(4) | 40(4)
Sch2:23 | 88A(1) | 88A(1)
Sch2:23 | (2) | 88A(2)
Sch2:23 | (6) | 88A(6)
Sch2:23 | (7) | 88A(7)
Sch2:24 | 57 | 57
Sch2:24 | 63 | 63
Sch2:25 | 65 | 65
Sch2:26 | 76(1) | 76(1)
Sch2:26 | (1A) | 76(1A)
Sch2:26 | (3) | 76(3)
Sch2:27 | 80(4) | 80(4)
Sch2:27 | 79(1) | 79(1)
Sch2:27 | (2) | 79(2)
Sch2:28 | 87A(1) | 87A(1)
Sch2:28 | (5) | 87A(5)
Sch2:29 | 88(1) | 88(1)
Sch2:30 | 88(4) | 88(4)
Sch2:31 | 88(4A) | 88(4A)
Sch2:32 | 89(1) | 89(1)
Sch2:32 | (2) | 89(2)
Sch2:32 | 89(1) | 89(1)
Sch2:32 | (2) | 89(2)
Sch3:1 | 14(2) | 14(2)
Sch3:2 | 84(2) | 84(2)
Sch3:2 | 84(1)(a) | 84(1)(a)
Sch3:2 | (b) | 84(1)(b)
Sch3:2 | (c) | 84(1)(c)
Sch3:3 | 84(2) | 84(2)
Sch3:3 | 84(1)(a) | 84(1)(a)
Sch3:3 | (b) | 84(1)(b)
Sch3:3 | (c) | 84(1)(c)
Sch4:1 | 95 | 95
Sch4:1 | 95A | 95A
Sch4:1 | 96 | 96
2(1)(c) | 115(2A) | 115(2A)
2(1)(e) | 3(3) | 3(3)
2(1)(b) | 3(1) | 3(1)
2(1)(c) | 2(1) | 2(1)
2(1)(c) | 2(1) | 2(1)
2(3) | 3(1) | 3(1)
3(2)(a) | 65 | 65
3(2)(a) | 65(2A) | 65(2A)
3(2)(a) | 65(2B) | 65(2B)
3(2)(d) | 14(2) | 14(2)
3(2)(e) | 84(2) | 84(2)
4(5)(c) | 65 | 65
12(2)(b) | 65 | 65
16(1)(b) | 119 | 119
16(1)(b) | 115 | 115
18(3) | 3(2) | 3(2)
27(2)(a) | 14(1) | 14(1)
27(2)(a) | 14(2) | 14(2)
27(2)(c) | 84(1)(a) | 84(1)(a)
27(2)(c) | (b) | 84(1)(b)
27(2)(c) | (c) | 84(1)(c)
27(2)(c) | 84(2) | 84(2)
27(2)(d) | 84(1)(a) | 84(1)(a)
27(2)(d) | (b) | 84(1)(b)
27(2)(d) | (c) | 84(1)(c)
27(2)(d) | 84(2) | 84(2)"

theorem toEmploymentAct_checked : Checked provisions EmploymentAct.provisions toEmploymentAct .nil :=
  checked EmploymentAct.sorted (by decide +kernel)

/-- To Retirement and Re-Employment Act 1993. -/
noncomputable def toRetirementAndReEmploymentAct : Tree Ref := refs% "
Sch2:45 | 7C(1) | 7C(1)
2(1)(d) | 8A(5) | 8A(5)
2(1)(e) | 2(1) | 2(1)
2(1)(c) | 11B | 11B
3(2)(b) | 8A(3) | 8A(3)
3(2)(c) | 8B(7) | 8B(7)
3(2)(c) | 8B(8) | 8B(8)
16(3)(a)(ii) | 8(1) | 8(1)
16(4)(a)(ii) | 8(1) | 8(1)
16(7) | 8B(1) | 8B(1)
16(7)(a) | 8B(7) | 8B(7)
16(8) | 8B(1) | 8B(1)
16(8)(a) | 8B(7) | 8B(7)
16(9) | 7(1) | 7(1)"

theorem toRetirementAndReEmploymentAct_checked : Checked provisions RetirementAndReEmploymentAct.provisions toRetirementAndReEmploymentAct .nil :=
  checked RetirementAndReEmploymentAct.sorted (by decide +kernel)

/-- To Industrial Relations Act 1960. -/
noncomputable def toIndustrialRelationsAct : Tree Ref := refs% "
2(1)(b) | 30H(6) | 30H(6)
2(1)(e) | 3 | 3
2(1)(c) | 30F | 30F
7(9) | 30H(3) | 30H(3)
7(9) | (9) | 30H(9)
7(9) | 30H(2) | 30H(2)
16(3)(a)(i) | 35(3) | 35(3)
16(4)(a)(i) | 35(3) | 35(3)
16(5)(a) | 35(3) | 35(3)
16(6)(a) | 35(3) | 35(3)"

theorem toIndustrialRelationsAct_checked : Checked provisions IndustrialRelationsAct.provisions toIndustrialRelationsAct .nil :=
  checked IndustrialRelationsAct.sorted (by decide +kernel)

/-- To State Courts Act 1970. -/
noncomputable def toStateCourtsAct : Tree Ref := refs% "
2(1)(c) | 4 | 4
8 | 4 | 4"

theorem toStateCourtsAct_checked : Checked provisions StateCourtsAct.provisions toStateCourtsAct .nil :=
  checked StateCourtsAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
5(5) | 2(1) | 2(1)
19(5) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Legal Profession Act 1966. -/
noncomputable def toLegalProfessionAct : Tree Ref := refs% "
9(2) | 2(1) | 2(1)"

theorem toLegalProfessionAct_checked : Checked provisions LegalProfessionAct.provisions toLegalProfessionAct .nil :=
  checked LegalProfessionAct.sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
33(1) | 80(3) | 80(3)"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch2:6 | Regulations 2008 | subsidiary
Sch2:7 | regulation 4(1) | subsidiary
Sch2:7 | Regulations 2008 | subsidiary
Sch2:8 | regulation 5(1) | subsidiary
Sch2:8 | Regulations 2008 | subsidiary
Sch2:9 | regulation 5A(1) | subsidiary
Sch2:9 | Regulations 2008 | subsidiary
Sch2:10 | regulation 7(1) | subsidiary
Sch2:10 | Regulations 2008 | subsidiary
Sch2:11 | regulation 8(1) | subsidiary
Sch2:11 | Regulations 2008 | subsidiary
Sch2:12 | regulation 9(1) | subsidiary
Sch2:12 | Regulations 2008 | subsidiary
Sch2:33 | regulation 4(1) | subsidiary
Sch2:34 | regulation 4(2) | subsidiary
Sch2:35 | regulation 5(1) | subsidiary
Sch2:36 | regulation 6(1) | subsidiary
Sch2:37 | regulation 6(2) | subsidiary
Sch2:38 | regulation 6(2A) | subsidiary
Sch2:39 | regulation 6(4) | subsidiary
Sch2:40 | regulation 7(1) | subsidiary
Sch2:41 | regulation 7(3) | subsidiary
Sch2:42 | regulation 8(1) | subsidiary
Sch2:43 | regulation 8A(1) | subsidiary
Sch2:44 | regulation 9(1) | subsidiary
Sch4:2 | 6A | subsidiary
Sch4:2 | IV | subsidiary
Sch4:2 | Fourth | subsidiary
Sch4:2 | Regulations 2012 | subsidiary
Sch4:3 | 5 | subsidiary
Sch4:3 | II | subsidiary
Sch4:3 | Fifth | subsidiary
Sch4:3 | Regulations 2012 | subsidiary"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨507, 325, 0, 33, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toChildDevelopmentCoSavingsAct.size + toEmploymentAct.size + toRetirementAndReEmploymentAct.size + toIndustrialRelationsAct.size + toStateCourtsAct.size + toLimitedLiabilityPartnershipsAct.size + toLegalProfessionAct.size + toSupremeCourtOfJudicatureAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toChildDevelopmentCoSavingsAct_checked
#print axioms toEmploymentAct_checked
#print axioms toRetirementAndReEmploymentAct_checked
#print axioms toIndustrialRelationsAct_checked
#print axioms toStateCourtsAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toLegalProfessionAct_checked
#print axioms toSupremeCourtOfJudicatureAct_checked

end Law.EmploymentClaimsAct
