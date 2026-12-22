import Law
import Tables.AdvanceMedicalDirectiveAct
/-! Advance Medical Directive Act 1996. 2020 Revised Edition. 41 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.AdvanceMedicalDirectiveAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 3 | 3
2(b) | 6 | 6
2(b) | 6 | 6
3(2) | (3) | 3(3)
3(3)(e) | 10(1) | 10(1)
5(1) | 3 | 3
5(2) | (1) | 5(1)
6(1)(a) | 5 | 5
6(1)(b) | 7 | 7
6(1)(c) | 10(1) | 10(1)
6(3)(c) | 9(1) | 9(1)
7(3) | (1) | 7(1)
8(3) | (4) | 8(4)
9(2) | (1) | 9(1)
9(4)(a) | (3) | 9(3)
9(4)(b) | (3) | 9(3)
9(5) | (3) | 9(3)
9(5) | 8 | 8
9(9)(d) | 10(1) | 10(1)
10(2) | 3 | 3
10(2) | 9 | 9
10(2) | (1) | 10(1)
10(2)(a) | 7 | 7
10(3)(a) | 5 | 5
10(3)(b) | 9 | 9
10(5) | (1) | 10(1)
10(5) | (4) | 10(4)
10(5) | (2) | 10(2)
12(1) | 3 | 3
12(1) | 10 | 10
13(2) | 20 | 20
14(2)(d) | (1) | 14(1)
14(3) | (1) | 14(1)
14(4) | (1) | 14(1)
15(1) | (2) | 15(2)
15(2) | (1) | 15(1)
15(3) | 9 | 9
15(4) | (1) | 15(1)
15(4) | (3) | 15(3)
16(2) | (1) | 16(1)
18(2) | 14(2) | 14(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨141, 41, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.AdvanceMedicalDirectiveAct
