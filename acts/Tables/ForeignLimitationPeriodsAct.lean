import Law
/-! Foreign Limitation Periods Act 2012. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ForeignLimitationPeriodsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (8 files). -/
def source : String := "5840224ee96a740f176f5f0d1aa4f283af3bc8c1dfaf8900a34acfa833246cbe"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(1)(a) 3(1)(b) 3(2) 3(3) 3(4) 3(5) 4 4(1) 4(2) 4(3) 4(4) 5 6 6(1) 6(1)(a) 6(1)(b) 6(2) 7 8 8(a)
8(b)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ForeignLimitationPeriodsAct
