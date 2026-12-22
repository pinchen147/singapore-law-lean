import Law
/-! Government Proceedings Act 1956. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.GovernmentProceedingsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (38 files). -/
def source : String := "1372817ed4bbca0502eaa83f5769d4403338b6c72a1440843990b742affb35eb"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(2) 2(3) 3 4 4(a) 4(b) 4(c) 4(d) 5 6 6(1) 6(2) 6(3) 6(4) 7 7(1) 7(2) 7(2)(a) 7(2)(b) 7(2)(c) 7(2)(d)
7(3) 8 8(1) 8(2) 9 9(1) 9(1)(a) 9(1)(b) 9(1)(c) 9(1)(d) 9(1)(e) 9(1)(f) 9(1)(g) 9(1)(h) 9(1)(i) 9(2) 9(3) 10
10(1) 10(2) 11 12 12(1) 12(2) 13 14 14(1) 14(1)(a) 14(1)(a)(i) 14(1)(i) 14(1)(a)(ii) 14(1)(ii) 14(1)(a)(ii)(A)
14(1)(ii)(A) 14(1)(a)(ii)(B) 14(1)(ii)(B) 14(1)(b) 14(2) 14(2)(a) 14(2)(b) 14(3) 14(3)(a) 14(3)(b) 14(3)(c)
14(4) 14(5) 15 15(1) 15(2) 16 17 17(1) 17(2) 18 19 19(1) 19(2) 19(3) 19(4) 19(5) 20 21 21(1) 21(2) 21(3) 22 23
23(1) 23(2) 23(3) 24 24(1) 24(2) 24(2)(a) 24(2)(b) 24(3) 24(4) 25 25(1) 25(2) 25(3) 26 27 27(1) 27(1)(a)
27(1)(b) 27(2) 28 29 29(1) 29(1)(a) 29(1)(b) 29(2) 29(3) 29(4) 29(5) 29(6) 29(7) 30 30(1) 30(2) 31 31(1) 31(2)
31(3) 31(4) 31(5) 32 32(1) 32(2) 32(3) 33 33(1) 33(2) 33(3) 33(4) 34 34(1) 34(1)(a) 34(1)(b) 34(2) 35 35(1)
35(2) 35(3) 36 37 37(1) 37(2) 37(2)(a) 37(2)(b) 37(2)(c) 37(2)(d) 37(2)(e) 37(2)(e)(i) 37(2)(e)(ii)
37(2)(e)(iii) 37(3) 37(4) 38 38(1) 38(2) 38(2)(a) 38(2)(b) 38(2)(c) 38(2)(d) 38(2)(e) 38(2)(f) 38(3) Part1
Part2 Part3 Part4 Part5"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.GovernmentProceedingsAct
