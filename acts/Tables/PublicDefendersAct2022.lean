import Law
/-! Public Defenders Act 2022. Act 23 of 2022. Every provision, in the order printed. -/
namespace Law.PublicDefendersAct2022

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (29 files). -/
def source : String := "df2923c94edcacdc4b6416265ef55309516f3717550dee62fa561e99ddcdcfee"

noncomputable def provisions : Table := table% "
Sch Sch:(a) Sch:(b) Sch:(c) Sch:(c)(i) Sch:(c)(ii) Sch:(c)(iii) Sch:(c)(iv) Sch:(c)(v) Sch:(c)(vi)
Sch:(c)(vii) Sch:(c)(viii) Sch:(c)(ix) Sch:(c)(x) Sch:(c)(xi) Sch:(c)(xii) Sch:(c)(xiii) Sch:(c)(xiv)
Sch:(c)(xv) Sch:(c)(xvi) Sch:(c)(xvii) Sch:(c)(xviii) Sch:(c)(xix) Sch:(c)(xx) Sch:(c)(xxi) Sch:(c)(xxii)
Sch:(c)(xxiii) Sch:(c)(xxiv) Sch:(c)(xxv) Sch:(c)(xxvi) Sch:(c)(xxvii) Sch:(c)(xxix) Sch:(c)(xxx) Sch:(xxxi)
Sch:(xxxii) Sch:(xxxiv) Sch:(xxxv) Sch:(xxxvi) Sch:(d) Sch:(d)(i) Sch:(d)(ii) Sch:(d)(iii) Sch:(d)(iv)
Sch:(d)(v) Sch:(d)(vi) Sch:(d)(vii) Sch:(d)(viii) Sch:(d)(ix) Sch:(d)(x) Sch:(e) Sch:(2) 1 2 2(1) 2(1)(a)
2(1)(b) 2(2) 2(2)(a) 2(2)(b) 2(2)(c) 2(2)(c)(i) 2(2)(c)(ii) 3 3(1) 3(2) 3(3) 3(3)(a) 3(3)(b) 3(4) 3(5) 3(6)
3(6)(a) 3(6)(b) 3(7) 3(8) 3(8)(a) 3(8)(b) 4 4(1) 4(1)(a) 4(1)(b) 4(2) 4(3) 4(3)(a) 4(3)(b) 4(4) 4(5) 4(5)(a)
4(5)(a)(i) 4(5)(a)(ii) 4(5)(b) 5 5(1) 5(1)(a) 5(1)(b) 5(1)(c) 5(1)(d) 5(1)(d)(i) 5(1)(d)(ii) 5(2) 5(3) 6 6(1)
6(2) 6(2)(a) 6(2)(b) 6(2)(c) 6(2)(d) 7 7(1) 7(1)(a) 7(1)(b) 7(1)(c) 7(1)(d) 7(2) 7(3) 8 8(1) 8(1)(a) 8(1)(b)
8(2) 8(2)(a) 8(2)(b) 8(3) 8(4) 8(5) 9 9(1) 9(2) 9(2)(a) 9(2)(b) 9(3) 9(4) 10 10(1) 10(2) 10(3) 10(3)(a)
10(3)(b) 10(3)(c) 10(4) 10(4)(a) 10(4)(b) 10(5) 11 11(1) 11(1)(a) 11(1)(b) 11(1)(c) 11(1)(d) 11(1)(e) 11(2) 12
12(1) 12(1)(a) 12(1)(a)(i) 12(1)(a)(ii) 12(1)(b) 12(1)(b)(i) 12(1)(b)(ii) 12(1)(c) 12(1)(c)(i) 12(1)(c)(i)(A)
12(1)(c)(i)(B) 12(1)(c)(i)(C) 12(1)(c)(ii) 12(1)(d) 12(2) 12(2)(a) 12(2)(b) 12(2)(c) 12(2)(d) 12(2)(e)
12(2)(e)(i) 12(2)(e)(ii) 12(3) 12(3)(a) 12(3)(b) 12(4) 12(4)(a) 12(4)(b) 12(4)(c) 12(5) 12(6) 12(7) 12(7)(a)
12(7)(b) 12(7)(b)(i) 12(7)(b)(ii) 12(8) 12(8)(a) 12(8)(b) 12(9) 12(10) 12(10)(a) 12(10)(b) 12(11) 12(11)(a)
12(11)(b) 13 13(1) 13(1)(a) 13(1)(b) 13(2) 13(2)(a) 13(2)(b) 13(3) 13(4) 13(4)(a) 13(4)(b) 14 14(1) 14(1)(a)
14(1)(b) 14(2) 15 15(1) 15(2) 16 16(1) 16(2) 16(2)(a) 16(2)(b) 16(3) 17 17(1) 17(1)(a) 17(1)(b) 17(2) 17(2)(a)
17(2)(b) 17(3) 17(4) 17(5) 18 18(1) 18(2) 18(3) 19 19(1) 19(1)(a) 19(1)(b) 19(2) 19(2)(a) 19(2)(b) 19(3) 19(4)
20 20(1) 20(1)(a) 20(1)(b) 20(2) 20(3) 20(3)(a) 20(3)(b) 21 21(1) 21(2) 22 22(1) 22(1)(a) 22(1)(a)(i)
22(1)(a)(ii) 22(1)(b) 22(1)(b)(i) 22(1)(b)(ii) 22(2) 22(2)(a) 22(2)(b) 22(3) 22(4) 22(5) 22(6) 23 23(a) 23(b)
23(c) 24 24(a) 24(b) 25 25(1) 25(2) 25(2)(a) 25(2)(b) 25(2)(c) 25(2)(d) 25(2)(e) 25(2)(e)(i) 25(2)(e)(ii)
25(2)(e)(iii) 25(2)(f) 25(2)(g) 25(3) 25(3)(a) 25(3)(b) 25(3)(c) 25(4) 25(5) 25(6) 26 27 27(1) 27(1)(a)
27(1)(b) 27(2) 27(3) 27(3)(a) 27(3)(b) 27(3)(c) 27(4) 27(4)(a) 27(4)(b) 27(4)(c) 27(4)(d) 27(4)(e) 27(4)(f)
27(5) 27(6) 28 28(1) 28(2) 28(3) 28(3)(a) 28(3)(b) Part1 Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.PublicDefendersAct2022
