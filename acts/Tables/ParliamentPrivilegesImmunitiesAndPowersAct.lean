import Law
/-! Parliament (Privileges, Immunities and Powers) Act 1962. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ParliamentPrivilegesImmunitiesAndPowersAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (41 files). -/
def source : String := "83e80f5c6b16cb6a7790c1edce4edd87974b3fe66e48dbd9ea1490775b639ad9"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 3(3) 4 5 6 6(1) 6(2) 7 7(1) 7(2) 8 9 9(1) 9(1)(a) 9(1)(b) 9(2) 10 11 11(a) 11(b) 11A 11A(1)
11A(1)(a) 11A(1)(b) 11A(2) 11A(2)(a) 11A(2)(a)(i) 11A(2)(i) 11A(2)(a)(ii) 11A(2)(ii) 11A(2)(b) 11A(2)(b)(i)
11A(2)(b)(ii) 11A(2)(c) 11A(2)(c)(i) 11A(2)(c)(ii) 11A(2)(d) 11A(2)(d)(i) 11A(2)(d)(ii) 11A(3) 11A(3)(a)
11A(3)(b) 11A(3)(b)(i) 11A(3)(b)(ii) 11A(3)(c) 11A(3)(d) 11A(3)(d)(i) 11A(3)(d)(ii) 11A(3)(e) 11A(4) 11A(5)
11A(6) 11A(6)(a) 11A(6)(b) 11A(6)(b)(i) 11A(6)(b)(ii) 11A(6)(c) 11A(6)(d) 11A(6)(d)(i) 11A(6)(d)(ii) 11A(6)(e)
11A(6)(f) 11A(6)(g) 11A(6)(h) 11A(7) 11A(8) 12 13 13(1) 13(2) 13(3) 13(4) 14 14(a) 14(b) 15 15(a) 15(b) 16
16(1) 16(1)(a) 16(1)(b) 16(2) 16(3) 17 17(1) 17(2) 17(3) 18 18(a) 18(b) 19 20 20(1) 20(1)(a) 20(1)(b) 20(1)(c)
20(1)(d) 20(2) 20(3) 20(4) 20(4)(a) 20(4)(b) 20(4)(c) 20(4)(d) 21 21(1) 21(1)(a) 21(1)(b) 21(1)(c) 21(2) 21(3)
21(4) 21(5) 21(6) 22 22(1) 22(2) 22(3) 23 23(1) 23(2) 24 25 25(1) 25(2) 25(3) 25(4) 26 26(1) 26(2) 26(3) 26(4)
27 27(1) 27(2) 28 29 29(1) 29(2) 29(3) 30 30(1) 30(2) 30(3) 30(4) 30(5) 30(6) 31 31(a) 31(b) 31(c) 31(d) 31(e)
31(f) 31(g) 31(h) 31(i) 31(j) 31(k) 31(l) 31(m) 31(n) 31(o) 31(p) 31(q) 31(r) 32 33 33(1) 33(2) 34 35 35(1)
35(1)(a) 35(1)(b) 35(2) 35(3) 36 36(1) 36(1)(a) 36(1)(b) 36(1)(c) 36(2) 37 38 39 40 Part1 Part2 Part3 Part4
Part5 Part6"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ParliamentPrivilegesImmunitiesAndPowersAct
