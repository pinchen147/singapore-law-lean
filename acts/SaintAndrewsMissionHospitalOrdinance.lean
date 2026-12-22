import Law
import Tables.SaintAndrewsMissionHospitalOrdinance
/-! Saint Andrew’s Mission Hospital Ordinance 1934. 2020 Revised Edition. 11 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SaintAndrewsMissionHospitalOrdinance

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 4 | 4
Sch1 | 35 | 35
Sch2 | 32 | 32
Sch2 | 34 | 34
2 | 8 | 8
4 | First | Sch1
4 | First | Sch1
5(a) | 4 | 4
32 | Second | Sch2
34 | Second | Sch2
35 | First | Sch1"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨93, 11, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.SaintAndrewsMissionHospitalOrdinance
