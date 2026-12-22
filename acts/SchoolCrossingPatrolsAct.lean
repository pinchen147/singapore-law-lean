import Law
import Tables.SchoolCrossingPatrolsAct
import Tables.RoadTrafficAct
/-! School Crossing Patrols Act 1955. 2020 Revised Edition. 9 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SchoolCrossingPatrolsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(c) | 3 | 3
3(2) | (1) | 3(1)
4(1) | (4) | 4(4)
4(2) | (1) | 4(1)
4(3) | (2)(a) | 4(2)(a)
4(3) | (2)(b) | 4(2)(b)
4(4) | (1) | 4(1)
4(5) | (3) | 4(3)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Road Traffic Act 1961. -/
noncomputable def toRoadTrafficAct : Tree Ref := refs% "
4(5) | 42(1) | 42(1)"

theorem toRoadTrafficAct_checked : Checked provisions RoadTrafficAct.provisions toRoadTrafficAct .nil :=
  checked RoadTrafficAct.sorted (by decide +kernel)

def counts : Counts := ⟨20, 9, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toRoadTrafficAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toRoadTrafficAct_checked

end Law.SchoolCrossingPatrolsAct
