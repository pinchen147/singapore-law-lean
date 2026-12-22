import Law
/-! Military Manoeuvres Act 1905. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.MilitaryManoeuvresAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (14 files). -/
def source : String := "9fb400308032200dd68cf49adbf3a3558320707bdb34d38d9411f84ca1b16e89"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(1)(a) 2(1)(b) 2(2) 2(3) 3 3(1) 3(1)(a) 3(1)(b) 3(2) 4 4(1) 4(2) 5 5(1) 5(2) 6 6(1) 6(1)(a) 6(1)(b)
6(1)(c) 6(1)(d) 6(2) 7 8 8(1) 8(1)(a) 8(1)(b) 8(2) 8(3) 9 9(1) 9(1)(a) 9(1)(b) 9(2) 9(2)(a) 9(2)(b) 9(2)(c) 10
10(1) 10(1)(a) 10(1)(b) 10(2) 10(2)(a) 10(2)(b) 10(2)(c) 11 11(1) 11(1)(a) 11(1)(b) 11(1)(c) 11(2) 11(3) 11(4)
11(5) 11(6) 12 13 13(1) 13(2) 13(3) 14 14(1) 14(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.MilitaryManoeuvresAct
