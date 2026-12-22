import Law
/-! Legitimacy Act 1934. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.LegitimacyAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (12 files). -/
def source : String := "8185dd0ebb15f1acb8b96704d430f0e27093c2fca740407cd219238c0d3dc04c"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:1(a) Sch:1(b) Sch:2 Sch:3 Sch:4 Sch:5 Sch:6 1 2 3 3(1) 3(2) 3(3) 3(4) 4 4(1) 4(2) 4(3) 4(4) 4(5)
4(6) 4(6)(a) 4(6)(b) 4(7) 4(8) 4(9) 5 5(1) 5(1)(a) 5(1)(b) 5(2) 5(3) 6 7 8 9 9(1) 9(2) 9(3) 10 10(1) 10(2) 11"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.LegitimacyAct
