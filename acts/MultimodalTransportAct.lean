import Law
import Tables.MultimodalTransportAct
/-! Multimodal Transport Act 2021. 2021 Revised Edition. 70 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MultimodalTransportAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
3(1) | 3 | Part3
3(1) | 6 | Part6
3(2) | (1) | 3(1)
4(2) | (1) | 4(1)
4(3) | (1) | 4(1)
4(5) | (3)(a) | 4(3)(a)
4(5) | 6 | 6
5(2) | 4 | 4
5(3) | (1) | 5(1)
5(3)(a) | 4(4) | 4(4)
6(1)(a) | 4 | 4
6(1)(a) | 5 | 5
6(3) | (2)(b) | 6(2)(b)
6(6)(b) | (a) | 6(6)(a)
6(7) | (6) | 6(6)
7(1) | 4 | 4
7(1) | 5 | 5
7(1) | 6 | 6
7(2) | 4 | 4
7(2) | 5 | 5
7(2) | (1) | 7(1)
8(a) | 4 | 4
8(a) | 5 | 5
9(7) | (6) | 9(6)
9(7)(b) | 5 | Part5
10(2) | 2(1) | 2(1)
13(1) | (2) | 13(2)
15(1) | (2) | 15(2)
15(1) | (3) | 15(3)
15(1) | (4) | 15(4)
15(2) | (1) | 15(1)
15(2)(a) | 13 | 13
15(3) | (1) | 15(1)
15(4) | (1) | 15(1)
15(6) | (5) | 15(5)
16(1) | 15 | 15
17(1) | (2) | 17(2)
17(1) | 18 | 18
17(1) | 19 | 19
17(1) | 21 | 21
17(1) | 22 | 22
17(1) | 15 | 15
17(2) | (1) | 17(1)
18 | 15 | 15
19 | 15 | 15
20 | 19 | 19
20 | 21 | 21
20 | 22 | 22
20 | 15 | 15
21 | 17 | 17
21 | 18 | 18
22(b) | 17 | 17
22(b) | 21 | 21
24(4)(b) | 15 | 15
24(4)(b) | 14 | 14
24(5) | (4) | 24(4)
24(6) | (4)(b) | 24(4)(b)
24(6) | 15 | 15
24(6) | 14 | 14
24(6)(b) | 13 | 13
24(7) | (1) | 24(1)
24(7) | (2) | 24(2)
24(7) | (3) | 24(3)
24(8) | (7) | 24(7)
24(9) | (7) | 24(7)
25(2) | (1) | 25(1)
26(b)(ii) | 15(6) | 15(6)
27(2) | (1) | 27(1)
28(2) | (1) | 28(1)
28(3) | (1) | 28(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨206, 70, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.MultimodalTransportAct
