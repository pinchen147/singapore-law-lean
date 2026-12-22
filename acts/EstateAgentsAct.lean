import Law
import Tables.EstateAgentsAct
import Tables.CompaniesAct
import Tables.PublicSectorGovernanceAct
import Tables.InterpretationAct
import Tables.CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct
import Tables.ComputerMisuseAct
/-! Estate Agents Act 2010. 2020 Revised Edition. 223 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.EstateAgentsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 8(2) | 8(2)
Sch | 71(1) | 71(1)
Sch:8(d) | 6 | Sch:6
Sch:8(e) | 5 | Sch:5
Sch:9 | 11 | Sch:11
Sch:14(1) | (2) | Sch:14(2)
3(1)(h) | 57 | 57
3(1)(h) | 6 | 6
3(1)(h) | 51(4) | 51(4)
3(1)(h) | 51(1) | 51(1)
3(1)(h) | (3) | 3(3)
3(1)(b) | (3) | 3(3)
3(1)(b) | 33 | 33
3(1)(b) | 45 | 45
3(1)(b) | 38 | 38
3(1)(b) | 36 | 36
3(1)(b) | 34 | 34
3(1)(b) | 34 | 34
4(1)(b) | 3 | 3
4(1)(e) | 3 | 3
4(1)(g) | (f) | 4(1)(f)
4(2) | (1) | 4(1)
4(2)(b) | (a) | 4(2)(a)
8(2) | The Schedule | Sch
9(2) | (1) | 9(1)
10(2) | (1) | 10(1)
12(3) | (1) | 12(1)
12(4) | (1) | 12(1)
12(5)(c) | (1) | 12(1)
12(6) | (5) | 12(5)
14(2) | (1) | 14(1)
18(3) | (2) | 18(2)
19(1) | (2) | 19(2)
28(2) | (1) | 28(1)
29(2) | (1) | 29(1)
29(3) | (1) | 29(1)
32A(1) | 30 | 30
32A(1) | 31 | 31
32A(1)(a) | 33 | 33
32A(1)(a) | 49(6)(a) | 49(6)(a)
32A(1)(a) | 52(3) | 52(3)
32A(1)(a) | 66(3)(a) | 66(3)(a)
32A(1)(b) | 33 | 33
32A(2) | 32 | 32
32A(2)(a) | 49(6)(a) | 49(6)(a)
32A(2)(a) | 52(3) | 52(3)
32A(2)(a) | 66(3)(a) | 66(3)(a)
33(2) | (1) | 33(1)
34(2) | (1) | 34(1)
34(2) | (1) | 34(1)
35A(1) | 5 | Part5
35A(2) | 5 | Part5
35A(4)(b)(i) | 49(1) | 49(1)
35A(4)(b)(ii) | 49(2) | 49(2)
35A(4)(c)(i) | 49(11) | 49(11)
35A(4)(c)(i)(A) | 49(6) | 49(6)
35A(4)(c)(i)(B) | 49(6) | 49(6)
35A(4)(c)(i)(B) | 59(1) | 59(1)
35A(4)(c)(i)(B) | 59(2) | 59(2)
35A(4)(c)(i)(C) | 49(6) | 49(6)
35A(4)(c)(i)(C) | 59(1) | 59(1)
35A(4)(c)(i)(C)(CB) | 59(5)(a) | 59(5)(a)
35A(4)(c)(i)(C)(CC) | 59(5)(b) | 59(5)(b)
35A(4)(c)(ii) | 49(11) | 49(11)
35A(4)(c)(ii)(A) | 52(1)(a) | 52(1)(a)
35A(4)(c)(ii)(B) | 52(3) | 52(3)
35A(4)(c)(ii)(B) | (4) | 52(4)
35A(4)(c)(ii)(B) | (5) | 52(5)
35A(4)(c)(ii)(B) | (6) | 52(6)
35A(4)(c)(ii)(B) | 59(1) | 59(1)
35A(4)(c)(ii)(B) | 59(2) | 59(2)
35A(4)(c)(ii)(C) | 52(3) | 52(3)
35A(4)(c)(ii)(C) | (4) | 52(4)
35A(4)(c)(ii)(C) | (5) | 52(5)
35A(4)(c)(ii)(C) | (6) | 52(6)
35A(4)(c)(ii)(C) | 59(1) | 59(1)
35A(4)(c)(ii)(C)(CB) | 59(5)(a) | 59(5)(a)
35A(4)(c)(ii)(C)(CC) | 59(5)(b) | 59(5)(b)
36(3)(aa) | 43A(5) | 43A(5)
36(3)(ba) | 49(6)(b) | 49(6)(b)
36(3)(ba) | 66(3)(b) | 66(3)(b)
36(4) | (1) | 36(1)
36(7) | (6) | 36(6)
36(8) | (6) | 36(6)
37(1) | (5) | 37(5)
37(4) | (3) | 37(3)
37(5) | (1) | 37(1)
37(6) | (3) | 37(3)
38(2) | (1) | 38(1)
38(4) | (1) | 38(1)
38(5)(b) | (1) | 38(1)
39(2) | (1) | 39(1)
39(2) | (1) | 39(1)
41(3) | (1) | 41(1)
41(3) | (2) | 41(2)
42(2) | (1) | 42(1)
43(5) | (1) | 43(1)
43(5) | (2) | 43(2)
43(5) | (3) | 43(3)
43(5) | (4) | 43(4)
43(6) | (1) | 43(1)
43(6) | (2) | 43(2)
43(6) | (3) | 43(3)
43(6) | (4) | 43(4)
43(6) | (5) | 43(5)
43A(2) | (1) | 43A(1)
43A(3) | (1) | 43A(1)
43A(3) | (2) | 43A(2)
43A(4) | (1) | 43A(1)
44(1) | (4) | 44(4)
44(2) | (4) | 44(4)
44(2) | (1) | 44(1)
44(3) | (1) | 44(1)
44(4) | 72 | 72
44(4) | (1) | 44(1)
44(4) | (2) | 44(2)
44C(1)(a) | 44B(1) | 44B(1)
44C(1)(a) | (2) | 44B(2)
44C(1)(b) | 44B(1) | 44B(1)
44C(1)(b) | (2) | 44B(2)
44C(1)(c) | (a) | 44C(1)(a)
44C(1)(c) | (b) | 44C(1)(b)
44C(2) | (1) | 44C(1)
44C(3) | (1) | 44C(1)
46(2) | (1)(c) | 46(1)(c)
46(3) | (1)(c) | 46(1)(c)
46(4) | (1)(d) | 46(1)(d)
47(2) | (1)(a) | 47(1)(a)
49(4) | (1) | 49(1)
49(4) | (2) | 49(2)
49(4) | 50 | 50
49(5) | 50(3) | 50(3)
49(6) | (7) | 49(7)
49(6) | (8) | 49(8)
49(6) | (9) | 49(9)
49(6) | (10) | 49(10)
49(6) | (11) | 49(11)
49(6) | 50(3) | 50(3)
49(7) | (6) | 49(6)
49(8) | (7) | 49(7)
49(8) | (6) | 49(6)
49(9) | (8) | 49(8)
49(9) | (6) | 49(6)
49(10) | 59 | 59
49(10) | (6) | 49(6)
49(10) | (9) | 49(9)
49(11) | (6) | 49(6)
50(1) | 49 | 49
50(2) | (1) | 50(1)
50(3) | 52 | 52
50(4) | (5) | 50(5)
50(5) | (4) | 50(4)
51(4) | 49 | 49
52(3) | (12) | 52(12)
52(5) | (3) | 52(3)
52(5) | (4) | 52(4)
52(6) | (3) | 52(3)
52(6) | (4) | 52(4)
52(6) | (5) | 52(5)
52(7) | (3) | 52(3)
52(7) | (4) | 52(4)
52(7) | (5) | 52(5)
52(7) | (6) | 52(6)
52(8) | (3) | 52(3)
52(8) | (4) | 52(4)
52(8) | (5) | 52(5)
52(8) | (6) | 52(6)
54(2)(f) | 49(6) | 49(6)
54(4) | (3) | 54(3)
54(5) | (4) | 54(4)
55(2)(f) | 49(6) | 49(6)
55(4) | (3) | 55(3)
55(5) | (4) | 55(4)
56(2) | 5 | Part5
56(4) | 5 | Part5
56(5) | 33 | 33
58(1) | 59 | 59
58(12) | (11) | 58(11)
59(2) | (1) | 59(1)
59(2) | 62 | 62
59(3) | (4) | 59(4)
59(3) | (1) | 59(1)
64(1)(b) | 46 | 46
64(1)(b) | 47 | 47
64(1)(ba) | 46 | 46
64(1)(ba) | 47 | 47
64(1)(bb) | 46 | 46
64(1)(bb) | 47 | 47
65(2) | (1) | 65(1)
65(3) | (1) | 65(1)
65(4) | (1) | 65(1)
65(5) | (1) | 65(1)
66(1) | 72 | 72
66(2) | (1) | 66(1)
66(2) | 72 | 72
66(3) | (2) | 66(2)
66(4) | (3) | 66(3)
66(5) | (4) | 66(4)
66(5) | (3)(c) | 66(3)(c)
66(6) | (5) | 66(5)
66(7) | 59 | 59
66(7) | (3) | 66(3)
68(2) | (1) | 68(1)
70(1)(a)(vi) | (3B) | 70(3B)
70(1)(a)(vii) | (3B) | 70(3B)
70(1)(b)(iv) | (3B) | 70(3B)
70(1)(b)(v) | (3B) | 70(3B)
70(1)(c)(iv) | (3B) | 70(3B)
70(1)(c)(v) | (3B) | 70(3B)
70(2) | (1) | 70(1)
70(3A) | (1) | 70(1)
71(1) | 2 | Part2
71(1) | the Schedule | Sch
71(2) | (1) | 71(1)
72(1) | 7 | Part7
72(2) | (1) | 72(1)
72(3) | (1) | 72(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
3(1)(h) | 4(1) | 4(1)
3(1)(h) | 4(1) | 4(1)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
11 | 5 | 5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
25 | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Corruption, Drug Trafficking and Other Serious Crimes (Confiscation of Benefits) Act 1992. -/
noncomputable def toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct : Tree Ref := refs% "
44D | 45(1) | 45(1)"

theorem toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct_checked : Checked provisions CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.provisions toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct .nil :=
  checked CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.sorted (by decide +kernel)

/-- To Computer Misuse Act 1993. -/
noncomputable def toComputerMisuseAct : Tree Ref := refs% "
44F | 2(1) | 2(1)"

theorem toComputerMisuseAct_checked : Checked provisions ComputerMisuseAct.provisions toComputerMisuseAct .nil :=
  checked ComputerMisuseAct.sorted (by decide +kernel)

def counts : Counts := ⟨765, 223, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCompaniesAct.size + toPublicSectorGovernanceAct.size + toInterpretationAct.size + toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.size + toComputerMisuseAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCompaniesAct_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toInterpretationAct_checked
#print axioms toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct_checked
#print axioms toComputerMisuseAct_checked

end Law.EstateAgentsAct
