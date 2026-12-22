import Law
/-! Housing Developers (Control and Licensing) Act 1965. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.HousingDevelopersControlAndLicensingAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (32 files). -/
def source : String := "049cfa1e7a590fec08acbbfc964adf042994be24ed7f82610f8801c520e3fbf4"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(1)(a) 2(1)(b) 2(1)(c) 2(1)(d) 2(1)(e) 2(1)(f) 2(1)(g) 2(2) 3 3(1) 3(2) 3(3) 3(3)(a) 3(3)(b) 3(4)
3(5) 3(6) 3(7) 3(8) 3(8)(a) 3(8)(b) 4 4(1) 4(2) 4(2)(a) 4(2)(b) 4(2)(c) 4(2)(d) 4(2)(e) 4(2)(f) 4(3) 4(3)(a)
4(3)(b) 4(3)(c) 4(3)(d) 4(3)(e) 4(4) 4(5) 4(5)(a) 4(5)(b) 4(6) 4(6)(a) 4(6)(b) 4(7) 4(8) 4(9) 4(10) 5 5(1)
5(1)(a) 5(1)(a)(i) 5(1)(a)(ii) 5(1)(b) 5(1)(c) 5(1)(c)(i) 5(1)(c)(ii) 5(1)(d) 5(2) 5(2)(a) 5(2)(b) 6 6(1) 6(2)
7 7(1) 7(1)(a) 7(1)(b) 7(1)(c) 7(1)(d) 7(1)(e) 7(1)(f) 7(1)(g) 7(1)(h) 7(1)(i) 7(2) 7(3) 8 8(a) 8(b) 8(c) 8(d)
9 9(1) 9(2) 9(2)(a) 9(2)(b) 9(3) 9(4) 9(5) 9(5)(a) 9(5)(b) 9(6) 9(6)(a) 9(6)(b) 9(7) 9(8) 9(9) 9(10) 9(10)(a)
9(10)(b) 9(11) 9(12) 10 10(1) 10(1)(a) 10(1)(b) 10(2) 10(3) 11 11(1) 11(1)(a) 11(1)(b) 11(1)(c) 11(2) 11(2)(a)
11(2)(b) 11(2)(c) 11(3) 11(4) 11(4)(a) 11(4)(b) 11(4)(c) 11(4)(d) 11(4)(e) 11(5) 12 12(1) 12(2) 12(3) 12(4) 13
13(1) 13(2) 13(2)(a) 13(2)(b) 13(2)(c) 13(3) 13(4) 13(4)(a) 13(4)(b) 13(5) 13(5)(a) 13(5)(b) 13(6) 13A 13A(1)
13A(2) 14 15 15(a) 15(b) 15(c) 16 16(1) 16(2) 16(3) 17 17(1) 17(2) 17A 17A(1) 17A(1)(a) 17A(1)(b) 17A(1)(c)
17A(2) 17A(3) 17A(3)(a) 17A(3)(b) 17A(3)(c) 17A(4) 17A(4)(a) 17A(4)(b) 17A(5) 17A(6) 18 18(1) 18(1)(a)
18(1)(a)(i) 18(1)(a)(ii) 18(1)(b) 18(1)(c) 18(1)(c)(i) 18(1)(i) 18(1)(c)(ii) 18(1)(ii) 18(1)(d) 18(2) 18(2)(a)
18(2)(b) 18(2)(c) 18(2)(d) 19 19(1) 19(2) 20 20(a) 20(b) 20(c) 21 21(1) 21(2) 22 22(1) 22(2) 22(2)(a) 22(2)(c)
22(2)(c)(i) 22(2)(c)(ii) 22(2)(c)(iii) 22(2)(c)(iv) 22(2)(ca) 22(2)(d) 22(2)(e) 22(2)(f) 22(2)(g) 22(2)(g)(i)
22(2)(g)(ii) 22(2)(h) 22(2)(h)(i) 22(2)(h)(ii) 22(2)(h)(iii) 22(2)(i) 22(2)(j) 22(2)(k) 22(2)(l) 22(2)(m)
22(2)(m)(i) 22(2)(m)(ii) 22(2)(m)(iii) 22(3) 22(3)(a) 22(3)(b) 22(3)(c) 22(4) 22(5) 23 23(1) 23(2) 23(3) 24
24(1) 24(2) 25 25(1) 25(1)(a) 25(1)(a)(i) 25(1)(a)(ii) 25(1)(b) 25(1)(c) 25(2) 25(2)(a) 25(2)(b) 25(2)(c)
25(3) 26 27 27(1) 27(1)(a) 27(1)(b) 27(2) 27(3) 27(3)(a) 27(3)(b) 27(4) 27(4)(a) 27(4)(b) 27(5) 27(5)(a)
27(5)(b) 27(6) 27(6)(a) 27(6)(b) 27(7) 27A 27A(1) 27A(1)(a) 27A(1)(b) 27A(2) 27A(3) 27A(4) 28 29 Part1 Part2
Part3 Part4 Part5"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
22(2)(b)"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.HousingDevelopersControlAndLicensingAct
