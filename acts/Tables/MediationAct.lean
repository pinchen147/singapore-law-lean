import Law
/-! Mediation Act 2017. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.MediationAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (16 files). -/
def source : String := "da75c95a515ebf4e878c974350af05c45a865d31bb55e4e0d69d074feee6a0b5"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(1)(a) 2(1)(b) 2(1)(c) 2(2) 3 3(1) 3(1)(a) 3(1)(b) 3(1)(c) 3(1)(d) 3(2) 3(2)(a) 3(2)(b) 3(3) 3(4) 4
4(1) 4(2) 4(3) 4(4) 4(5) 4(6) 5 6 6(1) 6(1)(a) 6(1)(b) 6(2) 6(2)(a) 6(2)(b) 6(2)(c) 6(3) 6(3)(a) 6(3)(b) 6(4)
6(5) 6(5)(a) 6(5)(b) 6(6) 7 7(1) 7(1)(a) 7(1)(b) 7(2) 8 8(1) 8(2) 8(3) 8(4) 9 9(1) 9(2) 9(2)(a) 9(2)(a)(i)
9(2)(a)(ii) 9(2)(b) 9(2)(c) 9(2)(c)(i) 9(2)(c)(ii) 9(2)(d) 9(2)(e) 9(2)(f) 9(2)(g) 9(2)(h) 9(2)(i) 9(2)(j)
9(3) 9(3)(a) 9(3)(b) 9(3)(c) 9(3)(d) 9(4) 10 11 11(1) 11(2) 11(2)(a) 11(2)(b) 11(2)(c) 11(3) 11(3)(a) 11(3)(b)
11(3)(c) 12 12(1) 12(2) 12(2)(a) 12(2)(b) 12(3) 12(3)(a) 12(3)(b) 12(3)(c) 12(4) 12(4)(a) 12(4)(b) 12(4)(c)
12(4)(d) 12(4)(e) 12(5) 12(6) 12(6)(a) 12(6)(b) 13 13(1) 13(2) 14 14(1) 14(1)(a) 14(1)(b) 14(2) 15 15(1) 15(2)
16 16(1) 16(2) 16(2)(a) 16(2)(b) 16(3)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.MediationAct
