import Law
/-! Boy Scouts Association Act 1926. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.BoyScoutsAssociationAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (7 files). -/
def source : String := "a8fed2d0ed684f59a337ddc0ba1436cdd01136306c6ccec4b9edefc1344034c3"

noncomputable def provisions : Table := table% "
1 2 3 4 5 6 7"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.BoyScoutsAssociationAct
