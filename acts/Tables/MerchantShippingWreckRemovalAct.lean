import Law
/-! Merchant Shipping (Wreck Removal) Act 2017. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.MerchantShippingWreckRemovalAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (33 files). -/
def source : String := "0ae8eb3e4713a70ff9ff16434fb4accd9d873ea639e2c883dd23428f007b4ad0"

noncomputable def provisions : Table := table% "
Sch1 Sch1:Art1 Sch1:Art1(1) Sch1:Art1(2) Sch1:Art1(3) Sch1:Art1(4) Sch1:Art1(4)(a) Sch1:Art1(4)(b)
Sch1:Art1(4)(c) Sch1:Art1(4)(d) Sch1:Art1(5) Sch1:Art1(5)(a) Sch1:Art1(5)(b) Sch1:Art1(6) Sch1:Art1(6)(a)
Sch1:Art1(6)(b) Sch1:Art1(6)(c) Sch1:Art1(6)(d) Sch1:Art1(7) Sch1:Art1(8) Sch1:Art1(9) Sch1:Art1(10)
Sch1:Art1(11) Sch1:Art1(12) Sch1:Art1(13) Sch1:Art2 Sch1:Art2(1) Sch1:Art2(2) Sch1:Art2(3) Sch1:Art2(4)
Sch1:Art2(5) Sch1:Art3 Sch1:Art3(1) Sch1:Art3(2) Sch1:Art3(3) Sch1:Art3(4) Sch1:Art3(5) Sch1:Art4 Sch1:Art4(1)
Sch1:Art4(2) Sch1:Art4(3) Sch1:Art4(4) Sch1:Art4(4)(a) Sch1:Art4(4)(a)(i) Sch1:Art4(4)(a)(ii)
Sch1:Art4(4)(a)(iii) Sch1:Art4(4)(b) Sch1:Art5 Sch1:Art5(1) Sch1:Art5(2) Sch1:Art5(2)(a) Sch1:Art5(2)(b)
Sch1:Art5(2)(c) Sch1:Art5(2)(d) Sch1:Art5(2)(e) Sch1:Art6 Sch1:Art6(a) Sch1:Art6(b) Sch1:Art6(c) Sch1:Art6(d)
Sch1:Art6(e) Sch1:Art6(f) Sch1:Art6(g) Sch1:Art6(h) Sch1:Art6(i) Sch1:Art6(j) Sch1:Art6(k) Sch1:Art6(l)
Sch1:Art6(m) Sch1:Art6(n) Sch1:Art6(o) Sch1:Art7 Sch1:Art7(1) Sch1:Art7(2) Sch1:Art8 Sch1:Art8(1) Sch1:Art8(2)
Sch1:Art8(3) Sch1:Art9 Sch1:Art9(1) Sch1:Art9(1)(a) Sch1:Art9(1)(b) Sch1:Art9(2) Sch1:Art9(3) Sch1:Art9(4)
Sch1:Art9(5) Sch1:Art9(6) Sch1:Art9(6)(a) Sch1:Art9(6)(b) Sch1:Art9(6)(c) Sch1:Art9(7) Sch1:Art9(8)
Sch1:Art9(9) Sch1:Art9(10) Sch1:Art9(11) Sch1:Art10 Sch1:Art10(1) Sch1:Art10(1)(a) Sch1:Art10(1)(b)
Sch1:Art10(1)(c) Sch1:Art10(2) Sch1:Art10(3) Sch1:Art10(4) Sch1:Art11 Sch1:Art11(1) Sch1:Art11(1)(a)
Sch1:Art11(1)(b) Sch1:Art11(1)(c) Sch1:Art11(1)(d) Sch1:Art11(2) Sch1:Art12 Sch1:Art12(1) Sch1:Art12(2)
Sch1:Art12(2)(a) Sch1:Art12(2)(b) Sch1:Art12(2)(c) Sch1:Art12(2)(d) Sch1:Art12(2)(e) Sch1:Art12(2)(f)
Sch1:Art12(2)(g) Sch1:Art12(3) Sch1:Art12(3)(a) Sch1:Art12(3)(b) Sch1:Art12(3)(b)(i) Sch1:Art12(3)(b)(ii)
Sch1:Art12(3)(b)(iii) Sch1:Art12(3)(c) Sch1:Art12(4) Sch1:Art12(5) Sch1:Art12(6) Sch1:Art12(7) Sch1:Art12(8)
Sch1:Art12(9) Sch1:Art12(10) Sch1:Art12(11) Sch1:Art12(12) Sch1:Art12(13) Sch1:Art12(14) Sch1:Art13 Sch1:Art14
Sch1:Art14(1) Sch1:Art14(2) Sch1:Art15 Sch1:Art15(1) Sch1:Art15(2) Sch1:Art15(3) Sch1:Art15(4) Sch1:Art15(5)
Sch1:Art16 Sch1:Art17 Sch1:Art17(a) Sch1:Art17(a)(i) Sch1:Art17(a)(ii) Sch1:Art17(a)(iii) Sch1:Art17(b)
Sch1:Art18 Sch1:Art18(1) Sch1:Art18(2) Sch1:Art19 Sch1:Art19(1) Sch1:Art19(2) Sch1:Art19(3) Sch1:Art20
Sch1:Art20(1) Sch1:Art20(2) Sch1:Art20(2)(a) Sch1:Art20(2)(a)(i) Sch1:Art20(2)(a)(ii) Sch1:Art20(2)(a)(iii)
Sch1:Art20(2)(a)(iv) Sch1:Art20(2)(b) Sch1:Art20(3) Sch1:Art21 Sch1:Art21(1) Sch1:Art21(2) Sch1:Art21(3)
Sch1:Art21(4) Sch1:Art21(5) Sch2 Sch2:(a) Sch2:(a)(i) Sch2:(a)(ii) Sch2:(b) Sch2:(c) 1 2 2(a) 2(b) 2(c) 2(d) 3
4 4(1) 4(2) 4(3) 4(3)(a) 4(3)(b) 4(3)(b)(i) 4(3)(b)(ii) 4(3)(b)(iii) 4(3)(b)(iv) 4(3)(b)(v) 4(4) 4(5) 4(6)
4(7) 5 6 7 7(1) 7(1)(a) 7(1)(b) 7(2) 7(2)(a) 7(2)(b) 7(2)(c) 7(3) 8 8(1) 8(1)(a) 8(1)(b) 8(1)(c) 8(2) 8(3)
8(3)(a) 8(3)(b) 8(3)(c) 9 9(a) 9(b) 10 10(1) 10(1)(a) 10(1)(b) 10(2) 10(3) 10(3)(a) 10(3)(b) 10(3)(c) 10(4)
10(5) 10(6) 11 12 13 13(a) 13(b) 14 14(1) 14(2) 15 15(1) 15(1)(a) 15(1)(b) 15(1)(c) 15(2) 15(2)(a) 15(2)(b)
15(3) 15(3)(a) 15(3)(b) 15(3)(b)(i) 15(3)(b)(ii) 15(4) 15(4)(a) 15(4)(b) 15(5) 15(6) 15(6)(a) 15(6)(b)
15(6)(c) 15(6)(d) 15(7) 15(8) 15(8)(a) 15(8)(b) 16 16(1) 16(2) 16(3) 16(3)(a) 16(3)(b) 16(4) 16(5) 16(5)(a)
16(5)(b) 16(6) 16(6)(a) 16(6)(b) 17 17(1) 17(1)(a) 17(1)(b) 17(2) 17(3) 17(4) 17(5) 18 19 20 20(1) 20(1)(a)
20(1)(b) 20(2) 20(2)(a) 20(2)(b) 20(3) 21 22 23 23(1) 23(1)(a) 23(1)(b) 23(1)(c) 23(1)(d) 23(1)(e) 23(1)(f)
23(1)(g) 23(2) 23(3) 23(4) 23(4)(a) 23(4)(b) 23(4)(c) 23(4)(d) 23(5) 23(5)(a) 23(5)(b) 23(5)(c) 23(6) 24 24(1)
24(1)(a) 24(1)(b) 24(2) 24(2)(a) 24(2)(a)(i) 24(2)(a)(ii) 24(2)(b) 24(2)(b)(i) 24(2)(b)(ii) 24(2)(b)(iii)
24(3) 24(4) 24(4)(a) 24(4)(b) 24(5) 24(6) 24(6)(a) 24(6)(b) 25 25(1) 25(1)(a) 25(1)(b) 25(2) 25(2)(a)
25(2)(a)(i) 25(2)(a)(ii) 25(2)(a)(iii) 25(2)(b) 25(2)(b)(i) 25(2)(b)(ii) 25(2)(b)(iii) 25(3) 25(4) 25(4)(a)
25(4)(b) 25(5) 25(6) 25(6)(a) 25(6)(b) 26 27 28 28(1) 28(1)(a) 28(1)(b) 28(2) 28(3) 28(4) 29 30 30(a) 30(b) 31
31(1) 31(2) 31(2)(a) 31(2)(b) 31(2)(c) 31(2)(d) 31(2)(e) Part1 Part2 Part3 Part4 Part4Div1 Part4Div2 Part4Div3
Part5"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.MerchantShippingWreckRemovalAct
