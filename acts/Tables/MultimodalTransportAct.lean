import Law
/-! Multimodal Transport Act 2021. 2021 Revised Edition. Every provision, in the order printed. -/
namespace Law.MultimodalTransportAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (31 files). -/
def source : String := "7bd7a6d63f61d3f05668db9d3a75658dfb7a5d151321760fb3b3e16c5ee6411c"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(1)(a) 2(1)(b) 2(1)(c) 2(1)(d) 2(2) 2(3) 3 3(1) 3(1)(a) 3(1)(b) 3(2) 4 4(1) 4(2) 4(2)(a) 4(2)(b)
4(2)(c) 4(3) 4(3)(a) 4(3)(b) 4(4) 4(4)(a) 4(4)(a)(i) 4(4)(i) 4(4)(a)(ii) 4(4)(ii) 4(4)(b) 4(4)(c) 4(4)(d)
4(4)(e) 4(5) 4(6) 4(7) 4(8) 5 5(1) 5(1)(a) 5(1)(b) 5(1)(c) 5(1)(d) 5(2) 5(3) 5(3)(a) 5(3)(b) 5(4) 5(5) 5(6) 6
6(1) 6(1)(a) 6(1)(b) 6(1)(c) 6(2) 6(2)(a) 6(2)(b) 6(3) 6(4) 6(5) 6(6) 6(6)(a) 6(6)(b) 6(7) 7 7(1) 7(1)(a)
7(1)(b) 7(1)(c) 7(2) 8 8(a) 8(b) 9 9(1) 9(2) 9(3) 9(4) 9(5) 9(6) 9(7) 9(7)(a) 9(7)(b) 10 10(1) 10(2) 11 11(1)
11(2) 11(2)(a) 11(2)(b) 11(3) 12 13 13(1) 13(1)(a) 13(1)(b) 13(2) 13(2)(a) 13(2)(b) 14 14(a) 14(b) 14(c) 14(d)
14(e) 14(f) 15 15(1) 15(2) 15(2)(a) 15(2)(b) 15(2)(b)(i) 15(2)(b)(ii) 15(2)(b)(iii) 15(2)(b)(iv) 15(2)(b)(v)
15(2)(b)(vi) 15(2)(b)(vii) 15(2)(b)(vii)(A) 15(2)(b)(vii)(B) 15(3) 15(4) 15(5) 15(6) 16 16(1) 16(1)(a)
16(1)(b) 16(2) 16(2)(a) 16(2)(b) 16(2)(c) 17 17(1) 17(1)(a) 17(1)(b) 17(2) 18 19 20 21 22 22(a) 22(b) 23 23(1)
23(1)(a) 23(1)(b) 23(2) 23(2)(a) 23(2)(b) 24 24(1) 24(1)(a) 24(1)(b) 24(1)(c) 24(2) 24(3) 24(4) 24(4)(a)
24(4)(b) 24(5) 24(6) 24(6)(a) 24(6)(b) 24(7) 24(8) 24(9) 25 25(1) 25(2) 26 26(a) 26(b) 26(b)(i) 26(b)(ii) 27
27(1) 27(1)(a) 27(1)(b) 27(1)(c) 27(1)(d) 27(2) 28 28(1) 28(1)(a) 28(1)(b) 28(2) 28(3) 29 29(a) 29(b) 30 30(1)
30(1)(a) 30(1)(b) 30(2) 31 Part1 Part2 Part3 Part4 Part5 Part6"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.MultimodalTransportAct
