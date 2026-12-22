import Law
/-! Misrepresentation Act 1967. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.MisrepresentationAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (5 files). -/
def source : String := "a82edbf752a5d2be97f4b5c30208ac53340b748450cee297920b2058f78e95ad"

noncomputable def provisions : Table := table% "
1 1(a) 1(b) 2 2(1) 2(2) 2(3) 3 3(a) 3(b) 4 5"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.MisrepresentationAct
