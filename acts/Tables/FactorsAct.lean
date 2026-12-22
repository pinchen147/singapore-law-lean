import Law
/-! Factors Act 1889. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.FactorsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (14 files). -/
def source : String := "ad9dfcc78865a44e28ba3ed8f1992b702082c4b9b9a97974697d9371d89e0057"

noncomputable def provisions : Table := table% "
1 1(1) 1(2) 2 2(1) 2(2) 2(3) 2(4) 3 4 5 6 7 7(1) 7(2) 8 9 10 11 12 12(1) 12(2) 12(3) 13 14"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.FactorsAct
