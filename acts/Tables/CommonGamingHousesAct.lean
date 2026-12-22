import Law
/-! Common Gaming Houses Act 1961. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.CommonGamingHousesAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (25 files). -/
def source : String := "9003bb52c67771cdeead4cc380b9d42b9b5b5c0584ab95d97e9d9feff479d420"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(2) 2(2)(a) 2(2)(b) 2(2)(c) 2(3) 2(3)(a) 2(3)(b) 2(4) 2A 3 4 4(1) 4(1)(a) 4(1)(b) 4(1)(c) 4(1)(d)
4(1)(e) 4(1)(e)(i) 4(1)(e)(ii) 4(2) 4(2)(a) 4(2)(b) 4(2)(c) 4(3) 5 5(a) 5(b) 5(c) 5(d) 6 7 8 8(1) 8(2) 8(3)
8(4) 8(5) 8(5)(a) 8(5)(b) 8(5)(c) 8(6) 8(7) 8(8) 8(8)(a) 8(8)(b) 8(8)(c) 9 9(1) 9(2) 9(3) 10 11 11(1) 11(2)
11(3) 12 13 13(1) 13(2) 13(3) 14 15 16 16(1) 16(1)(a) 16(1)(b) 16(1)(c) 16(1)(d) 16(2) 17 18 19 19(1) 19(2)
19(3) 20 20(1) 20(2) 20(3) 21 22 23 24 24(1) 24(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.CommonGamingHousesAct
