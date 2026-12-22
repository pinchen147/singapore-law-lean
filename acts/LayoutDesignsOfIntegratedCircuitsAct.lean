import Law
import Tables.LayoutDesignsOfIntegratedCircuitsAct
/-! Layout-Designs of Integrated Circuits Act 1999. 2020 Revised Edition. 42 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.LayoutDesignsOfIntegratedCircuitsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1)(c) | 5 | 5
2(1)(a) | 6(1) | 6(1)
2(1)(b) | 6(1) | 6(1)
2(1)(b) | 31 | 31
5(2) | (1) | 5(1)
5(2) | 7 | 7
9 | 8 | 8
10(a) | 5(1) | 5(1)
10(d) | 5(1) | 5(1)
10(e) | 8 | 8
10(e) | (d) | 10(d)
10(f)(ii) | 8 | 8
11(2) | (1) | 11(1)
13(1)(b) | (b) | 13(1)(b)
13(2) | 14 | 14
13(3) | (1)(b) | 13(1)(b)
13(3) | 14 | 14
13(3) | 14 | 14
14(1)(a) | 13 | 13
14(1)(b) | (a) | 14(1)(a)
14(2) | (1) | 14(1)
17(2) | (1) | 17(1)
17(3) | (1) | 17(1)
21(2) | 13 | 13
21(4) | (1) | 21(1)
21(6) | (5) | 21(5)
23(2) | (1) | 23(1)
24(1) | 23 | 23
24(2) | 23 | 23
24(2) | 7 | 7
25(1) | 23 | 23
25(3) | (1) | 25(1)
26 | 23 | 23
27(1) | 8 | 8
27(2) | (1) | 27(1)
28(1) | 27 | 27
28(1)(b) | 27(3) | 27(3)
28(2) | 27 | 27
28(2) | 7 | 7
29 | 27 | 27
31(2) | (1) | 31(1)
31(2) | 2 | 2"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨167, 42, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.LayoutDesignsOfIntegratedCircuitsAct
