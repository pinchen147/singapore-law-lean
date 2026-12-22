import Law
/-! Home Team Corps Act 2017. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.HomeTeamCorpsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (18 files). -/
def source : String := "22e64325eb55c18904e9319165a7c79ba7beeb5003412aa89362b689ed41a293"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 3 3(a) 3(b) 4 4(1) 4(2) 4(3) 5 5(1) 5(1)(a) 5(1)(b) 5(1)(c) 5(1)(d) 5(1)(e) 5(2) 5(3) 5(3)(a)
5(3)(b) 5(4) 6 6(1) 6(1)(a) 6(1)(b) 6(2) 6(3) 6(4) 7 7(1) 7(1)(a) 7(1)(b) 7(2) 7(2)(a) 7(2)(b) 7(3) 7(4) 7(5)
8 8(1) 8(2) 9 9(1) 9(1)(a) 9(1)(b) 9(2) 10 10(1) 10(2) 10(2)(a) 10(2)(b) 10(3) 10(3)(a) 10(3)(b) 11 11(a)
11(b) 12 12(a) 12(b) 12(c) 13 13(1) 13(2) 13(2)(a) 13(2)(a)(i) 13(2)(a)(ii) 13(2)(b) 13(3) 13(3)(a) 13(3)(b)
13(3)(c) 14 15 16 16(1) 16(1)(a) 16(1)(b) 16(2) 17 17(1) 17(2) 17(2)(a) 17(2)(b) 17(2)(c) 17(2)(d) 17(2)(e)
17(2)(f) 17(2)(g) 17(2)(h) 17(2)(i) 18 18(1) 18(1)(a) 18(1)(b) 18(2) 18(3) 18(4) 18(4)(a) 18(4)(b) 18(5) 18(6)
18(6)(a) 18(6)(b) 18(6)(c) 18(6)(d) 18(7) 18(8) 18(8)(a) 18(8)(b) 18(9)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.HomeTeamCorpsAct
