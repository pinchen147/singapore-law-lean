import Law
/-! Parking Places (Surcharge) Act 1975. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ParkingPlacesSurchargeAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (9 files). -/
def source : String := "9133ba55c6b820a7ff9a9531f15812bbc523b009a49d5051d9c8b5122617744e"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 3(3) 3(4) 3(5) 3(6) 4 4(1) 4(1)(a) 4(1)(b) 4(2) 4(3) 5 6 7 8 8(1) 8(2) 9"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ParkingPlacesSurchargeAct
