import Law
/-! Treasurer of Presbyterian Church, Singapore Ordinance 1899. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.TreasurerOfPresbyterianChurchSingaporeOrdinance

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (10 files). -/
def source : String := "561e69ac6c4d9b7afd15f16c34fb0116911f851a2a55a917ee9e7b11e7b122be"

noncomputable def provisions : Table := table% "
Sch1 Sch1:1 Sch1:2 Sch2 1 2 2(1) 2(2) 2(3) 3 3(1) 3(2) 4 4(1) 4(2) 5 5(1) 5(2) 6 7 8"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.TreasurerOfPresbyterianChurchSingaporeOrdinance
