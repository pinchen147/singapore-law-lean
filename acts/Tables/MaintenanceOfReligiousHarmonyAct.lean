import Law
/-! Maintenance of Religious Harmony Act 1990. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.MaintenanceOfReligiousHarmonyAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (19 files). -/
def source : String := "6c3438fea8be5f3181d3d0f8facf178666cf773805ca8e08f64bba367feaab07"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 3 3(1) 3(2) 3(3) 3(4) 3(5) 3(6) 3(7) 3(7)(a) 3(7)(b) 3(7)(c) 3(7)(d) 3(8) 3(8)(a) 3(8)(b)
3(8)(c) 3(8)(d) 3(9) 3(9)(a) 3(9)(b) 3(9)(c) 4 4(1) 4(1)(a) 4(1)(b) 4(2) 4(3) 4(4) 4(5) 4(6) 5 5(1) 5(2) 6
6(1) 6(2) 7 7(1) 7(2) 8 8(1) 8(1)(a) 8(1)(b) 8(1)(c) 8(1)(d) 8(2) 8(2)(a) 8(2)(b) 8(2)(c) 8(3) 8(4) 8(5) 8(6)
9 9(1) 9(1)(a) 9(1)(b) 9(2) 9(3) 9(4) 9(5) 9(6) 10 10(1) 10(2) 11 11(1) 11(2) 11(3) 11(4) 11(5) 12 12(1) 12(2)
12(3) 13 13(1) 13(2) 14 14(1) 14(2) 15 16 16(1) 16(2) 17 18 19 19(a) 19(b) 19(c) Part1 Part2 Part3"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.MaintenanceOfReligiousHarmonyAct
