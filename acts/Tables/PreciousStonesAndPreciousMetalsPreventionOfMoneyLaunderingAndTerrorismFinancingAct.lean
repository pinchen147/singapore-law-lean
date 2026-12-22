import Law
/-! Precious Stones and Precious Metals (Prevention of Money Laundering and Terrorism Financing) Act 2019. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.PreciousStonesAndPreciousMetalsPreventionOfMoneyLaunderingAndTerrorismFinancingAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (41 files). -/
def source : String := "4fe0cf5736a5aa6f6df13f8cf59389fc300fd71f139d6b255e96a1110889dc46"

noncomputable def provisions : Table := table% "
Sch Sch:Part1 Sch:Part2 Sch:1 Sch:6 1 2 2(a) 2(b) 2(c) 2(d) 2(e) 2(f) 3 3(a) 3(b) 4 4(1) 4(1)(a) 4(1)(b) 4(2)
4(2)(a) 4(2)(b) 4(2)(c) 4(2)(d) 4(3) 4(4) 4(5) 5 6 6(1) 6(2) 7 7(1) 7(1)(a) 7(1)(b) 7(1)(c) 7(2) 7(2)(a)
7(2)(b) 8 8(1) 8(1)(a) 8(1)(b) 8(1)(b)(i) 8(1)(b)(ii) 8(1)(c) 8(1)(d) 8(1)(d)(i) 8(1)(d)(ii) 8(1)(d)(iii)
8(1)(e) 8(2) 8(2)(a) 8(2)(a)(i) 8(2)(a)(ii) 8(2)(b) 8(2)(c) 8(3) 9 9(1) 9(2) 10 10(1) 10(1)(a) 10(1)(b)
10(1)(c) 10(1)(d) 10(1)(e) 10(1)(f) 10(2) 10(2)(a) 10(2)(b) 10(3) 11 11(1) 11(1)(a) 11(1)(b) 11(1)(c) 11(2)
11(2)(a) 11(2)(b) 11(3) 11(4) 11(5) 11(5)(a) 11(5)(b) 12 12(1) 12(2) 12(3) 13 13(1) 13(1)(a) 13(1)(b) 13(1)(c)
13(2) 13(3) 13(3)(a) 13(3)(b) 13(3)(c) 13(4) 14 15 15(a) 15(b) 15(c) 15(d) 16 16(1) 16(1)(a) 16(1)(b) 16(1)(c)
16(1)(d) 16(2) 16(3) 16(4) 16(4)(a) 16(4)(b) 16(5) 16(5)(a) 16(5)(b) 16(5)(c) 16(5)(d) 16(5)(e) 16(6) 17 17(1)
17(2) 17(3) 17(4) 18 18(1) 18(1)(a) 18(1)(b) 18(1)(c) 18(1)(d) 18(2) 18(3) 18(4) 18(5) 19 19(1) 19(2) 19(2)(a)
19(2)(b) 19(3) 20 20(1) 20(1)(a) 20(1)(b) 20(2) 21 21(1) 21(1)(a) 21(1)(b) 21(2) 21(3) 22 22(1) 22(1)(a)
22(1)(b) 22(1)(c) 22(2) 22(2)(a) 22(2)(b) 22(2)(c) 22(2)(d) 22(2)(e) 22(3) 22(4) 22(5) 23 23(1) 23(1)(a)
23(1)(b) 23(1)(c) 23(2) 23(2)(a) 23(2)(b) 23(2)(c) 23(2)(d) 23(2)(e) 23(2)(f) 23(2)(f)(i) 23(2)(f)(ii)
23(2)(f)(iii) 23(3) 23(3)(a) 23(3)(b) 23(3)(c) 23(3)(d) 23(3)(e) 23(3)(e)(i) 23(3)(e)(ii) 23(4) 23(4)(a)
23(4)(b) 24 24(1) 24(1)(a) 24(1)(b) 24(1)(b)(i) 24(1)(b)(ii) 24(1)(c) 24(1)(d) 24(2) 24(3) 24(3)(a) 24(3)(b)
24(3)(c) 24(3)(d) 24(4) 25 25(1) 25(1)(a) 25(1)(b) 25(1)(c) 25(2) 25(3) 25(4) 25(5) 25(6) 25(6)(a) 25(6)(b) 26
27 27(a) 27(b) 27(c) 27(d) 28 28(a) 28(b) 28(c) 28(c)(i) 28(c)(ii) 28(d) 29 29(1) 29(1)(a) 29(1)(b) 29(1)(c)
29(1)(c)(i) 29(1)(c)(ii) 29(1)(d) 29(2) 30 31 31(1) 31(2) 32 32(1) 32(1)(a) 32(1)(b) 32(2) 32(2)(a)
32(2)(a)(i) 32(2)(a)(ii) 32(2)(b) 32(2)(b)(i) 32(2)(b)(ii) 32(2)(b)(iii) 32(3) 32(4) 32(4)(a) 32(4)(b) 32(5)
32(6) 32(6)(a) 32(6)(b) 33 33(1) 33(1)(a) 33(1)(b) 33(2) 33(2)(a) 33(2)(a)(i) 33(2)(a)(ii) 33(2)(a)(iii)
33(2)(b) 33(2)(b)(i) 33(2)(b)(ii) 33(2)(b)(iii) 33(3) 33(4) 33(4)(a) 33(4)(b) 33(5) 33(6) 33(6)(a) 33(6)(b) 34
35 35(1) 35(1)(a) 35(1)(b) 35(2) 35(3) 35(3)(a) 35(3)(b) 35(3)(c) 35(4) 35(5) 35(6) 36 36(a) 36(a)(i)
36(a)(ii) 36(a)(iii) 36(a)(iv) 36(a)(v) 36(b) 37 37(1) 37(2) 37(3) 38 39 39(1) 39(2) 39(2)(a) 39(2)(b)
39(2)(c) 39(2)(c)(i) 39(2)(c)(ii) 39(2)(c)(iii) 39(2)(c)(iv) 39(2)(d) 39(2)(e) 39(2)(f) 39(3) 39(3)(a)
39(3)(b) 40 Part1 Part2 Part2Div1 Part2Div2 Part3 Part4 Part5 Part6"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.PreciousStonesAndPreciousMetalsPreventionOfMoneyLaunderingAndTerrorismFinancingAct
