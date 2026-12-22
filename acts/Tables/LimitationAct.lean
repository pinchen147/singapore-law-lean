import Law
/-! Limitation Act 1959. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.LimitationAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (39 files). -/
def source : String := "f09ebe0a4cdcd45aa0348b0acc740194971cbfa27f4e3f1f056addc885228b84"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(2) 2(3) 2(4) 2(5) 2(6) 2(6)(a) 2(6)(b) 2(6)(c) 3 4 5 6 6(1) 6(1)(a) 6(1)(b) 6(1)(c) 6(1)(d) 6(2)
6(3) 6(4) 6(5) 6(6) 6(6)(a) 6(6)(b) 6(7) 6A 6A(1) 6A(2) 6A(3) 6A(3)(a) 6A(3)(b) 6A(4) 6A(5) 6A(6) 7 7(1) 7(2)
8 8(a) 8(b) 8(c) 8(d) 9 9(1) 9(2) 9(3) 10 10(1) 10(2) 10(3) 11 11(1) 11(2) 11(3) 11(4) 12 12(1) 12(2) 12(3)
12(4) 13 13(1) 13(2) 13(3) 13(4) 13(5) 14 14(1) 14(2) 15 15(1) 15(2) 15(3) 15(4) 15(4)(a) 15(4)(b) 17 18 19 20
21 21(1) 21(2) 21(3) 21(4) 21(5) 21(6) 21(7) 21(7)(a) 21(7)(b) 21(8) 22 22(1) 22(1)(a) 22(1)(b) 22(2) 22(3)
22(4) 23 23(a) 23(b) 24 24(1) 24(1)(a) 24(1)(b) 24(1)(c) 24(2) 24(3) 24(4) 24(5) 24(6) 24(6)(a) 24(6)(b)
24(6)(c) 24(6)(d) 24A 24A(1) 24A(2) 24A(2)(a) 24A(2)(b) 24A(3) 24A(3)(a) 24A(3)(b) 24A(4) 24A(4)(a) 24A(4)(b)
24A(4)(c) 24A(4)(d) 24A(5) 24A(6) 24A(6)(a) 24A(6)(b) 24A(7) 24B 24B(1) 24B(2) 24B(2)(a) 24B(2)(b) 24B(3) 24C
24C(1) 24C(1)(a) 24C(1)(b) 24C(2) 25 26 26(1) 26(1)(a) 26(1)(b) 26(2) 26(3) 27 27(1) 27(2) 28 28(1) 28(2)
28(3) 28(4) 28(5) 28(6) 28(7) 28(8) 28(9) 29 29(1) 29(1)(a) 29(1)(b) 29(1)(c) 29(2) 29(2)(a) 29(2)(b) 31 32 33
33(1) 33(2) 33(3) 34 34(a) 34(b) 35 Part1 Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
16 30"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.LimitationAct
