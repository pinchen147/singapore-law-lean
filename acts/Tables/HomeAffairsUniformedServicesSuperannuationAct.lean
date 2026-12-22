import Law
/-! Home Affairs Uniformed Services Superannuation Act 2001. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.HomeAffairsUniformedServicesSuperannuationAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (26 files). -/
def source : String := "1d92cf9b5c153fbf92312e5042c1077ab36c58ba751a7287dfa5fd3a71273f30"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(1)(a) 3(1)(b) 3(1)(c) 3(1)(d) 3(1)(e) 3(2) 3(2)(a) 3(2)(b) 3(2)(c) 3(3) 3(3)(a) 3(3)(b) 4 4(1)
4(1)(a) 4(1)(b) 4(2) 4(2)(a) 4(2)(b) 4(3) 5 6 6(1) 6(2) 6(3) 6(3)(a) 6(3)(b) 6(4) 6(4)(a) 6(4)(b) 7 7(a) 7(b)
8 8(1) 8(2) 8(3) 8(4) 8(4)(a) 8(4)(b) 8(5) 8(6) 9 9(1) 9(2) 9(3) 10 11 12 12(1) 12(1)(a) 12(1)(b) 12(1)(c)
12(2) 12(3) 12(4) 12(5) 12(6) 12(7) 13 13(1) 13(1)(a) 13(1)(b) 13(1)(c) 13(2) 13(2)(a) 13(2)(b) 14 14(1) 14(2)
15 15(1) 15(2) 15(3) 15(3)(a) 15(3)(b) 15(4) 15(4)(a) 15(4)(b) 15(4)(c) 15(4)(d) 16 16(1) 16(2) 16(2)(a)
16(2)(b) 17 18 18(1) 18(2) 19 19(1) 19(2) 19(3) 19(4) 19(5) 19(6) 20 20(1) 20(1)(a) 20(1)(b) 20(1)(c) 20(2)
20(2)(a) 20(2)(b) 20(2)(c) 20(3) 20(3)(a) 20(3)(b) 20(4) 21 21(1) 21(1)(a) 21(1)(b) 21(1)(c) 21(1)(d) 21(2)
21(2)(a) 21(2)(b) 21(3) 21(4) 21(4)(a) 21(4)(b) 21(5) 21(6) 21(7) 22 22(1) 22(1)(a) 22(1)(b) 22(2) 22(2)(a)
22(2)(b) 23 23(1) 23(1)(a) 23(1)(b) 23(2) 23(3) 23(4) 24 24(1) 24(2) 24(3) 24(4) 24(5) 24(6) 24(7) 24(8) 24(9)
25 25(1) 25(2) 25(3) 25(4) 25(5) 26 26(a) 26(b) 26(c) Part1 Part2 Part3 Part4 Part5"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.HomeAffairsUniformedServicesSuperannuationAct
