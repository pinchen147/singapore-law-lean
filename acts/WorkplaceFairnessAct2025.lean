import Law
import Tables.WorkplaceFairnessAct2025
import Tables.IndustrialRelationsAct
import Tables.EmploymentAct
import Tables.ImmigrationAct
import Tables.PlatformWorkersAct2024
import Tables.EmploymentOfForeignManpowerAct
import Tables.ChildDevelopmentCoSavingsAct
import Tables.ProtectionFromHarassmentAct
import Tables.RetirementAndReEmploymentAct
import Tables.GovernmentProceedingsAct
/-! Workplace Fairness Act 2025. Act 8 of 2025. 162 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.WorkplaceFairnessAct2025

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 37(2) | 37(2)
2 | 37(3) | 37(3)
2 | 29 | 29
2 | 37(1) | 37(1)
2(c) | 17(1) | 17(1)
2(c) | 18(1) | 18(1)
2(c) | 19(1) | 19(1)
2(d) | 5 | 5
2(d) | 6 | 6
2(d) | 7 | 7
2(b) | 28(3) | 28(3)
2(b) | 30 | 30
4(1)(a) | 26 | 26
4(2) | (1) | 4(1)
6(2) | (1)(b) | 6(1)(b)
6(3) | (1)(d) | 6(1)(d)
7(2) | (1) | 7(1)
12(1)(b)(ii) | (i) | 12(1)(b)(i)
12(1)(e)(ii) | (i) | 12(1)(e)(i)
12(1)(f)(ii)(B) | (A) | 12(1)(f)(ii)(A)
12(1)(g)(ii)(B) | (A) | 12(1)(g)(ii)(A)
12(2) | (1)(f) | 12(1)(f)
13(1)(c) | (b) | 13(1)(b)
13(2) | (1) | 13(1)
17(1)(b) | 20 | 20
17(1)(b) | 24 | 24
17(2) | (1) | 17(1)
17(4) | (1) | 17(1)
17(4)(a) | 12 | 12
17(4)(a) | 13 | 13
17(4)(a)(i) | 12 | 12
17(4)(a)(i) | 13 | 13
17(4)(a)(ii) | 12 | 12
17(4)(a)(ii) | 13 | 13
18(1) | 20 | 20
18(1) | 24 | 24
18(2) | (1) | 18(1)
18(3) | (1) | 18(1)
19(1) | 20 | 20
19(1) | 24 | 24
19(2) | (1) | 19(1)
19(3)(d) | (c) | 19(3)(c)
19(3)(d) | (d) | 19(3)(d)
20(1) | 17(1) | 17(1)
20(1) | 18(1) | 18(1)
20(1) | 19(1) | 19(1)
20(2) | (1) | 20(1)
20(3) | (2)(a) | 20(2)(a)
23(1) | 17 | 17
23(1) | 18 | 18
23(1) | 19 | 19
23(2) | (1) | 23(1)
26(1)(a) | (2) | 26(2)
26(1)(b) | (a) | 26(1)(a)
26(1)(c) | (a) | 26(1)(a)
26(1)(d) | (a) | 26(1)(a)
26(2) | (1)(a) | 26(1)(a)
26(3) | (1) | 26(1)
27(1)(c) | (b) | 27(1)(b)
27(1)(d)(i) | (a) | 27(1)(a)
27(1)(d)(ii) | (b) | 27(1)(b)
27(1)(e)(i) | (a) | 27(1)(a)
27(1)(e)(ii) | (a) | 27(1)(a)
27(1)(e)(ii) | (b) | 27(1)(b)
27(2) | (1) | 27(1)
28(1)(b)(i) | (a) | 28(1)(a)
28(2) | (1) | 28(1)
28(3) | (1) | 28(1)
29(a) | 17(1) | 17(1)
29(b) | 18(1) | 18(1)
29(c) | 19(1) | 19(1)
29(d) | 26(1) | 26(1)
29(e) | 27(1) | 27(1)
29(f) | 27(1) | 27(1)
29(f) | 27(2) | 27(2)
29(g) | 28(1) | 28(1)
29(h) | 44 | 44
30(a) | 29(a) | 29(a)
30(b) | 17(1) | 17(1)
30(b) | 18(1) | 18(1)
30(c) | 28(1) | 28(1)
30(d) | 29(g) | 29(g)
31(1)(a) | 29(a) | 29(a)
31(1)(b) | 29(b) | 29(b)
31(1)(c) | 29(c) | 29(c)
31(1)(d) | 29(d) | 29(d)
31(1)(d) | 26(1) | 26(1)
31(1)(e) | 29(e) | 29(e)
31(1)(e) | 27(1) | 27(1)
31(1)(f) | 29(f) | 29(f)
31(1)(f) | 27(1) | 27(1)
31(1)(f) | 27(2) | 27(2)
31(1)(g) | 29(g) | 29(g)
31(1)(h) | 29(h) | 29(h)
31(1)(h) | 44 | 44
31(1)(h) | 29 | 29
31(1)(i) | 29(i) | 29(i)
31(3) | (1) | 31(1)
31(4) | 32 | 32
31(4) | (1) | 31(1)
32(1) | 31(1) | 31(1)
32(4) | (3)(a) | 32(3)(a)
32(6) | 31 | 31
32(6)(a) | (1)(a) | 32(1)(a)
32(6)(b) | (1)(b) | 32(1)(b)
32(6)(b) | (4) | 32(4)
32(7) | 31(1) | 31(1)
32(7)(a) | (1)(b) | 32(1)(b)
32(7)(a) | (4) | 32(4)
32(7)(b) | (1)(a) | 32(1)(a)
32(7)(b) | (1)(b) | 32(1)(b)
32(7)(c) | (4) | 32(4)
32(8) | 31 | 31
33(1) | 31 | 31
33(2) | (1) | 33(1)
34(3) | (2) | 34(2)
34(5) | (3) | 34(3)
35(1) | 34 | 34
35(2) | 34 | 34
35(2) | 31 | 31
36(2) | (1) | 36(1)
36(5) | 31(1) | 31(1)
36(5) | (1) | 36(1)
36(5) | (2) | 36(2)
36(5) | (3) | 36(3)
36(6) | 33(2) | 33(2)
36(6) | 34(2) | 34(2)
38(4) | 34 | 34
39 | 37 | 37
44(2)(a) | 7 | Part7
44(2)(b) | 32(1)(a) | 32(1)(a)
45(b) | 26(1) | 26(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Industrial Relations Act 1960. -/
noncomputable def toIndustrialRelationsAct : Tree Ref := refs% "
2 | 2 | 2"

theorem toIndustrialRelationsAct_checked : Checked provisions IndustrialRelationsAct.provisions toIndustrialRelationsAct .nil :=
  checked IndustrialRelationsAct.sorted (by decide +kernel)

/-- To Employment Act 1968. -/
noncomputable def toEmploymentAct : Tree Ref := refs% "
2(c) | 2(1) | 2(1)
2(a) | 2(1) | 2(1)
2(b) | 2(1) | 2(1)
12(2) | 76(1) | 76(1)"

theorem toEmploymentAct_checked : Checked provisions EmploymentAct.provisions toEmploymentAct .nil :=
  checked EmploymentAct.sorted (by decide +kernel)

/-- To Immigration Act 1959. -/
noncomputable def toImmigrationAct : Tree Ref := refs% "
2(b) | 2 | 2"

theorem toImmigrationAct_checked : Checked provisions ImmigrationAct.provisions toImmigrationAct .nil :=
  checked ImmigrationAct.sorted (by decide +kernel)

/-- To Platform Workers Act 2024. -/
noncomputable def toPlatformWorkersAct2024 : Tree Ref := refs% "
2(b) | 2 | 2"

theorem toPlatformWorkersAct2024_checked : Checked provisions PlatformWorkersAct2024.provisions toPlatformWorkersAct2024 .nil :=
  checked PlatformWorkersAct2024.sorted (by decide +kernel)

/-- To Employment of Foreign Manpower Act 1990. -/
noncomputable def toEmploymentOfForeignManpowerAct : Tree Ref := refs% "
2(b) | 7 | 7
26(1) | 7(1) | 7(1)
45 | 7 | 7
45(a) | (2) | 7(2)
45(b) | (2) | 7(2)"

theorem toEmploymentOfForeignManpowerAct_checked : Checked provisions EmploymentOfForeignManpowerAct.provisions toEmploymentOfForeignManpowerAct .nil :=
  checked EmploymentOfForeignManpowerAct.sorted (by decide +kernel)

/-- To Child Development Co-Savings Act 2001. -/
noncomputable def toChildDevelopmentCoSavingsAct : Tree Ref := refs% "
12(2) | 9(1) | 9(1)
12(2) | (1A) | 9(1A)
12(2) | (1B) | 9(1B)"

theorem toChildDevelopmentCoSavingsAct_checked : Checked provisions ChildDevelopmentCoSavingsAct.provisions toChildDevelopmentCoSavingsAct .nil :=
  checked ChildDevelopmentCoSavingsAct.sorted (by decide +kernel)

/-- To Protection from Harassment Act 2014. -/
noncomputable def toProtectionFromHarassmentAct : Tree Ref := refs% "
25(b)(ii) | 3(1) | 3(1)
25(b)(ii) | 4(1) | 4(1)
25(b)(ii) | 5(1) | 5(1)
25(b)(ii) | (1A) | 5(1A)
25(b)(ii) | 7 | 7"

theorem toProtectionFromHarassmentAct_checked : Checked provisions ProtectionFromHarassmentAct.provisions toProtectionFromHarassmentAct .nil :=
  checked ProtectionFromHarassmentAct.sorted (by decide +kernel)

/-- To Retirement and Re-Employment Act 1993. -/
noncomputable def toRetirementAndReEmploymentAct : Tree Ref := refs% "
28(2)(b)(i) | 7A(1) | 7A(1)
28(2)(b)(ii) | 7C(1)(a) | 7C(1)(a)
28(2)(b)(ii) | 7C(1)(b) | 7C(1)(b)
30(c)(ii) | 7A(1) | 7A(1)
30(c)(ii) | 7C(1)(a) | 7C(1)(a)
30(c)(ii) | 7C(1)(b) | 7C(1)(b)"

theorem toRetirementAndReEmploymentAct_checked : Checked provisions RetirementAndReEmploymentAct.provisions toRetirementAndReEmploymentAct .nil :=
  checked RetirementAndReEmploymentAct.sorted (by decide +kernel)

/-- To Government Proceedings Act 1956. -/
noncomputable def toGovernmentProceedingsAct : Tree Ref := refs% "
34(4) | 10 | 10"

theorem toGovernmentProceedingsAct_checked : Checked provisions GovernmentProceedingsAct.provisions toGovernmentProceedingsAct .nil :=
  checked GovernmentProceedingsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
2(b) | 2(1) | notHeld"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
45(a) | (2A) | quotedText
45(b) | (1) | quotedText"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨399, 159, 0, 1, 2⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toIndustrialRelationsAct.size + toEmploymentAct.size + toImmigrationAct.size + toPlatformWorkersAct2024.size + toEmploymentOfForeignManpowerAct.size + toChildDevelopmentCoSavingsAct.size + toProtectionFromHarassmentAct.size + toRetirementAndReEmploymentAct.size + toGovernmentProceedingsAct.size, 0, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toIndustrialRelationsAct_checked
#print axioms toEmploymentAct_checked
#print axioms toImmigrationAct_checked
#print axioms toPlatformWorkersAct2024_checked
#print axioms toEmploymentOfForeignManpowerAct_checked
#print axioms toChildDevelopmentCoSavingsAct_checked
#print axioms toProtectionFromHarassmentAct_checked
#print axioms toRetirementAndReEmploymentAct_checked
#print axioms toGovernmentProceedingsAct_checked

end Law.WorkplaceFairnessAct2025
