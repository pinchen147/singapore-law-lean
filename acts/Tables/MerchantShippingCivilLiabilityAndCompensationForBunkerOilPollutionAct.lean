import Law
/-! Merchant Shipping (Civil Liability and Compensation for Bunker Oil Pollution) Act 2008. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.MerchantShippingCivilLiabilityAndCompensationForBunkerOilPollutionAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (29 files). -/
def source : String := "a13b4dc73a00bb293e41badfeb6d6b92729685b0ff7ab3636d948e3b4edaf475"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(2) 2(2)(a) 2(2)(b) 2(2)(c) 2(2)(d) 2(2)(e) 2(3) 2(3)(a) 2(3)(b) 3 3(1) 3(1)(a) 3(1)(b) 3(1)(c) 3(2)
3(2)(a) 3(2)(b) 3(3) 3(3)(a) 3(3)(b) 3(4) 3(5) 3(5)(a) 3(5)(b) 3(6) 3(7) 4 4(a) 4(b) 4(c) 5 5(1) 5(1)(a)
5(1)(b) 5(1)(c) 5(1)(d) 5(2) 5(2)(a) 5(2)(b) 5(2)(c) 5(2)(d) 5(2)(e) 5(3) 5(3)(a) 5(3)(b) 6 6(1) 6(2) 6(3)
6(4) 6(5) 7 7(1) 7(2) 7(2)(a) 7(2)(b) 7(3) 7(3)(a) 7(3)(a)(i) 7(3)(a)(ii) 7(3)(b) 7(3)(b)(i) 7(3)(b)(ii)
7(3)(c) 7(4) 7(5) 7(5)(a) 7(5)(b) 7(6) 7(7) 7(8) 8 8(a) 8(b) 9 9(a) 9(b) 10 10(a) 10(b) 11 11(a) 11(b) 12
12(1) 12(2) 12(2)(a) 12(2)(b) 12(3) 12(3)(a) 12(3)(b) 12(3)(c) 12(4) 12(4)(a) 12(4)(b) 12(5) 12(6) 12(7) 12(8)
12(9) 13 13(1) 13(2) 13(3) 14 14(1) 14(2) 14(3) 14(4) 15 15(1) 15(2) 15(2)(a) 15(2)(b) 15(2)(c) 15(2)(d)
15(2)(e) 15(3) 15(3)(a) 15(3)(b) 15(3)(c) 15(4) 16 17 17(1) 17(2) 17(3) 17(4) 18 19 19(1) 19(2) 20 21 22 23
23(1) 23(1)(a) 23(1)(b) 23(1)(c) 23(2) 23(3) 24 24(1) 24(1)(a) 24(1)(b) 24(2) 24(3) 24(3)(a) 24(3)(b) 24(4)
24(4)(a) 24(4)(b) 24(5) 24(5)(a) 24(5)(b) 24(6) 25 26 27 27(1) 27(2) 27(3) 28 29 29(1) 29(2) 29(2)(a) 29(2)(b)
29(2)(c) 29(2)(d) 29(2)(e) Part1 Part2 Part2Div1 Part2Div2 Part2Div3 Part3"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.MerchantShippingCivilLiabilityAndCompensationForBunkerOilPollutionAct
