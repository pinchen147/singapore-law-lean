import Law
/-! Miscellaneous Offences (Public Order and Nuisance) Act 1906. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.MiscellaneousOffencesPublicOrderAndNuisanceAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (47 files). -/
def source : String := "fc56ad2401eac5ce350a28a3660b2d94925d3482a47b74974290a7589c254b9c"

noncomputable def provisions : Table := table% "
1 2 3 4 6 6(1) 6(2) 7 7(1) 7(2) 8 9 10 10(1) 10(2) 10(3) 10(4) 10(5) 10(5)(a) 10(5)(b) 10(6) 10(7) 10(8) 10(9)
11 11(1) 11(1)(a) 11(1)(b) 11(1)(c) 11(1)(d) 11(1)(e) 11(1)(f) 11(1)(g) 11(2) 12 12(1) 12(1)(a) 12(1)(b)
12(1)(c) 12(2) 13 13(1) 13(1)(a) 13(1)(b) 13(1)(c) 13(1)(d) 13(1)(e) 13(1)(f) 13(2) 14 14(1) 14(2) 14A 14A(1)
14A(2) 14A(3) 14A(3)(a) 14A(3)(b) 14A(4) 14A(4)(a) 14A(4)(b) 14A(5) 14B 14B(1) 14B(2) 14C 14C(1) 14C(1)(a)
14C(1)(b) 14C(2) 14C(3) 14D 14D(1) 14D(2) 15 15(1) 15(2) 15(2)(a) 15(2)(b) 15(3) 15(4) 15(5) 15(6) 16 16(1)
16(1)(a) 16(1)(b) 16(1)(c) 16(1)(d) 16(2) 16(3) 17 19 20 21 21(1) 21(2) 22 22(1) 22(1)(a) 22(1)(b) 22(2) 22A
22A(1) 22A(2) 22A(3) 22A(4) 22A(4)(a) 22A(4)(b) 22A(4)(c) 22A(5) 22A(5)(a) 22A(5)(b) 22A(6) 22A(6)(a)
22A(6)(b) 22A(7) 23 24 24(a) 24(b) 24(c) 24(d) 25 26 27 27(1) 27(1)(a) 27(1)(b) 27(1)(c) 27(1)(d) 27(1)(e)
27(1)(f) 27(1)(g) 27(1)(h) 27(2) 27(3) 27A 27A(1) 27A(1)(a) 27A(1)(b) 27A(2) 27A(3) 27A(4) 28 29 30 31 32 33
33(1) 33(2) 33(2)(a) 33(2)(b) 33(3) 34 35 35(1) 35(2) 35(3) 35(4) 35(5) 35(5)(a) 35(5)(b) 35(6) 35(7) 35(8)
35(9) 35(10) 36 36(1) 36(2) 36(3) 37 38 39 40 40(1) 40(2) 41 Part1 Part2 Part3 Part4 Part5 Part6 Part7"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
18 5"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.MiscellaneousOffencesPublicOrderAndNuisanceAct
