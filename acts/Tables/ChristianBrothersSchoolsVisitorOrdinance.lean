import Law
/-! Christian Brothers’ Schools Visitor Ordinance 1915. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ChristianBrothersSchoolsVisitorOrdinance

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (5 files). -/
def source : String := "39b46418a07ed85fa11078df082379b800464c6a40a693fdc6c0c442994e86e5"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(2) 2(3) 2(4) 2(5) 3 3(1) 3(2) 4 5"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ChristianBrothersSchoolsVisitorOrdinance
