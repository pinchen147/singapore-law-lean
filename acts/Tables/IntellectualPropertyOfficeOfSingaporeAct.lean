import Law
/-! Intellectual Property Office of Singapore Act 2001. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.IntellectualPropertyOfficeOfSingaporeAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (41 files). -/
def source : String := "bca7de5d19b402a3c8d780f0d0747cab5959d66c71540ef78d7c20816a3542cd"

noncomputable def provisions : Table := table% "
Sch1 Sch1:1 Sch1:1(1) Sch1:1(2) Sch1:2 Sch1:2(1) Sch1:2(2) Sch1:3 Sch1:4 Sch1:5 Sch1:6 Sch1:7 Sch1:8 Sch1:9
Sch1:9(a) Sch1:9(b) Sch1:9(c) Sch1:9(d) Sch1:10 Sch1:11 Sch1:11(a) Sch1:11(b) Sch1:11(c) Sch1:11(d) Sch1:11(e)
Sch1:12 Sch1:13 Sch1:13(1) Sch1:13(2) Sch1:13(3) Sch1:13(4) Sch1:13(5) Sch1:13(6) Sch1:13(7) Sch3 Sch3:1
Sch3:2 Sch3:3 Sch3:4 1 2 2(a) 2(b) 2(c) 2(d) 3 3(a) 3(b) 3(c) 4 4(1) 4(2) 4(3) 4(4) 5 5(1) 5(1)(a) 5(1)(b)
5(1)(c) 5(2) 6 6(1) 6(1)(a) 6(1)(b) 6(1)(c) 6(1)(d) 6(1)(e) 6(1)(f) 6(1)(g) 6(1)(h) 6(1)(i) 6(1)(j) 6(1)(k)
6(1)(l) 6(2) 6(3) 7 7(1) 7(1)(a) 7(1)(b) 7(1)(c) 7(1)(d) 7(1)(e) 7(1)(f) 7(1)(g) 7(1)(h) 7(1)(i) 7(1)(j)
7(1)(k) 7(1)(l) 7(1)(m) 7(1)(n) 7(1)(o) 7(1)(p) 7(1)(q) 7(1)(r) 7(2) 8 8(1) 8(2) 9 9(1) 9(2) 10 10(1) 10(2)
10(2)(a) 10(2)(b) 10(3) 11 11(1) 11(2) 13 13(a) 13(b) 13(c) 13(d) 13(e) 13(f) 13(g) 13(h) 13(i) 14 15 15(1)
15(2) 16 16(1) 16(2) 16(3) 17 18 19 19(a) 19(b) 19(c) 19A 20 21 21(1) 21(2) 21(3) 22 22(1) 22(2) 22(3) 22(4)
23 23(1) 23(2) 23(3) 23(4) 23(5) 24 25 26 26(1) 26(2) 26(3) 27 29 29(1) 29(2) 30 30(1) 30(1)(a) 30(1)(b)
30(1)(c) 30(2) 30(2)(a) 30(2)(b) 30(2)(c) 31 31(1) 31(2) 31(3) 31(4) 31(5) 32 33 33(1) 33(2) 34 34(1) 34(2)
34(2)(a) 34(2)(b) 34(3) 35 36 36(1) 36(2) 37 37(1) 37(2) 37(2)(a) 37(2)(b) 37(2)(c) 37(2)(d) 38 Part1 Part2
Part3 Part4 Part5 Part6 Part7"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
12 28 Sch2"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.IntellectualPropertyOfficeOfSingaporeAct
