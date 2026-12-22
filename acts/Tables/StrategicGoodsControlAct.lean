import Law
/-! Strategic Goods (Control) Act 2002. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.StrategicGoodsControlAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (39 files). -/
def source : String := "c05703c342115c21b0dafbc504ca6a658bd5631066ad22af9db4170592e6ad4f"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(1)(a) 2(1)(b) 2(2) 2(2)(a) 2(2)(b) 2(3) 2(3)(a) 2(3)(b) 2(3)(c) 2(3)(d) 2(4) 3 4 4A 4A(1) 4A(1)(a)
4A(1)(b) 4A(2) 5 5(1) 5(1)(a) 5(1)(b) 5(1)(c) 5(2) 5(2)(a) 5(2)(b) 5(2)(c) 5(2)(d) 5(2)(e) 5(2)(f) 5(3) 5(4)
5(5) 5(5)(a) 5(5)(b) 5(5)(c) 5(6) 5(7) 5(7)(a) 5(7)(b) 5(8) 5(9) 6 6(1) 6(1)(a) 6(1)(b) 6(1)(b)(i) 6(1)(b)(ii)
6(2) 6(2)(a) 6(2)(b) 6(2)(b)(i) 6(2)(b)(ii) 6(2)(b)(iii) 6(3) 6(3)(a) 6(3)(b) 6(3)(b)(i) 6(3)(b)(ii)
6(3)(b)(iii) 6(4) 6(5) 6(6) 6(6)(a) 6(6)(b) 6(7) 6(7)(a) 6(7)(b) 6(7)(c) 6(7)(d) 6(7)(e) 6(8) 6(8)(a) 6(8)(b)
6(8)(c) 6(9) 6(9)(a) 6(9)(b) 6(10) 6(11) 7 7(1) 7(1)(a) 7(1)(b) 7(1)(b)(i) 7(1)(b)(ii) 7(2) 7(3) 7(4) 7(5)
7(6) 7(7) 8 8(1) 8(2) 8(3) 8(4) 8(5) 8(6) 9 10 10(1) 10(1)(a) 10(1)(b) 10(1)(c) 10(2) 10(3) 10(3)(a) 10(3)(b)
10(4) 10(4)(a) 10(4)(b) 10(4)(c) 11 11(1) 11(2) 11(3) 11(4) 11(5) 12 12(1) 12(1)(a) 12(1)(b) 12(1)(c) 12(1)(d)
12(2) 12(2)(a) 12(2)(b) 12(2)(c) 12(2)(d) 12(3) 13 13(1) 13(2) 14 14(1) 14(2) 14(2)(a) 14(2)(b) 14(2)(c)
14(2)(d) 14(2)(e) 14(3) 15 15(a) 15(b) 16 16(1) 16(2) 16(2)(a) 16(2)(b) 16(2)(c) 16(2)(d) 16(2)(d)(i)
16(2)(d)(ii) 16(3) 17 17(1) 17(2) 18 18(1) 18(1)(a) 18(1)(b) 18(1)(b)(i) 18(1)(b)(ii) 18(2) 19 20 20(a) 20(b)
20(c) 21 21(1) 21(1)(a) 21(1)(b) 21(2) 21(3) 21(4) 21(5) 22 23 24 25 25(1) 25(2) 26 26(1) 26(2) 26(3) 26(3)(a)
26(3)(b) 27 27(1) 27(2) 27(3) 27(3)(a) 27(3)(b) 27(4) 28 29 30 30(1) 30(1)(a) 30(1)(b) 30(2) 31 31(1) 31(2) 32
32(1) 32(2) 32(3) 32(4) 32(5) 32(5)(a) 32(5)(b) 32(6) 33 34 35 35(1) 35(1)(a) 35(1)(b) 35(2) 36 36(a) 36(b) 38
38(a) 38(b) 38(c) 38(d) Part1 Part2 Part3 Part4 Part5 Part6"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
37"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.StrategicGoodsControlAct
