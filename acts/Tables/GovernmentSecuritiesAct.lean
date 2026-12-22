import Law
/-! Government Securities Act 1992. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.GovernmentSecuritiesAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (40 files). -/
def source : String := "484ff7b7b73bf0f59909680437e51b4499cc127d6f2408ac35f81286a031e19a"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(1)(a) 3(1)(b) 3(1)(c) 3(1)(d) 3(2) 4 4(1) 4(2) 5 5(a) 5(b) 5(b)(i) 5(b)(ii) 6 6(a) 6(b) 6(c) 7 8
9 10 11 11(1) 11(2) 11(3) 11A 11A(1) 11A(2) 11A(3) 12 13 14 14(1) 14(1)(a) 14(1)(b) 14(2) 15 15(1) 15(2) 15(3)
16 16(1) 16(1)(a) 16(1)(b) 16(2) 16(3) 17 17(a) 17(b) 18 18(1) 18(1)(a) 18(1)(b) 18(1)(b)(i) 18(1)(b)(ii)
18(1)(b)(iii) 18(1)(c) 18(2) 18A 19 19(1) 19(2) 19(2)(a) 19(2)(b) 19(2)(c) 19(2)(d) 19(3) 20 20(1) 20(2)
20(2)(a) 20(2)(b) 20(3) 20(3)(a) 20(3)(b) 20(4) 20(5) 21 21(1) 21(1)(a) 21(1)(b) 21(2) 22 22(1) 22(2) 23 23(1)
23(2) 23(3) 23(3)(a) 23(3)(b) 24 24(1) 24(1)(a) 24(1)(b) 24(1)(b)(i) 24(1)(b)(ii) 24(2) 24(3) 24(4) 24A 24A(1)
24A(2) 24A(2)(a) 24A(2)(b) 24A(3) 24A(4) 24A(5) 25 25(1) 25(2) 25(3) 25(4) 26 27 27(1) 27(2) 27(3) 27(4) 27(5)
27(6) 27(7) 28 29 29A 29A(1) 29A(1)(a) 29A(1)(b) 29A(2) 29A(2)(a) 29A(2)(b) 29A(2)(c) 29A(3) 29A(4) 29A(4)(a)
29A(4)(b) 29A(4)(c) 29A(5) 29A(6) 29A(6)(a) 29A(6)(b) 29B 29B(1) 29B(2) 29B(3) 29B(4) 29B(4)(a) 29B(4)(b)
29B(4)(c) 29B(5) 29B(5)(a) 29B(5)(b) 29B(6) 29C 29C(1) 29C(1)(a) 29C(1)(b) 29C(2) 29C(2)(a) 29C(2)(b)
29C(2)(c) 29C(3) 29C(4) 29D 29D(1) 29D(1)(a) 29D(1)(a)(i) 29D(1)(a)(ii) 29D(1)(b) 29D(1)(c) 29D(1)(d)
29D(1)(e) 29D(1)(f) 29D(1)(g) 29D(1)(h) 29D(1)(i) 29D(2) 29D(2)(a) 29D(2)(b) 29D(3) 29D(4) 29D(5) 29D(6)
29D(7) 29D(8) 29D(8)(a) 29D(8)(b) 29D(9) 29D(10) 29E 29E(1) 29E(1)(a) 29E(1)(b) 29E(1)(c) 29E(2) 29E(2)(a)
29E(2)(b) 29E(3) 29E(4) 29F 29F(1) 29F(1)(a) 29F(1)(b) 29F(1)(c) 29F(2) 29F(2)(a) 29F(2)(b) 29F(2)(c)
29F(2)(c)(i) 29F(2)(c)(ii) 29F(3) 29F(4) 29F(4)(a) 29F(4)(b) 29F(5) 29F(6) 29F(7) 30 30(1) 30(2) 31 31(1)
31(1)(a) 31(1)(b) 31(1)(c) 31(1)(d) 31(1)(e) 31(1)(f) 31(1)(g) 31(2) 31(3) 31(3)(a) 31(3)(b) Part1 Part2 Part3
Part4 Part5 Part6 Part7 Part7A Part8"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.GovernmentSecuritiesAct
