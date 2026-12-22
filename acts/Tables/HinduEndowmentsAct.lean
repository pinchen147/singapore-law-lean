import Law
/-! Hindu Endowments Act 1968. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.HinduEndowmentsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (39 files). -/
def source : String := "3f04fb58ee654ca25ae64ed4b92dcc2ccae611f8e5d640507cbda2470a368510"

noncomputable def provisions : Table := table% "
1 2 3 4 4(1) 4(2) 5 5(1) 5(1)(a) 5(1)(b) 5(1)(c) 5(1)(d) 5(2) 5(3) 5(4) 5(4)(a) 5(4)(b) 5(5) 6 6(1) 6(2) 7 8
8(a) 8(b) 8(c) 8(d) 9 9(a) 9(b) 9(c) 9(d) 10 10(1) 10(2) 11 11(1) 11(2) 11(3) 11(4) 12 12(1) 12(2) 13 13(1)
13(2) 13(3) 13(3)(a) 13(3)(b) 13(3)(c) 14 14(1) 14(2) 15 15(1) 15(2) 15(3) 16 16(1) 16(2) 16(3) 17 17(1)
17(1)(a) 17(1)(b) 17(1)(c) 17(2) 17A 17A(a) 17A(b) 17A(c) 18 18(1) 18(1)(a) 18(1)(b) 18(1)(c) 18(2) 19 19(1)
19(2) 19(3) 20 20(1) 20(2) 20(3) 20(4) 20(5) 20(5)(a) 20(5)(b) 20(6) 20(7) 20(8) 21 21(a) 21(b) 21(c) 21(c)(i)
21(c)(ii) 21(c)(iii) 21(c)(iv) 21(d) 21(e) 22 22(1) 22(1)(a) 22(1)(b) 22(1)(c) 22(1)(d) 22(1)(e) 22(1)(f)
22(2) 23 24 25 25(1) 25(2) 25(3) 25(4) 26 26(1) 26(2) 26(3) 26(4) 26(5) 27 27(1) 27(2) 28 28(a) 28(b) 28(c)
28(d) 28(e) 28(f) 28(g) 28(h) 28(i) 29 29(1) 29(2) 29(3) 30 30(a) 30(b) 30(b)(i) 30(b)(ii) 31 32 32(1) 32(2)
32(3) 33 33(1) 33(2) 34 34(1) 34(2) 34(3) 34A 34A(a) 34A(b) 34A(c) 35 35(1) 35(2) 36 37 37(1) 37(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.HinduEndowmentsAct
