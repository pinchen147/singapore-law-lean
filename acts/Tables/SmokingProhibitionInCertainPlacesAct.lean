import Law
/-! Smoking (Prohibition in Certain Places) Act 1992. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SmokingProhibitionInCertainPlacesAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (18 files). -/
def source : String := "9dc140f37f204ec5c4558b249284e0e05032445d7fd504f135d6a4076253e01c"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 3 3(1) 3(2) 3A 3A(1) 3A(1)(a) 3A(1)(b) 3A(1)(b)(i) 3A(1)(b)(ii) 3A(1)(b)(iii) 3A(1)(b)(iv)
3A(1)(c) 3A(2) 3A(3) 3A(3)(a) 3A(3)(b) 3A(4) 3B 3B(1) 3B(1)(a) 3B(1)(b) 3B(2) 3C 3C(1) 3C(2) 3C(2)(a) 3C(2)(b)
3C(2)(c) 3C(3) 3C(4) 3C(4)(a) 3C(4)(b) 3C(5) 3C(6) 3C(6)(a) 3C(6)(b) 3C(7) 3C(7)(a) 3C(7)(b) 3D 3D(1) 3D(2)
3D(2)(a) 3D(2)(b) 3D(2)(c) 3D(3) 3D(4) 3D(4)(a) 3D(4)(b) 3D(5) 3D(6) 3D(7) 3D(8) 3D(8)(a) 3D(8)(b) 3D(8)(c)
3D(8)(d) 3D(9) 4 4(1) 4(2) 4(3) 4(4) 4(5) 4(6) 4(7) 4(7)(a) 4(7)(b) 4A 4A(1) 4A(1)(a) 4A(1)(b) 4A(1)(c)
4A(1)(d) 4A(1)(e) 4A(1)(e)(i) 4A(1)(e)(ii) 4A(1)(f) 4A(2) 4A(2)(a) 4A(2)(b) 4A(2)(b)(i) 4A(2)(b)(ii) 4A(3)
4A(3)(a) 4A(3)(b) 4A(4) 4A(4)(a) 4A(4)(b) 4A(4)(c) 4A(4)(d) 4B 4B(1) 4B(1)(a) 4B(1)(b) 4B(1)(c) 4B(1)(d) 4B(2)
5 5(1) 5(1)(a) 5(1)(b) 5(2) 5(3) 6 6(1) 6(1)(a) 6(1)(b) 6(2) 6(2)(a) 6(2)(b) 6(3) 6(3)(a) 6(3)(b) 6(4) 6(4)(a)
6(4)(b) 6(5) 6(6) 6(7) 6(8) 7 7(1) 7(2) 7(3) 8 8(1) 8(2) 9 10 11 11(1) 11(2) 12"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SmokingProhibitionInCertainPlacesAct
