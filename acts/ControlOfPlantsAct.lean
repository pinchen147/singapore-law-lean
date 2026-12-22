import Law
import Tables.ControlOfPlantsAct
import Tables.NationalParksBoardAct
/-! Control of Plants Act 1993. 2020 Revised Edition. 92 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ControlOfPlantsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 3(3) | 3(3)
2 | 3(2) | 3(2)
2 | 12 | 12
2 | 3(1) | 3(1)
2(e) | 10 | 10
2(e) | 30(1) | 30(1)
2(e) | 17 | 17
3(5) | (4) | 3(4)
3(7) | (2)(d) | 3(2)(d)
7(3) | (2) | 7(2)
7(4) | (1) | 7(1)
8(1)(e) | (c) | 8(1)(c)
8(1)(e) | (d) | 8(1)(d)
8(3) | (1) | 8(1)
8(3) | (2) | 8(2)
8(4) | (5) | 8(5)
8(4) | (3) | 8(3)
8(5) | (4) | 8(4)
8(6) | 7 | 7
14(2) | (1) | 14(1)
15(2) | 16 | 16
15(2) | 14 | 14
15(2)(b) | 6 | 6
15(2)(b) | 14 | 14
16(1) | 15 | 15
16(1)(c)(iv) | 14(3) | 14(3)
16(2) | (1)(a)(i) | 16(1)(a)(i)
17(2) | (1) | 17(1)
18 | 17 | 17
20(1) | 17 | 17
21(2) | (1) | 21(1)
21(3) | (1) | 21(1)
21(4) | (3) | 21(3)
21(5) | (4) | 21(4)
21(5) | (7) | 21(7)
21(6) | (1) | 21(1)
21(7) | (3) | 21(3)
22(3) | (1) | 22(1)
23(1) | 22(1) | 22(1)
23(1) | 22(3) | 22(3)
25(2) | (1) | 25(1)
25(2) | 21(4) | 21(4)
25(2) | 21(3) | 21(3)
25(3) | (1) | 25(1)
26 | 25(1) | 25(1)
28(2) | (1) | 28(1)
29 | 28 | 28
31(1)(a) | 7 | 7
31(1)(a) | 10 | 10
31(1)(b) | 8 | 8
31(1)(c) | 17(1) | 17(1)
31(1)(c) | 28(1) | 28(1)
31(2) | (1) | 31(1)
31(3) | (2) | 31(2)
31(3) | 7 | 7
31(4) | (2) | 31(2)
31(4) | 7 | 7
31(4) | 8 | 8
31(6) | (2)(a) | 31(2)(a)
31(7)(b) | 32 | 32
31(7)(c) | 8 | 8
31(8) | (1) | 31(1)
31(8) | (7) | 31(7)
31(8) | 7 | 7
31(8) | 10 | 10
31(8) | 17(1) | 17(1)
31(8) | 28(1) | 28(1)
32(2) | (1) | 32(1)
32(4) | 17 | 17
32(5) | (4) | 32(4)
32(5) | 17 | 17
33(1)(a) | 31 | 31
33(1)(b) | 32 | 32
33(2) | (1) | 33(1)
34(a) | 10 | 10
34(a) | 11(1) | 11(1)
34(a) | (2) | 11(2)
34(a) | 22(2) | 22(2)
34(a) | 41 | 41
34(b) | 17(1) | 17(1)
34(b) | 28(1) | 28(1)
37(2) | (1)(f) | 37(1)(f)
37(3) | (1)(f) | 37(1)(f)
37(4) | (1)(f) | 37(1)(f)
37(9)(a) | (1) | 37(1)
37(9)(b) | (1) | 37(1)
40(2) | (1) | 40(1)
49(2) | (1) | 49(1)
49(2)(d) | 39 | 39
49(2)(f) | 8(1)(d) | 8(1)(d)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To National Parks Board Act 1996. -/
noncomputable def toNationalParksBoardAct : Tree Ref := refs% "
2 | 3 | 3"

theorem toNationalParksBoardAct_checked : Checked provisions NationalParksBoardAct.provisions toNationalParksBoardAct .nil :=
  checked NationalParksBoardAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
2(e) | Ninth | subsidiary"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨294, 91, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toNationalParksBoardAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toNationalParksBoardAct_checked

end Law.ControlOfPlantsAct
