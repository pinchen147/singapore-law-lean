import Law
/-! Missions étrangères Ordinance 1891. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.MissionsTrangResOrdinance

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (4 files). -/
def source : String := "70a749f6113dc7273ebba79bae2b7d93d159299eba61c6506799283481fcd3e3"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(2) 2(3) 2(4) 2(5) 3 3(1) 3(2) 4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.MissionsTrangResOrdinance
