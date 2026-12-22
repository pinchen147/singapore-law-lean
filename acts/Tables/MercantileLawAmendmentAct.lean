import Law
/-! Mercantile Law Amendment Act 1856. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.MercantileLawAmendmentAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (3 files). -/
def source : String := "e1261fc7322ff095fcb0a7bdf2c621a7ff874bc12071736203d4de2d695165a2"

noncomputable def provisions : Table := table% "
1 2 3"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.MercantileLawAmendmentAct
