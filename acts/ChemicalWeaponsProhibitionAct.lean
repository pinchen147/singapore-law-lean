import Law
import Tables.ChemicalWeaponsProhibitionAct
import Tables.CustomsAct
/-! Chemical Weapons (Prohibition) Act 2000. 2020 Revised Edition. 100 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ChemicalWeaponsProhibitionAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2(1) | 2(1)
Sch | 9 | 9
Sch | 32 | 32
Sch:2 | 2 | Sch:Part2
2(1)(d) | 6(3) | 6(3)
2(1)(b) | (a) | 2(1)(a)
2(1)(c) | (b) | 2(1)(b)
2(1)(c) | 9 | 9
2(1)(c) | 16 | 16
2(1)(b) | 1 | Sch:Part1
2(1)(b) | the Schedule | Sch
2(1)(b) | 2 | Sch:Part2
2(1)(b) | the Schedule | Sch
2(1)(b) | 3 | Sch:Part3
2(1)(b) | the Schedule | Sch
5(1) | 8 | 8
5(1) | 26 | 26
5(2) | 8 | 8
5(2) | 26 | 26
5(3) | 8 | 8
5(4) | (3) | 5(3)
8(2) | (1) | 8(1)
8(3) | (1)(a) | 8(1)(a)
8(3) | (c) | 8(1)(c)
8(3) | (d) | 8(1)(d)
8(3) | (e) | 8(1)(e)
8(3) | (g) | 8(1)(g)
8(4) | (3) | 8(3)
9(5) | (1) | 9(1)
9(6) | (2) | 9(2)
9(7) | (3) | 9(3)
9(8) | (4) | 9(4)
9(9) | (5) | 9(5)
9(9) | (6) | 9(6)
9(9) | (7) | 9(7)
9(9) | (8) | 9(8)
9(10) | (9) | 9(9)
9(11) | (1) | 9(1)
9(11) | (4) | 9(4)
9(12) | (1) | 9(1)
9(13) | (2) | 9(2)
9(13) | (3) | 9(3)
9(13) | (4) | 9(4)
9(15) | (3) | 9(3)
9(15) | the Schedule | Sch
12(1)(b) | (a) | 12(1)(a)
12(1)(c) | (a) | 12(1)(a)
12(2) | (1) | 12(1)
12(3) | (1)(b) | 12(1)(b)
12(4) | (1)(c) | 12(1)(c)
13(5) | 12 | 12
15(2) | 16 | 16
15(2) | 21 | 21
15(3) | 16 | 16
15(3) | 18 | 18
15(3) | 21 | 21
15(3)(f) | (e) | 15(3)(e)
15(3)(j) | (a) | 15(3)(a)
15(3)(j) | (i) | 15(3)(i)
15(4) | (3)(a) | 15(3)(a)
15(4) | (b) | 15(3)(b)
15(4) | (c) | 15(3)(c)
15(4) | (d) | 15(3)(d)
15(4) | (h) | 15(3)(h)
15(4) | (i) | 15(3)(i)
16(3)(b) | 21 | 21
17(c) | 22 | 22
18(2) | 17 | 17
18(3) | (1)(a) | 18(1)(a)
19(2) | (1) | 19(1)
21(2) | (3) | 21(3)
22(1) | 17(e) | 17(e)
22(2) | (3) | 22(3)
22(2)(a) | 17 | 17
22(2)(b) | 17(e) | 17(e)
22(2)(b) | (f) | 17(f)
22(2)(c) | (b) | 22(2)(b)
23 | 21 | 21
23 | 22 | 22
25(2) | 21 | 21
25(2) | 22 | 22
25(3) | 22 | 22
27(4) | (2) | 27(2)
32 | the Schedule | Sch
33(2) | (1) | 33(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Customs Act 1960. -/
noncomputable def toCustomsAct : Tree Ref := refs% "
2(1)(c) | 4(1) | 4(1)
2(1)(a) | 4(2) | 4(2)
2(1)(b) | 4(4) | 4(4)
2(1)(c) | 5(2) | 5(2)"

theorem toCustomsAct_checked : Checked provisions CustomsAct.provisions toCustomsAct .nil :=
  checked CustomsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch:2 | VII | otherDocument
12(1) | VI | otherDocument
12(1) | IX | otherDocument
17(a) | VI | otherDocument
17(a) | IX | otherDocument
17(b) | 8 | treaty
17(b) | IX | treaty
17(c) | 9 | treaty
17(c) | X | treaty
18(3) | 12 | treaty
18(3) | IX | treaty"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨283, 89, 0, 11, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCustomsAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCustomsAct_checked

end Law.ChemicalWeaponsProhibitionAct
