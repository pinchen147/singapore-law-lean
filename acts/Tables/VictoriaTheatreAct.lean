import Law
/-! Victoria Theatre Act 1903. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.VictoriaTheatreAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (3 files). -/
def source : String := "07607a35f1b1abad8b19087888242295e47b853046e3cd28012efced50375408"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(2) 3"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.VictoriaTheatreAct
