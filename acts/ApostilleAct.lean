import Law
import Tables.ApostilleAct
/-! Apostille Act 2020. 2020 Revised Edition. 39 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ApostilleAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2 | 2
Sch1:Art3 | 4 | Sch1:Art4
Sch1:Art4 | 3 | Sch1:Art3
Sch1:Art6 | 3 | Sch1:Art3
Sch1:Art7 | 6 | Sch1:Art6
Sch1:Art8 | 3 | Sch1:Art3
Sch1:Art8 | 4 | Sch1:Art4
Sch1:Art11 | 10 | Sch1:Art10
Sch1:Art12 | 10 | Sch1:Art10
Sch1:Art12 | 11 | Sch1:Art11
Sch1:Art12 | (d) | Sch1:Art15(d)
Sch1:Art12 | 15 | Sch1:Art15
Sch1:Art13 | 11 | Sch1:Art11
Sch1:Art13 | 12 | Sch1:Art12
Sch1:Art14 | 11 | Sch1:Art11
Sch1:Art15 | 10 | Sch1:Art10
Sch1:Art15 | 12 | Sch1:Art12
Sch1:Art15(a) | 6 | Sch1:Art6
Sch1:Art15(b) | 10 | Sch1:Art10
Sch1:Art15(c) | 11 | Sch1:Art11
Sch1:Art15(d) | 12 | Sch1:Art12
Sch1:Art15(e) | 13 | Sch1:Art13
Sch1:Art15(f) | 14 | Sch1:Art14
Sch2 | 15 | 15
Sch2 | 19 | 19
2 | First | Sch1
3(2) | 2 | Part2
3(3) | 3 | Part3
11(2) | (3) | 11(3)
11(3) | (2) | 11(2)
12(1) | (2) | 12(2)
15 | Second | Sch2
16(1) | 17 | 17
17(1) | 16 | 16
19(1) | Second | Sch2
19(2) | (1) | 19(1)
19(2) | Second | Sch2
20(a) | 3 | Part3
20(b) | 3 | Part3"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨160, 39, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.ApostilleAct
