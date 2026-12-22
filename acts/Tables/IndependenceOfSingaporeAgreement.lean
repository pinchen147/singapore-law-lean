import Law
/-! Independence of Singapore Agreement 1965. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.IndependenceOfSingaporeAgreement

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (1 files). -/
def source : String := "e4662de34075b275832c01e0ec7992c635173d504660a1849c5ccfd6d2729c1d"

noncomputable def provisions : Table := table% "
Text"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.IndependenceOfSingaporeAgreement
