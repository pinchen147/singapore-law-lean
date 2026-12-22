import Law
/-! Executive Condominium Housing Scheme Act 1996. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ExecutiveCondominiumHousingSchemeAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (14 files). -/
def source : String := "97593f0290a7020302ffbdbda27a80949faf8ece223ef66edca988772bf5bab9"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(2) 2(3) 3 3(1) 3(2) 3(2)(a) 3(2)(b) 3(2)(c) 3(2)(c)(i) 3(2)(c)(ii) 4 4(a) 4(b) 5 5(1) 5(1)(a)
5(1)(b) 5(1)(c) 5(1)(d) 5(2) 5(3) 5(3)(a) 5(3)(b) 5(4) 5(5) 5(6) 5(6)(a) 5(6)(b) 5(7) 5(7)(a) 5(7)(b) 5(8)
5(9) 6 7 7(1) 7(1)(a) 7(1)(b) 7(2) 7(3) 8 8(1) 8(2) 8(3) 8(3)(a) 8(3)(b) 8(3)(c) 8(4) 8(4)(a) 8(4)(b) 8(5)
8(5)(a) 8(5)(b) 8(6) 8(6)(a) 8(6)(b) 8(6)(c) 8(7) 8(8) 8(8)(a) 8(8)(b) 8(9) 8(9)(a) 8(9)(b) 8(10) 9 9(1)
9(1)(a) 9(1)(b) 9(1)(c) 9(1)(d) 9(1)(e) 9(1)(f) 9(1)(g) 9(1)(h) 9(1)(i) 9(1)(j) 9(2) 9(2)(a) 9(2)(b) 9(3)
9(3)(a) 9(3)(b) 9(4) 9(4)(a) 9(4)(b) 9(5) 9(5)(a) 9(5)(b) 9(6) 9(7) 9(7)(a) 9(7)(a)(i) 9(7)(a)(ii) 9(7)(b)
9(8) 9(8)(a) 9(8)(b) 9(9) 9(10) 9(11) 10 11 11(1) 11(1)(a) 11(1)(b) 11(2) 12 13 13(1) 13(1)(a) 13(1)(b) 13(2)
13(3) 14"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ExecutiveCondominiumHousingSchemeAct
