import Law
/-! Goods and Services Tax Voucher Fund Act 2012. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.GoodsAndServicesTaxVoucherFundAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (20 files). -/
def source : String := "0236c8916e3d927ae154e61ae753fbc296dc68243fbd21f6826316737e80c828"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 3(2)(a) 3(2)(b) 3(2)(c) 3(2)(d) 3(3) 3(4) 3(5) 4 4(1) 4(1)(a) 4(1)(b) 4(1)(c) 4(2) 5 5(a) 5(b)
5(b)(i) 5(b)(ii) 6 6(1) 6(2) 7 8 8(1) 8(2) 8(3) 8(3)(a) 8(3)(b) 8A 9 9(1) 9(1)(a) 9(1)(b) 9(2) 9(2)(a) 9(2)(b)
9(3) 10 10(1) 10(1)(a) 10(1)(b) 10(2) 11 11(a) 11(b) 11(c) 11(d) 12 13 13(a) 13(b) 13(c) 14 14(1) 14(2) 14(3)
15 16 16(a) 16(b) 17 17(1) 17(1)(a) 17(1)(b) 17(2) 17(3) 17(3)(a) 17(3)(b) 17(4) 17(4)(a) 17(4)(b) 17(5)
17(5)(a) 17(5)(b) 18 18(1) 18(1)(a) 18(1)(b) 18(2) 18(3) 19 19(1) 19(2) 19(2)(a) 19(2)(b) 19(2)(c) 19(2)(d)
Part1 Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.GoodsAndServicesTaxVoucherFundAct
