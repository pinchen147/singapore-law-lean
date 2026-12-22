import Law
import Tables.GovernmentProcurementAct
/-! Government Procurement Act 1997. 2020 Revised Edition. 73 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.GovernmentProcurementAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 12(1) | 12(1)
2 | 3 | Part3
2 | 8(2) | 8(2)
2 | 8(9) | 8(9)
2 | 4(1) | 4(1)
2 | 8(2) | 8(2)
2 | 4(2) | 4(2)
2 | 3 | 3
2(a) | 4(2) | 4(2)
2(c) | 3 | 3
2(a) | 4(2) | 4(2)
2(c) | 8 | 8
4(3) | (2) | 4(2)
4(4) | (2) | 4(2)
4(4)(c) | 6 | 6
4(4)(d) | (c) | 4(4)(c)
4(5) | (2) | 4(2)
4(5)(b)(i) | (c) | 2(c)
4(5)(b)(i) | 2 | 2
4(5)(b)(ii) | (c) | 2(c)
4(5)(b)(ii) | 2 | 2
5(1) | 4(4)(b) | 4(4)(b)
5(2) | 4(4)(c) | 4(4)(c)
5(3) | (1) | 5(1)
5(3) | (2) | 5(2)
6(2) | (1) | 6(1)
7(1) | 4(2) | 4(2)
7(1) | 6 | 6
7(2) | (1) | 7(1)
7(3) | (1) | 7(1)
8(1) | 7(3) | 7(3)
8(8)(a) | (4) | 8(4)
10(1) | (2) | 10(2)
10(3)(a) | 8(9) | 8(9)
10(4) | (2) | 10(2)
13(2) | (1) | 13(1)
13(3) | 21 | 21
13(4) | (3) | 13(3)
13(4) | 21 | 21
14 | 12(1)(b) | 12(1)(b)
15(2) | (1) | 15(1)
15(2)(b) | 6 | 6
15(2)(c) | 6 | 6
15(2)(c) | 4 | 4
15(2)(d) | 26 | 26
15(2)(e) | 7(3) | 7(3)
15(2)(f) | 12(1) | 12(1)
15(2)(g) | 12(2) | 12(2)
15(3) | (2)(f) | 15(2)(f)
15(4) | (3) | 15(3)
16(1)(b) | 12(1)(b) | 12(1)(b)
16(1)(e) | (d) | 16(1)(d)
16(3)(b) | (1)(d) | 16(1)(d)
16(5) | 18 | 18
16(6) | (7) | 16(7)
18(2) | (1) | 18(1)
18(2) | 15 | 15
18(3)(b) | 6 | 6
18(3)(b) | (a) | 18(3)(a)
18(4) | (3)(b) | 18(3)(b)
18(5) | (3) | 18(3)
18(5)(c) | (3)(d) | 18(3)(d)
18(5)(d) | (3)(d) | 18(3)(d)
18(5)(d) | 21 | 21
20(1) | 16 | 16
20(1) | 18(3)(a) | 18(3)(a)
20(1) | (b) | 18(3)(b)
20(1) | (c) | 18(3)(c)
20(2) | 18(3)(d) | 18(3)(d)
22(3) | (2)(b) | 22(2)(b)
22(3) | (2)(c) | 22(2)(c)
22(4) | (2)(d) | 22(2)(d)
26(2) | (1) | 26(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨177, 73, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.GovernmentProcurementAct
