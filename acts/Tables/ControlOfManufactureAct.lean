import Law
/-! Control of Manufacture Act 1959. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ControlOfManufactureAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (19 files). -/
def source : String := "429cf15fa5086dbb78712d2fb30306c165db29473af373c82a650067b65da27c"

noncomputable def provisions : Table := table% "
Sch1 Sch1:1 Sch2 Sch2:1 1 2 2(a) 2(b) 2(c) 3 4 4(1) 4(2) 5 5(1) 5(2) 5(3) 5(3)(a) 5(3)(b) 5(4) 5(5) 5(6) 6
6(1) 6(1)(a) 6(1)(b) 6(1)(c) 6(2) 6(3) 6(4) 6(5) 6(6) 7 7(1) 7(2) 7(3) 8 8(1) 8(2) 8(3) 8(3)(a) 8(3)(b) 8(4) 9
10 11 12 12(1) 12(2) 12(3) 13 14 14(1) 14(2) 14(3) 15 16 16(a) 16(b) 16(c) 16(d) 17"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ControlOfManufactureAct
