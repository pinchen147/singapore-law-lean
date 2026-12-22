import Law
/-! Defamation Act 1957. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.DefamationAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (22 files). -/
def source : String := "c4e83cbbcde07e3e68ef8ebf3f3dd00b69a95b1d6f9faf871584fa32123a84a4"

noncomputable def provisions : Table := table% "
Sch Sch:Part1 Sch:Part2 Sch:1 Sch:1(a) Sch:1(b) Sch:1(c) Sch:1(d) Sch:1(e) Sch:2 Sch:3 Sch:3(a) Sch:3(b) Sch:4
Sch:5 1 2 3 4 5 6 6(1) 6(1)(a) 6(1)(b) 6(2) 7 7(1) 7(1)(a) 7(1)(b) 7(2) 7(3) 7(3)(a) 7(3)(b) 7(4) 7(4)(a)
7(4)(b) 7(5) 7(5)(a) 7(5)(b) 7(6) 8 9 10 10(1) 10(2) 11 11(1) 11(2) 12 12(1) 12(2) 12(3) 12(4) 13 13(1) 13(2)
13(3) 14 15 16 17 17(1) 17(2) 17(3) 17(4) 17(5) 18 19 20 21 Part1 Part2"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.DefamationAct
