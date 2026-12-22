import Law
/-! Presbyterian Church of England Mission Ordinance 1903. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.PresbyterianChurchOfEnglandMissionOrdinance

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (6 files). -/
def source : String := "ab828d20115ebce7eb7d59eab3b74a17f359cf60d74b08e17f1a68a1ef66bc7c"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(2) 2(3) 3 3(1) 3(2) 4 4(1) 4(2) 5 6"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.PresbyterianChurchOfEnglandMissionOrdinance
