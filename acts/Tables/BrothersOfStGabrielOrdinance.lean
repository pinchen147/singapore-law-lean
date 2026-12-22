import Law
/-! Brothers of St. Gabriel Ordinance 1950. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.BrothersOfStGabrielOrdinance

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (6 files). -/
def source : String := "de2ce8157cdf4e36ed4cff457cd99cb534dcd5ad28792925bac72d04d909ba11"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(2) 2(3) 3 3(1) 3(2) 4 4(1) 4(2) 5 6"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.BrothersOfStGabrielOrdinance
