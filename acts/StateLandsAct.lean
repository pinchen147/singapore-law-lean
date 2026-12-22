import Law
import Tables.StateLandsAct
import Tables.LandTitlesAct
/-! State Lands Act 1920. 2020 Revised Edition. 28 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.StateLandsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 6 | 6
7(2) | (1) | 7(1)
10(2) | (3) | 10(3)
10(2) | (7) | 10(7)
10(2) | (1) | 10(1)
10(2)(c) | (a) | 10(2)(a)
10(3) | (1) | 10(1)
10(4) | (2) | 10(2)
10(4) | (1) | 10(1)
11(5) | (1) | 11(1)
13(1)(a) | 16 | 16
13(2) | (1) | 13(1)
14(1)(e) | 13 | 13
14(2)(b) | (a) | 14(2)(a)
14(2)(b) | (1)(e) | 14(1)(e)
18(2) | (1) | 18(1)
18(3) | (1) | 18(1)
18(3) | (2) | 18(2)
18(4) | (1) | 18(1)
18(4) | (2) | 18(2)
19(1) | 18 | 18
20(2) | (1) | 20(1)
21(2) | (1) | 21(1)
21(6) | (5) | 21(5)
22(1) | 20 | 20
28(2) | (1) | 28(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Land Titles Act 1993. -/
noncomputable def toLandTitlesAct : Tree Ref := refs% "
12(1) | 3 | Part3
12(1)(b) | 109 | 109"

theorem toLandTitlesAct_checked : Checked provisions LandTitlesAct.provisions toLandTitlesAct .nil :=
  checked LandTitlesAct.sorted (by decide +kernel)

def counts : Counts := ⟨155, 28, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toLandTitlesAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toLandTitlesAct_checked

end Law.StateLandsAct
