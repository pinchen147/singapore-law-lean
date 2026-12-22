import Law
/-! Chemical Weapons (Prohibition) Act 2000. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ChemicalWeaponsProhibitionAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (34 files). -/
def source : String := "fd9e03af4e75f90070f75414bd7afb90aa0e640d34f976089e94f9464a45b49d"

noncomputable def provisions : Table := table% "
Sch Sch:Part1 Sch:Part2 Sch:Part3 Sch:1 Sch:2 Sch:2(1) Sch:2(2) Sch:2(3) Sch:2(4) Sch:2(5) Sch:2(6) Sch:2(7)
Sch:2(8) Sch:2(8A) Sch:2(8B) Sch:2(8C) Sch:2(8D) Sch:2(9) Sch:2(10) Sch:2(11) Sch:2(12) Sch:(1) Sch:(2)
Sch:(3) Sch:(4) Sch:(5) Sch:(6) Sch:(7) Sch:(8) Sch:(9) Sch:(10) Sch:(11) Sch:(12) Sch:(13) Sch:(14) Sch:(15)
Sch:(16) Sch:(17) 1 2 2(1) 2(1)(a) 2(1)(b) 2(1)(c) 2(1)(d) 2(1)(b)(i) 2(1)(b)(ii) 2(1)(b)(iii) 2(1)(b)(iv)
2(2) 3 4 4(1) 4(2) 5 5(1) 5(1)(a) 5(1)(b) 5(2) 5(3) 5(4) 6 6(1) 6(2) 6(3) 8 8(1) 8(1)(a) 8(1)(b) 8(1)(c)
8(1)(d) 8(1)(e) 8(1)(f) 8(1)(g) 8(1)(h) 8(1)(i) 8(2) 8(3) 8(3)(a) 8(3)(b) 8(4) 9 9(1) 9(2) 9(2)(a) 9(2)(b)
9(3) 9(3)(a) 9(3)(b) 9(4) 9(5) 9(6) 9(6)(a) 9(6)(b) 9(7) 9(7)(a) 9(7)(b) 9(8) 9(8)(a) 9(8)(b) 9(9) 9(10)
9(10)(a) 9(10)(b) 9(10)(c) 9(11) 9(12) 9(13) 9(14) 9(14)(a) 9(14)(b) 9(14)(c) 9(14)(d) 9(14)(e) 9(15) 10 10(1)
10(2) 10(3) 10(3)(a) 10(3)(b) 10(4) 11 11(1) 11(1)(a) 11(1)(b) 11(1)(c) 11(2) 12 12(1) 12(1)(a) 12(1)(a)(i)
12(1)(a)(ii) 12(1)(a)(iii) 12(1)(b) 12(1)(c) 12(2) 12(3) 12(3)(a) 12(3)(b) 12(4) 12(4)(a) 12(4)(b) 12(4)(c)
12(4)(d) 13 13(1) 13(2) 13(2)(a) 13(2)(b) 13(3) 13(4) 13(5) 14 15 15(1) 15(1)(a) 15(1)(b) 15(2) 15(2)(a)
15(2)(b) 15(2)(c) 15(3) 15(3)(a) 15(3)(b) 15(3)(c) 15(3)(d) 15(3)(e) 15(3)(f) 15(3)(g) 15(3)(h) 15(3)(i)
15(3)(j) 15(4) 16 16(1) 16(2) 16(3) 16(3)(a) 16(3)(b) 17 17(a) 17(b) 17(c) 17(d) 17(e) 17(f) 18 18(1) 18(1)(a)
18(1)(b) 18(2) 18(3) 19 19(1) 19(2) 20 21 21(1) 21(2) 21(2)(a) 21(2)(b) 21(3) 21(3)(a) 21(3)(a)(i)
21(3)(a)(ii) 21(3)(b) 22 22(1) 22(2) 22(2)(a) 22(2)(b) 22(2)(c) 22(3) 22(3)(a) 22(3)(a)(i) 22(3)(a)(ii)
22(3)(b) 23 24 24(1) 24(1)(a) 24(1)(b) 24(1)(b)(i) 24(1)(b)(ii) 24(2) 24(2)(a) 24(2)(a)(i) 24(2)(a)(ii)
24(2)(a)(iii) 24(2)(b) 24(2)(c) 25 25(1) 25(2) 25(3) 26 26(1) 26(2) 26(2)(a) 26(2)(b) 26(2)(c) 26(3) 27 27(1)
27(2) 27(2)(a) 27(2)(b) 27(2)(c) 27(2)(d) 27(2)(e) 27(2)(f) 27(3) 27(4) 28 29 30 30(1) 30(1)(a) 30(1)(b) 30(2)
31 32 33 33(1) 33(2) 33(2)(a) 33(2)(a)(i) 33(2)(i) 33(2)(a)(ii) 33(2)(ii) 33(2)(b) 33(2)(c) 33(2)(d) 33(2)(e)
33(2)(f) Part1 Part2 Part3 Part4 Part5 Part6"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
7"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.ChemicalWeaponsProhibitionAct
