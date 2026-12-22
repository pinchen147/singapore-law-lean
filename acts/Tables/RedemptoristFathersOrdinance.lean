import Law
/-! Redemptorist Fathers Ordinance 1948. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.RedemptoristFathersOrdinance

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (6 files). -/
def source : String := "db29ded2fac24a19487b437b7b7cbcb91facc1f73f7d6ce7263c68d1084d375b"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(2) 2(3) 3 3(1) 3(2) 4 4(1) 4(2) 5 6"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.RedemptoristFathersOrdinance
