import Law
import Tables.NursesAndMidwivesAct
import Tables.NationalRegistrationAct
import Tables.InterpretationAct
/-! Nurses and Midwives Act 1999. 2020 Revised Edition. 154 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.NursesAndMidwivesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 32 | 32
2 | 3(2)(d) | 3(2)(d)
2 | 3 | 3
2 | 17 | 17
2 | 17 | 17
2 | 37 | 37
2 | 14 | 14
2 | 15 | 15
2 | 16 | 16
2 | 46(2) | 46(2)
2 | 18 | 18
2 | 13 | 13
2 | 14 | 14
2 | 15 | 15
2 | 16 | 16
2 | 46(3) | 46(3)
2 | 46(1) | 46(1)
2 | 13 | 13
5(1)(d) | 3 | 3
5(1)(e) | 4 | 4
11(b) | 10 | 10
11(b) | 37 | 37
13(4) | (3) | 13(3)
14(1) | 15 | 15
14(1) | 17 | 17
14(1)(a)(ii) | (i) | 14(1)(a)(i)
14(2) | 15 | 15
14(2) | 17 | 17
14(2)(a)(ii) | (i) | 14(2)(a)(i)
14(3) | 15 | 15
14(3) | 17 | 17
14(3)(a)(ii) | (i) | 14(3)(a)(i)
15(1) | 14 | 14
15(3) | 14 | 14
15(4) | 14 | 14
15(5) | 17 | 17
15(5)(a) | (1) | 15(1)
15(5)(b) | (3) | 15(3)
15(5)(c) | (4) | 15(4)
15(7) | 14 | 14
16(1) | 17 | 17
17(3) | (2) | 17(2)
17(3)(b) | 14 | 14
17(5)(a) | 14 | 14
17(5)(a) | 16 | 16
17(8) | (7) | 17(7)
18(2) | (1) | 18(1)
18(7)(a) | 19(1)(a) | 19(1)(a)
18(7)(a) | (f) | 19(1)(f)
18(7)(b) | 19(3) | 19(3)
18(8) | (7)(b) | 18(7)(b)
18(9) | (7) | 18(7)
19(1) | (2) | 19(2)
19(1) | (3) | 19(3)
19(1)(b) | 13(3) | 13(3)
19(1)(b) | (2)(c) | 19(2)(c)
19(1)(b) | (12) | 19(12)
19(1)(b) | 17(2) | 17(2)
19(1)(b) | 46(4) | 46(4)
19(2) | (1) | 19(1)
19(3) | (1) | 19(1)
19(3) | (2) | 19(2)
19(4) | (3) | 19(3)
19(4) | (2) | 19(2)
19(5) | (2) | 19(2)
19(5)(b) | 37(1) | 37(1)
19(6) | (2) | 19(2)
19(6) | (1)(a) | 19(1)(a)
19(6) | (f) | 19(1)(f)
19(7)(a) | (6) | 19(6)
19(7)(b) | (3) | 19(3)
19(8) | (3) | 19(3)
19(8) | (4) | 19(4)
19(9) | (6) | 19(6)
19(9) | (7) | 19(7)
19(10) | (2) | 19(2)
19(11) | (12) | 19(12)
19(12) | (2) | 19(2)
19(12) | (1)(f) | 19(1)(f)
20(1) | 19(1)(a) | 19(1)(a)
20(1) | (b) | 19(1)(b)
20(1) | (d) | 19(1)(d)
20(1) | (e) | 19(1)(e)
20(1) | (f) | 19(1)(f)
20(1) | 19 | 19
20(2) | (1) | 20(1)
20(3) | (1) | 20(1)
21(1) | 19(2) | 19(2)
21(1) | (3) | 19(3)
22 | 19 | 19
22 | 19 | 19
23(1)(a) | 19(2) | 19(2)
23(1)(b) | 19(3) | 19(3)
23(1)(b) | (4) | 19(4)
23(3) | 19(1)(b) | 19(1)(b)
23(3) | (e) | 19(1)(e)
26(2) | 27 | 27
26(2) | 28 | 28
26(2) | 29 | 29
27(3) | (1) | 27(1)
27(3) | (2) | 27(2)
27(4) | (1) | 27(1)
27(5) | (2) | 27(2)
27(6) | (1) | 27(1)
27(6) | (2) | 27(2)
28(3) | (1) | 28(1)
28(3) | (2) | 28(2)
28(4) | (1) | 28(1)
28(4) | (2) | 28(2)
29(2) | (1) | 29(1)
29(3) | (1)(a) | 29(1)(a)
29(3) | (b) | 29(1)(b)
29(4) | (1)(c) | 29(1)(c)
29(5) | (1) | 29(1)
31 | 32 | 32
31 | 32 | 32
32(3) | (2) | 32(2)
32(4) | (2) | 32(2)
32(6) | (5) | 32(5)
36(4) | (3) | 36(3)
36(5)(a) | (2) | 36(2)
36(5)(a) | (3) | 36(3)
36(5)(b) | (2) | 36(2)
37(5) | 44 | 44
37(7) | 19 | 19
38(2)(a) | (1) | 38(1)
41 | 19 | 19
42(3) | 10 | 10
44(2) | (1) | 44(1)
44(2)(d) | 16(3) | 16(3)
44(2)(f) | 19 | 19
46(1)(a) | 16 | 16
46(1)(b) | 14 | 14
46(2)(a) | 16 | 16
46(2)(b) | 14 | 14
46(3)(a) | 16 | 16
46(3)(b) | 14 | 14
46(4) | (1) | 46(1)
46(4) | (2) | 46(2)
46(5)(a) | (1) | 46(1)
46(5)(b) | (2) | 46(2)
46(5)(c) | (3) | 46(3)
46(6) | (5) | 46(5)
46(7) | 23 | 23
48(2) | (1) | 48(1)
48(3) | (2) | 48(2)
48(3) | 19 | 19"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To National Registration Act 1965. -/
noncomputable def toNationalRegistrationAct : Tree Ref := refs% "
13(4) | 10 | 10"

theorem toNationalRegistrationAct_checked : Checked provisions NationalRegistrationAct.provisions toNationalRegistrationAct .nil :=
  checked NationalRegistrationAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
42(5) | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
45 | 3 | earlierLaw
46(1)(a) | regulation 10 | subsidiary
46(2)(a) | regulation 10 | subsidiary
46(3)(a) | regulation 10 | subsidiary
47 | regulation 11 | subsidiary"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨384, 149, 0, 5, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toNationalRegistrationAct.size + toInterpretationAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toNationalRegistrationAct_checked
#print axioms toInterpretationAct_checked

end Law.NursesAndMidwivesAct
