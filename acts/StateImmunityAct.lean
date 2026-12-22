import Law
import Tables.StateImmunityAct
/-! State Immunity Act 1979. 2020 Revised Edition. 61 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.StateImmunityAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
1(2) | (3) | 1(3)
1(2) | 2 | Part2
1(2)(a) | 4(2) | 4(2)
1(2)(a) | 15(3) | 15(3)
1(2)(b) | 5 | 5
1(2)(b) | 6 | 6
1(2)(b) | 11 | 11
1(3) | 14 | 14
2(1) | 5(3) | 5(3)
2(2)(a) | 4(2) | 4(2)
2(2)(a) | 15(3) | 15(3)
4(3)(b) | (4) | 4(4)
4(3)(b) | (5) | 4(5)
4(4) | (3)(b) | 4(3)(b)
4(5) | (3)(b) | 4(3)(b)
5(2) | (1)(b) | 5(1)(b)
6(2) | (3) | 6(3)
6(2) | (4) | 6(4)
6(3) | (2)(a) | 6(2)(a)
6(3) | (b) | 6(2)(b)
6(4) | (2)(c) | 6(2)(c)
8(4)(b) | (b) | 8(4)(b)
12(3) | (2)(a) | 12(2)(a)
12(5) | (2) | 12(2)
12(5) | (3) | 12(3)
12(5) | (4) | 12(4)
12(5) | (4) | 12(4)
12(5) | (2) | 12(2)
14(3) | (1) | 14(1)
14(4) | (1) | 14(1)
14(4) | (2) | 14(2)
14(6) | (1) | 14(1)
14(6) | (2) | 14(2)
14(6) | (4) | 14(4)
14(7) | (1) | 14(1)
15(2) | (3) | 15(3)
15(2) | (4) | 15(4)
15(3) | (2) | 15(2)
15(4) | (2)(b) | 15(2)(b)
15(5) | (3) | 15(3)
15(5) | (4) | 15(4)
16(1) | 2 | Part2
16(3) | (2) | 16(2)
16(3) | 15(1) | 15(1)
16(3) | (4) | 15(4)
16(4) | 15(4) | 15(4)
16(4) | 15(1) | 15(1)
16(4) | (2) | 15(2)
16(4) | (3) | 15(3)
16(5) | 14 | 14
16(6) | 2 | Part2
16(6) | (2) | 16(2)
16(6) | (3) | 16(3)
17 | 2 | Part2
18(a) | 2 | Part2
18(b) | 14(1) | 14(1)
18(b) | (5) | 14(5)
19(1) | 2 | Part2
19(1) | 8(1) | 8(1)
19(2) | 2 | Part2
19(2)(c) | 13 | 13"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨127, 61, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.StateImmunityAct
