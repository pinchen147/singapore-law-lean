import Law
/-! Bishop of Singapore Ordinance 1911. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.BishopOfSingaporeOrdinance

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (6 files). -/
def source : String := "c87bbcffb45bbe0e69479645be5e920b6a746d2ce7bb124ebfe4a96e416cafc2"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(2) 2(3) 3 4 4(1) 4(2) 5 6"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.BishopOfSingaporeOrdinance
