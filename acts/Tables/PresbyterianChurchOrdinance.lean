import Law
/-! Presbyterian Church Ordinance 1876. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.PresbyterianChurchOrdinance

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (3 files). -/
def source : String := "086b69d88d1441427c3eeb731d44987e59708895b51fdb83ef1301d4112a790f"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 3(3)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.PresbyterianChurchOrdinance
