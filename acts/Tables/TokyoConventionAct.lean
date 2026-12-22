import Law
/-! Tokyo Convention Act 1971. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.TokyoConventionAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (9 files). -/
def source : String := "b057989620b492f277d518e233a6fa4d8f824877998a2596b0e7e2bd8f95419e"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(1)(a) 2(1)(b) 2(2) 2(2)(a) 2(2)(b) 2(2)(c) 2(3) 2(4) 3 3(1) 3(2) 3(2)(a) 3(2)(b) 3(3) 3(4) 3(5)
3(6) 4 4(1) 4(1)(a) 4(1)(b) 4(1)(c) 4(2) 5 5(1) 5(2) 5(2)(a) 5(2)(a)(i) 5(2)(a)(ii) 5(2)(b) 5(2)(c) 5(2)(d)
5(2)(e) 5(3) 5(3)(a) 5(3)(b) 5(4) 5(5) 5(5)(a) 5(5)(b) 5(6) 5(7) 5(7)(a) 5(7)(b) 5(8) 5(8)(a) 5(8)(a)(i)
5(8)(a)(ii) 5(8)(b) 5(8)(b)(i) 5(8)(i) 5(8)(b)(ii) 5(8)(ii) 5(9) 5(9)(a) 5(9)(a)(i) 5(9)(i) 5(9)(a)(ii)
5(9)(ii) 5(9)(b) 5(9)(b)(i) 5(9)(b)(ii) 5(10) 5(10)(a) 5(10)(b) 5(11) 5(11)(a) 5(11)(b) 5(11)(c) 5(11)(d)
5(11)(e) 5(11)(f) 5(11)(g) 6 6(1) 6(1)(a) 6(1)(b) 6(2) 6(3) 6(4) 6(5) 6A 6A(a) 6A(b) 6A(c) 6A(d) 6A(e) 6A(f)
6B 7"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.TokyoConventionAct
