import Law
/-! Franciscan Missionaries of the Divine Motherhood Ordinance 1954. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.FranciscanMissionariesOfTheDivineMotherhoodOrdinance

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (5 files). -/
def source : String := "f4f525b31dd73df21b532cb2fb841da454d9d3995570753e6e16d0ba5df2f231"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(2) 2(3) 3 3(1) 3(2) 4 5"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.FranciscanMissionariesOfTheDivineMotherhoodOrdinance
