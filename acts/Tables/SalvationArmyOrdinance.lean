import Law
/-! Salvation Army Ordinance 1939. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SalvationArmyOrdinance

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (11 files). -/
def source : String := "96cb61d649bcd385e43df5186c7a479ab4bae19df6c80681647cbcc9347ac736"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(2) 3 4 5 6 6(1) 6(2) 7 8 9 10 11"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SalvationArmyOrdinance
