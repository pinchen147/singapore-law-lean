import Law
/-! Economic Development Board Act 1961. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.EconomicDevelopmentBoardAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (35 files). -/
def source : String := "c2a68936e8325728448881350616a194bc97c7998d9e5119fe243832000e1e24"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:1(a) Sch:1(b) Sch:1(c) Sch:1(d) Sch:1(e) Sch:2 Sch:2(a) Sch:2(b) Sch:3 Sch:4 Sch:5 Sch:6
Sch:6(1) Sch:6(1)(a) Sch:6(1)(b) Sch:6(2) Sch:6(3) Sch:6(4) Sch:6(5) Sch:7 Sch:7(1) Sch:7(2) Sch:7(3) Sch:7(4)
1 2 2(a) 2(b) 3 3(1) 3(2) 3(2)(a) 3(2)(b) 3(2)(c) 3(3) 4 5 5(1) 5(1)(a) 5(1)(b) 5(2) 5(3) 5(4) 5(5) 5(6)
5(6)(a) 5(6)(b) 5(7) 5(8) 5(9) 5(10) 5(11) 6 6(1) 6(1)(a) 6(1)(b) 6(1)(c) 6(1)(d) 6(1)(e) 6(1)(f) 6(1)(g)
6(1)(h) 6(2) 6(2)(a) 6(2)(b) 6(3) 7 7(1) 7(2) 8 8(1) 8(2) 8(2)(a) 8(2)(b) 9 9(a) 9(b) 11 11(1) 11(2) 11(2)(a)
11(2)(b) 11(2)(c) 11(2)(d) 11(2)(e) 11(2)(f) 11(2)(g) 11(2)(h) 12 12(1) 12(2) 12(2)(a) 12(2)(b) 12(2)(c)
12(2)(d) 12(3) 14 14(1) 14(2) 14(3) 16 16A 16A(a) 16A(b) 16A(c) 16A(d) 16A(e) 16A(f) 16A(g) 16A(h) 16A(i) 17
17(1) 17(1)(a) 17(1)(b) 17(1)(c) 17(2) 17A 17A(a) 17A(b) 18 18(1) 18(2) 18(2)(a) 18(2)(b) 18(2)(b)(i)
18(2)(b)(ii) 18(2)(c) 18(2)(d) 18(2)(e) 18(2)(f) 18(2)(g) 18(2)(h) 18(2)(i) 18(2)(j) 18(2)(k) 18(2)(l)
18(2)(m) 18(2)(n) 18(2)(o) 18(2)(p) 18(2)(q) 18(2)(r) 18(2)(s) 18(2)(t) 18(3) 18(4) 18(5) 19 19(1) 19(2) 19(3)
19(4) 20 20(a) 20(b) 20(c) 20(d) 20(e) 20(f) 21 21(1) 21(1)(a) 21(1)(b) 21(1)(c) 21(2) 21(3) 21(4) 21(5) 21(6)
21(7) 21(8) 21(9) 21(9)(a) 21(9)(b) 21(9)(c) 21(9)(d) 21(9)(e) 21(10) 21(11) 21(12) 21(13) 22 23 23(1) 23(2)
23(3) 26 26(a) 26(b) 27 27(1) 27(2) 27A 27A(1) 27A(2) 27B 27B(1) 27B(1)(a) 27B(1)(b) 27B(1)(c) 27B(1)(d)
27B(1)(e) 27B(1)(f) 27B(1)(g) 27B(2) 27B(2)(a) 27B(2)(b) 27B(3) 27B(4) 28 29 29(1) 29(1)(a) 29(1)(b) 29(1)(c)
29(1)(d) 29(1)(e) 29(1)(f) 29(2) 29(3)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
10 13 15 24 24A 25"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.EconomicDevelopmentBoardAct
