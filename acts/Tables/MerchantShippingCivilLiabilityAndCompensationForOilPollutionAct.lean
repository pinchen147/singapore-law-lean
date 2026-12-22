import Law
/-! Merchant Shipping (Civil Liability and Compensation for Oil Pollution) Act 1998. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.MerchantShippingCivilLiabilityAndCompensationForOilPollutionAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (39 files). -/
def source : String := "fefb89b837bed3d2bc8716a467dc7851529da293fe6ba3257c4afb167e8109e9"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(2) 2(3) 2(3)(a) 2(3)(b) 2(3)(c) 2(3)(d) 2(3)(e) 3 3(1) 3(1)(a) 3(1)(b) 3(1)(c) 3(2) 3(2)(a) 3(2)(b)
3(3) 3(4) 3(4)(a) 3(4)(b) 3(5) 3(6) 3(6)(a) 3(6)(b) 3(7) 3(8) 4 4(a) 4(b) 4(c) 5 5(1) 5(1)(a) 5(1)(b) 5(1)(c)
5(1)(d) 5(2) 5(2)(a) 5(2)(b) 5(2)(c) 5(2)(d) 5(2)(e) 5(2)(f) 5(3) 5(3)(a) 5(3)(b) 6 6(1) 6(1)(a) 6(1)(b) 6(2)
6(2)(a) 6(2)(b) 6(3) 6(4) 6(5) 7 7(1) 7(2) 7(2)(a) 7(2)(b) 7(3) 7(3)(a) 7(3)(a)(i) 7(3)(a)(ii) 7(3)(b)
7(3)(b)(i) 7(3)(b)(ii) 7(3)(c) 7(4) 7(5) 7(5)(a) 7(5)(b) 7(6) 7(7) 7(8) 8 8(a) 8(b) 9 9(a) 9(b) 10 10(a) 10(b)
12 12(a) 12(b) 13 13(1) 13(2) 13(3) 13(3)(a) 13(3)(b) 13(3)(c) 13(4) 13(4)(a) 13(4)(b) 13(5) 13(6) 13(7) 13(8)
13(9) 13(10) 14 14(1) 14(2) 14(3) 15 15(1) 15(2) 15(3) 15(4) 16 16(1) 16(2) 16(2)(a) 16(2)(b) 16(2)(c)
16(2)(d) 16(2)(e) 16(3) 16(3)(a) 16(3)(b) 16(3)(c) 16(4) 17 18 18(1) 18(2) 18(2)(a) 18(2)(b) 18(3) 18(4) 19 20
20(1) 20(2) 21 22 23 23(1) 23(1)(a) 23(1)(b) 23(1)(c) 23(1)(d) 23(1)(e) 23(2) 24 24(1) 24(2) 24(3) 25 25(1)
25(2) 25(3) 25(4) 25(4)(a) 25(4)(b) 25(5) 25(6) 25(6)(a) 25(6)(b) 25(7) 25(7)(a) 25(7)(b) 25(8) 25(9) 25(9)(a)
25(9)(b) 25(10) 25(10)(a) 25(10)(a)(i) 25(10)(a)(ii) 25(10)(b) 25(11) 26 26(1) 26(2) 26(3) 26(4) 26(5)
26(5)(a) 26(5)(b) 27 27(1) 27(1)(a) 27(1)(a)(i) 27(1)(a)(ii) 27(1)(a)(iii) 27(1)(b) 27(1)(c) 27(2) 27(3) 27(4)
27(5) 27(6) 27(6)(a) 27(6)(a)(i) 27(6)(a)(ii) 27(6)(b) 27(7) 27(7)(a) 27(7)(b) 27(8) 27(9) 28 28(1) 28(1)(a)
28(1)(b) 28(1)(c) 28(1)(d) 28(2) 28(3) 28(4) 28(4)(a) 28(4)(b) 28(4)(c) 28(5) 28(5)(a) 28(5)(a)(i)
28(5)(a)(ii) 28(5)(b) 28(5)(b)(i) 28(5)(b)(ii) 28(6) 28(7) 29 29(1) 29(2) 29(3) 29(4) 29(5) 29(5)(a) 29(5)(b)
30 30(1) 30(1)(a) 30(1)(b) 30(2) 30(3) 31 31(1) 31(2) 32 32(1) 32(2) 32(2)(a) 32(2)(b) 32(2)(c) 32(2)(d)
32(2)(e) 33 34 34(1) 34(1)(a) 34(1)(b) 34(1)(c) 34(2) 34(3) 35 36 37 37(1) 37(2) 38 39 Part1 Part2 Part2Div1
Part2Div2 Part2Div3 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
11"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.MerchantShippingCivilLiabilityAndCompensationForOilPollutionAct
