import Law
import Tables.StateLandsEncroachmentsAct
import Tables.StateLandsAct
import Tables.LandAcquisitionAct
/-! State Lands Encroachments Act 1883. 2020 Revised Edition. 20 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.StateLandsEncroachmentsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 5 | 5
Sch | 6(8) | 6(8)
3(2) | 2 | 2
4(4) | (1) | 4(1)
5 | 2 | 2
5 | 4 | 4
5 | the Schedule | Sch
6(4) | (3) | 6(3)
6(8) | the Schedule | Sch
7(3) | (1) | 7(1)
7A(1) | 7 | 7
8(1) | 7 | 7
9 | 10 | 10
11(1) | 10 | 10
18 | 13 | 13
18 | 14 | 14"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To State Lands Act 1920. -/
noncomputable def toStateLandsAct : Tree Ref := refs% "
7A(1)(a) | 10 | 10
7A(1)(b) | 10 | 10"

theorem toStateLandsAct_checked : Checked provisions StateLandsAct.provisions toStateLandsAct .nil :=
  checked StateLandsAct.sorted (by decide +kernel)

/-- To Land Acquisition Act 1966. -/
noncomputable def toLandAcquisitionAct : Tree Ref := refs% "
20 | 3 | 3
20 | 5 | 5"

theorem toLandAcquisitionAct_checked : Checked provisions LandAcquisitionAct.provisions toLandAcquisitionAct .nil :=
  checked LandAcquisitionAct.sorted (by decide +kernel)

def counts : Counts := ⟨63, 20, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toStateLandsAct.size + toLandAcquisitionAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toStateLandsAct_checked
#print axioms toLandAcquisitionAct_checked

end Law.StateLandsEncroachmentsAct
