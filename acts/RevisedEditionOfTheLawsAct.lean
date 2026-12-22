import Law
import Tables.RevisedEditionOfTheLawsAct
import Tables.InterpretationAct
/-! Revised Edition of the Laws Act 1983. 2020 Revised Edition. 59 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.RevisedEditionOfTheLawsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 3 | 3
2 | 3 | 3
2 | 3 | 3
3(2) | (1)(e) | 3(1)(e)
3(3) | (1)(e) | 3(1)(e)
3(4) | (1) | 3(1)
3(5) | (4) | 3(4)
4(1)(e)(iii) | (a)(viii) | 4(1)(a)(viii)
4(2) | (1) | 4(1)
6(1) | 4 | 4
6(2) | (1) | 6(1)
6(2) | 7 | 7
6(2)(a) | 4 | 4
7(4) | (2) | 7(2)
7(4) | 5 | 5
7(4) | 6 | 6
8(1) | 4 | 4
8(1) | 5 | 5
8(1) | 6 | 6
8(1)(d) | 5 | 5
8(4) | 4 | 4
9(2) | (1) | 9(1)
10(3) | (1) | 10(1)
10(3) | (2) | 10(2)
11(1) | 10 | 10
11(2) | 10 | 10
11(2) | 9(1) | 9(1)
11(3) | 10 | 10
11A(1) | 9 | 9
11A(1) | 10 | 10
11A(2) | 7(4) | 7(4)
11A(2) | 11(3) | 11(3)
11A(2) | (1) | 11A(1)
13 | 4 | 4
14 | 10 | 10
15(2)(a) | 6 | 6
15(2)(a) | (2) | 6(2)
15(3) | 4(1)(a)(viii) | 4(1)(a)(viii)
17(4) | (2) | 17(2)
17(4) | 15 | 15
17(4) | 16 | 16
17(6) | 10(3) | 10(3)
17(6) | 11A | 11A
17(7) | (5) | 17(5)
17(7) | 15(2) | 15(2)
17(7) | (3) | 15(3)
17(8)(a) | (5)(a) | 17(5)(a)
17(8)(b) | (5)(b) | 17(5)(b)
18(2) | (1) | 18(1)
18(3) | (1) | 18(1)
18(3) | 10 | 10
20(1) | 10 | 10
22 | 10 | 10
23(1)(a) | 10 | 10
23(1)(b) | 15 | 15
23(1)(b) | 17 | 17
24 | 10 | 10"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
4(1)(a)(viii) | 16 | 16"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
23(2) | (1)(a) | unreadable"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨149, 58, 0, 0, 1⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toInterpretationAct.size, 0, 0, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toInterpretationAct_checked

end Law.RevisedEditionOfTheLawsAct
