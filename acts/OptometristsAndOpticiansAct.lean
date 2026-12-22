import Law
import Tables.OptometristsAndOpticiansAct
import Tables.NationalRegistrationAct
import Tables.InterpretationAct
/-! Optometrists and Opticians Act 2007. 2020 Revised Edition. 83 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.OptometristsAndOpticiansAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
Sch | 36 | 36
Sch:3 | 2 | 2
Sch:4 | 2 | 2
Sch:2 | 2 | 2
Sch:5 | 2 | 2
Sch:6 | 2 | 2
2 | 4 | 4
2 | 17 | 17
2 | 31(1) | 31(1)
2 | 1 | Sch:Part1
2 | the Schedule | Sch
2 | 2 | Sch:Part2
2 | the Schedule | Sch
2 | 18 | 18
2 | 13(1)(b) | 13(1)(b)
2 | 13(1)(a) | 13(1)(a)
2 | 15 | 15
2 | 15 | 15
2 | 37 | 37
4(3) | (1)(d) | 4(1)(d)
4(3) | (e) | 4(1)(e)
8(1)(c) | 7 | 7
9(4) | (2) | 9(2)
13(1)(a) | 15 | 15
13(1)(b) | 15 | 15
13(4) | (3)(a) | 13(3)(a)
13(5) | (3)(a) | 13(3)(a)
13(7) | (6) | 13(6)
16(3) | (1) | 16(1)
16(3) | (2) | 16(2)
17(2) | 20 | 20
17(2)(b) | 22 | 22
17(3) | (2) | 17(2)
18(6) | 20 | 20
18(6)(b) | 22 | 22
18(7) | (6) | 18(6)
20(2) | (1) | 20(1)
20(3)(l) | (4)(b) | 20(4)(b)
20(4) | (3)(e) | 20(3)(e)
20(4) | (l) | 20(3)(l)
20(6) | (4)(b) | 20(4)(b)
20(7) | 22 | 22
20(7) | (4)(b) | 20(4)(b)
21(1) | 20(3) | 20(3)
21(1) | 20(4) | 20(4)
21(2) | (1) | 21(1)
22(1) | 20(3) | 20(3)
22(1) | (4) | 20(4)
22(1) | (5) | 20(5)
22(2) | (1) | 22(1)
23 | 20 | 20
23 | 22 | 22
24(1) | 20 | 20
25(3) | (1) | 25(1)
25(3) | (2) | 25(2)
25(3) | 6 | Part6
25(4) | (1) | 25(1)
25(4) | (2) | 25(2)
25(5) | (2) | 25(2)
26 | 25 | 25
29(2) | (1) | 29(1)
30(1) | 10 | 10
30(1)(a) | 15 | 15
30(1)(b) | 15 | 15
30(1)(c) | 15 | 15
30(2) | (1)(d) | 30(1)(d)
30(2) | (e) | 30(1)(e)
31(1)(b) | 20 | 20
31(2) | (1) | 31(1)
31(2)(b)(viii) | (1)(a) | 31(1)(a)
31(2)(b)(viii) | (b) | 31(1)(b)
31(3) | (2)(a)(i) | 31(2)(a)(i)
31(3) | (iii) | 31(2)(a)(iii)
31(4)(b) | (2) | 31(2)
31(4)(c) | (2) | 31(2)
34(2) | (1) | 34(1)
36 | the Schedule | Sch
37(2) | (1) | 37(1)
37(2)(h) | 32 | 32
39(2) | (1) | 39(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To National Registration Act 1965. -/
noncomputable def toNationalRegistrationAct : Tree Ref := refs% "
13(5) | 10 | 10"

theorem toNationalRegistrationAct_checked : Checked provisions NationalRegistrationAct.provisions toNationalRegistrationAct .nil :=
  checked NationalRegistrationAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
40(2) | 16 | 16"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

def counts : Counts := ⟨294, 83, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toNationalRegistrationAct.size + toInterpretationAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toNationalRegistrationAct_checked
#print axioms toInterpretationAct_checked

end Law.OptometristsAndOpticiansAct
