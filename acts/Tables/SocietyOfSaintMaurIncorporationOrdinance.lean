import Law
/-! Society of Saint Maur Incorporation Ordinance 1923. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SocietyOfSaintMaurIncorporationOrdinance

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (11 files). -/
def source : String := "580cc804dec51258cbfa512e46c42acf83c02c6e1eb7750372936a53d394f321"

noncomputable def provisions : Table := table% "
Sch1 Sch1:1 Sch1:2 Sch1:3 Sch2 Sch3 Sch3:1 Sch3:2 Sch3:3 Sch3:4 Sch3:5 Sch3:6 Sch3:7 1 2 3 4 5 5(1) 5(2) 5(3)
5(4) 6 7 8"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SocietyOfSaintMaurIncorporationOrdinance
