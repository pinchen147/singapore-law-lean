import Law
/-! Explosive Substances Act 1924. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ExplosiveSubstancesAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (6 files). -/
def source : String := "cc5f4399136247bfbd9191ba36d489a5dbe41be9d761e4e66d26cac7484cb059"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 3 4 4(a) 4(b) 5 6"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ExplosiveSubstancesAct
