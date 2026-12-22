import Law
/-! School Crossing Patrols Act 1955. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SchoolCrossingPatrolsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (5 files). -/
def source : String := "8e19d39382ce7e13bd43eaed1d3ce94775737a114b2f9b323cc79f3a4ecb60b9"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 2(c) 3 3(1) 3(2) 4 4(1) 4(2) 4(2)(a) 4(2)(b) 4(3) 4(4) 4(5) 4(6) 4(6)(a) 4(6)(b) 5"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SchoolCrossingPatrolsAct
