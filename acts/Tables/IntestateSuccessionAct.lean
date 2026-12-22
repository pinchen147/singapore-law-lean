import Law
/-! Intestate Succession Act 1967. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.IntestateSuccessionAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (10 files). -/
def source : String := "0ca67cf7cf59c00452b4c1bc3924a4cc8b059174725b2648aa85da3c872efd45"

noncomputable def provisions : Table := table% "
1 2 3 4 4(1) 4(2) 5 5(a) 5(b) 6 6(a) 6(b) 7 8 9 10"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.IntestateSuccessionAct
