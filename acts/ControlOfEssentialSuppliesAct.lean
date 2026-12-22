import Law
import Tables.ControlOfEssentialSuppliesAct
/-! Control of Essential Supplies Act 1973. 2020 Revised Edition. 38 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ControlOfEssentialSuppliesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 5 | 5
2 | 3 | 3
2 | 13 | 13
2 | 7 | 7
2 | 5 | 5
2 | 3 | 3
4(2) | 3 | 3
4(3) | 3 | 3
6(2) | (1) | 6(1)
6(2)(o) | (a) | 6(2)(a)
6(2)(o) | (n) | 6(2)(n)
7(3) | 22(3) | 22(3)
7(6) | (5) | 7(5)
8(2) | (1) | 8(1)
8(3) | (1) | 8(1)
8(3) | (1) | 8(1)
8(4)(a) | (2) | 8(2)
9(1) | 8 | 8
9(1)(a) | 8 | 8
9(2) | (1) | 9(1)
11(2)(a) | (b) | 11(2)(b)
11(3) | (1)(b) | 11(1)(b)
11(3) | (1)(a) | 11(1)(a)
12(2) | (1) | 12(1)
12(2) | 26 | 26
13(2) | (1) | 13(1)
14 | 6 | 6
16(1) | 7 | 7
16(2) | 7 | 7
17(1) | 7 | 7
17(2) | (1) | 17(1)
18(2) | (1) | 18(1)
20(4) | (2) | 20(2)
22(3)(a)(i) | 7 | 7
24(1) | 6 | 6
24(2) | (1) | 24(1)
26(1)(b) | 12 | 12
26(2) | (1) | 26(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨145, 38, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.ControlOfEssentialSuppliesAct
