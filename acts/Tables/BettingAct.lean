import Law
/-! Betting Act 1960. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.BettingAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (24 files). -/
def source : String := "f374d287b497b5df04604b7ba7698ba195e23de47ef5759b792e0ae854ffaec4"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(1)(a) 2(1)(b) 2(1)(c) 2(2) 2(3) 2(4) 2(5) 2A 3 3(1) 3(1)(a) 3(1)(b) 3(1)(c) 3(1)(d) 3(1)(e) 3(2)
3(2)(a) 3(2)(b) 3(2)(c) 3(3) 4 5 5(1) 5(2) 5(3) 5(3)(a) 5(3)(b) 5(3)(c) 5(4) 5(5) 5(6) 6 7 7(1) 7(2) 8 8(1)
8(2) 9 9(1) 9(1)(a) 9(1)(b) 9(1)(c) 9(2) 9(2)(a) 9(2)(b) 9(2)(c) 10 11 11(1) 11(2) 11(3) 12 13 14 14(a) 14(b)
14(c) 14(d) 15 16 16(1) 16(2) 16(3) 17 18 18(1) 18(2) 18(3) 19 19(1) 19(2) 20 21 22 22(1) 22(1)(a) 22(1)(b)
22(2) 22(3) 23"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.BettingAct
