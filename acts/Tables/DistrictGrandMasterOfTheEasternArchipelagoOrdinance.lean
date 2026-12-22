import Law
/-! District Grand Master of the Eastern Archipelago Ordinance 1939. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.DistrictGrandMasterOfTheEasternArchipelagoOrdinance

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (8 files). -/
def source : String := "ee5f7be7892b208a8f2c5fb61941c03518e3db7ea93cc8a51d0d17f46ca842c6"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(2) 3 3(1) 3(2) 4 4(1) 4(2) 5 6 6(1) 6(2) 7 8"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.DistrictGrandMasterOfTheEasternArchipelagoOrdinance
