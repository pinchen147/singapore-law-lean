import Law
import Tables.GovernmentProceedingsAct
/-! Government Proceedings Act 1956. 2020 Revised Edition. 33 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.GovernmentProceedingsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(3) | 4 | Part4
2(3) | 5 | Part5
2(3) | 4 | Part4
2(3) | 5 | Part5
4(d) | (a) | 4(a)
4(d) | (b) | 4(b)
4(d) | (c) | 4(c)
6(1) | 5 | 5
6(2) | 5 | 5
6(3) | 5 | 5
6(4) | 5 | 5
7(2) | (1) | 7(1)
9(2) | (1) | 9(1)
9(3) | (1) | 9(1)
9(3) | (2) | 9(2)
14(2)(b) | (1) | 14(1)
14(4) | (1) | 14(1)
14(4) | (2) | 14(2)
15(2) | (1) | 15(1)
21(3) | (2) | 21(2)
23(1) | (2) | 23(2)
24(4) | 8 | 8
24(4) | 9 | 9
25(2) | (1) | 25(1)
26 | 25 | 25
29(4) | (2) | 29(2)
29(5) | (2) | 29(2)
29(7) | 31 | 31
33(4) | (1) | 33(1)
33(4) | (2) | 33(2)
33(4) | (3) | 33(3)
34(2) | (1)(b) | 34(1)(b)
35(3) | (2) | 35(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨178, 33, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.GovernmentProceedingsAct
