import Law
/-! Development Fund Act 1959. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.DevelopmentFundAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (7 files). -/
def source : String := "01e10a92a3eff106cfdb3ada8ca21875c9299602acbe04b878cc7e1f5a67a3a8"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:2 Sch:3 Sch:4 Sch:5 Sch:6 Sch:7 Sch:7(1) Sch:7(2) 1 1(1) 1(2) 2 2(a) 2(b) 2(c) 2(d) 2(e) 2(f) 3
4 4(1) 4(2) 5 5(1) 5(2) 6 6(1) 6(2) 6(3)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.DevelopmentFundAct
