import Law
/-! Interpretation Act 1965. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.InterpretationAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (67 files). -/
def source : String := "904ca62e90b4dd9345f54b6cc8f4ce7ab3e21a3302edac02c79e02b74590c643"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(1)(a) 2(1)(b) 2(1)(c) 2(2) 2(3) 2(3)(a) 2(3)(b) 2(3)(c) 2(3)(d) 2(3)(e) 2(3)(f) 2(3)(g) 2(3)(h)
2(3)(i) 2(3)(j) 2(3)(k) 2(3)(l) 2(5) 2(6) 2A 2A(1) 2A(1)(a) 2A(1)(b) 2A(2) 2A(3) 2A(4) 2A(4)(a) 2A(4)(b) 2A(5)
2A(5)(a) 2A(5)(b) 2A(5)(c) 2A(5)(d) 2A(6) 2A(6)(a) 2A(6)(b) 2A(6)(c) 2A(6)(d) 2A(6)(e) 2A(7) 2A(7)(a) 2A(7)(b)
2A(8) 2A(8)(a) 2A(8)(b) 2A(9) 3 4 5 6 7 7A 7A(a) 7A(b) 8 8(1) 8(1)(a) 8(1)(a)(i) 8(1)(a)(ii) 8(1)(a)(iii)
8(1)(b) 8(2) 8(3) 8(4) 8(4)(a) 8(4)(b) 9 9(1) 9(2) 9(3) 9A 9A(1) 9A(2) 9A(2)(a) 9A(2)(b) 9A(2)(b)(i)
9A(2)(b)(ii) 9A(3) 9A(3)(a) 9A(3)(b) 9A(3)(c) 9A(3)(d) 9A(3)(e) 9A(3)(f) 9A(4) 9A(4)(a) 9A(4)(b) 9B 9B(a)
9B(b) 10 10(1) 10(1)(a) 10(1)(b) 10(2) 11 12 13 14 15 15(1) 15(2) 15(2)(a) 15(2)(b) 16 16(1) 16(1)(a) 16(1)(b)
16(1)(c) 16(1)(d) 16(1)(e) 16(2) 16(2)(a) 16(2)(b) 16(2)(c) 16(3) 16(4) 17 18 19 19(a) 19(a)(i) 19(a)(ii)
19(b) 19(c) 20 20(a) 20(a)(i) 20(a)(ii) 20(a)(iii) 20(a)(iv) 20(b) 20(c) 21 22 22(a) 22(b) 23 23(1) 23(1)(a)
23(1)(b) 23(2) 24 25 26 26A 27 27(1) 27(2) 27(3) 28 28(1) 28(2) 29 29(1) 29(2) 29(2)(a) 29(2)(b) 30 30(1)
30(2) 30(3) 31 32 32A 32A(1) 32A(2) 32A(2)(a) 32A(2)(a)(i) 32A(2)(a)(ii) 32A(2)(b) 32A(3) 32A(4) 32A(5) 33
33(a) 33(b) 33(c) 33A 33A(a) 33A(b) 34 34(1) 34(2) 35 35A 35A(1) 35A(2) 35A(2)(a) 35A(2)(b) 36 36(1) 36(2)
36(3) 36(4) 37 38 39 40 41 41A 41A(1) 41A(1)(a) 41A(1)(b) 41A(1)(c) 41A(1)(d) 41A(2) 41A(2)(a) 41A(2)(b)
41A(2)(c) 41A(3) 41A(3)(a) 41A(3)(b) 41A(4) 41A(5) 41A(5)(a) 41A(5)(b) 41A(6) 41A(6)(a) 41A(6)(b) 41A(6)(ba)
41A(6)(c) 41A(6)(d) 41A(6)(e) 41A(7) 41A(7)(a) 41A(7)(b) 41B 41B(a) 41B(b) 41B(c) 41B(d) 41C 41C(a) 41C(b)
41C(c) 42 42(1) 42(2) 42(3) 43 44 45 45(1) 45(1)(a) 45(1)(b) 45(2) 46 46(1) 46(2) 47 48 48(a) 48(b) 48A 48A(1)
48A(1)(a) 48A(1)(a)(i) 48A(1)(a)(ii) 48A(1)(b) 48A(1)(b)(i) 48A(1)(b)(ii) 48A(1)(c) 48A(1)(c)(i) 48A(1)(c)(ii)
48A(2) 48A(2)(a) 48A(2)(b) 49 50 50(a) 50(b) 50(c) 50(d) 51 51(1) 51(2) 52 53 54 55 Part1 Part2 Part3 Part4
Part5 Part5A Part6"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
2(4)"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.InterpretationAct
