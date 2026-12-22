import Law
/-! Little Sisters of the Poor Ordinance 1957. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.LittleSistersOfThePoorOrdinance

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (5 files). -/
def source : String := "55260884ee33a9ac682a408462128a4edf7a6ea15590dfdb8e5923f3edff5fcd"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(2) 2(3) 3 3(1) 3(2) 4 5"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.LittleSistersOfThePoorOrdinance
