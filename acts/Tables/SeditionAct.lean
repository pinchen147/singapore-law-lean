import Law
/-! Sedition Act 1948. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SeditionAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (11 files). -/
def source : String := "90c62b0d90be229fb32cc0fe76535fb0d3d7b512605fddcac6955a5b6214ede4"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(1)(a) 3(1)(b) 3(1)(c) 3(1)(d) 3(1)(e) 3(2) 3(2)(a) 3(2)(b) 3(2)(c) 3(2)(d) 3(3) 4 4(1) 4(1)(a)
4(1)(b) 4(1)(c) 4(1)(d) 4(2) 5 5(1) 5(2) 6 6(1) 6(2) 7 8 8(1) 8(2) 9 9(1) 9(1)(a) 9(1)(b) 9(1)(c) 9(2) 9(3) 10
10(1) 10(2) 10(3) 10(4) 10(5) 10(6) 10(7) 10(8) 10(9) 11"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SeditionAct
