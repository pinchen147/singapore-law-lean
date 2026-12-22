import Law
/-! Good Shepherd Nuns Ordinance 1958. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.GoodShepherdNunsOrdinance

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (5 files). -/
def source : String := "9b259ea93fe9834b3cae63ee44ab82e384a949c3b6a0bb5cf6e1d1e728040605"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(2) 2(3) 3 3(1) 3(2) 4 5"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.GoodShepherdNunsOrdinance
