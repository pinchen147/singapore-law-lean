import Law
/-! Jewish Synagogue Ordinance 1878. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.JewishSynagogueOrdinance

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (8 files). -/
def source : String := "ead53f4788a1983e6a18df91d84f35602f10bddc22d94402b9f98337f66fe93f"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 3(3) 4 5 5(1) 5(2) 6 7 7(1) 7(2) 8"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.JewishSynagogueOrdinance
